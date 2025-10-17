#include <iostream>
#include <iomanip>
#include <vector>
#include <sstream>
#include <memory>
#include <algorithm>
#include <fstream>
#include <string>
#include <unordered_map>
#include <google/protobuf/descriptor.h>
#include <google/protobuf/descriptor.pb.h>
#include <google/protobuf/compiler/plugin.h>
#include <google/protobuf/io/printer.h>
#include <google/protobuf/io/zero_copy_stream.h>
#include <google/protobuf/text_format.h>
#include "arkts_generator.h"

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

// 宏定义，用于记录日志并自动获取当前函数名和行号
#define LOG(message) Logger::log(message, __FUNCTION__, __LINE__)

#define STRING_VIEW_TO_STRING(x) std::string(x)

class Logger {
public:
    // 静态方法用于初始化日志文件，每次程序启动时覆盖日志文件
    static void initialize() {
        // 打开文件进行清空（覆盖文件内容）
        std::ofstream log_file("log.txt", std::ios::out | std::ios::trunc);  // 使用 trunc 标志来覆盖文件
        if (log_file.is_open()) {
            log_file.close();
        } else {
            std::cerr << "Unable to open log file for initialization." << std::endl;
        }
    }

    // 静态方法用于记录日志信息
    static void log(const std::string& message, const std::string& function, int line) {
        // 打开文件进行追加写入
        std::ofstream log_file("log.txt", std::ios::out | std::ios::app);
        if (log_file.is_open()) {
            // 写入包含函数名和行号的日志信息
            log_file << "[" << function << " : Line " << line << "] " << message << std::endl;
            log_file.close();
        } else {
            std::cerr << "Unable to open log file." << std::endl;
        }
    }
};

/**
 * 全局文件描述符，用于单线程顺序生成文件
 */
static const FileDescriptor* g_current_file = nullptr;

/**
 * 去掉 .proto 后缀
 * 
 * @param name
 * @return
 */
std::string StripProtoSuffix(std::string_view name)
{
    // 若以 ".proto" 结尾则改为 ".ets"
    if (name.size() > 6 && name.compare(name.size() - 6, 6, ".proto") == 0) {
        return std::string(name.data(), name.size() - 6);
    }
    // 否则直接复制返回
    return std::string(name);
}

/**
 * 获取生成 ArkTS 文件名
 * 
 * @param proto_name
 * @return
 */
std::string GetArkTSOutputFileName(std::string_view proto_name)
{
    return StripProtoSuffix(proto_name) + ".ets";
}

/**
 * TODO：关键字规避处理
 * TODO：根据选项决定字段名转换规则（保持或驼峰）
 * 
 * @param name_sv
 * @return
 */
std::string SanitizeIdentifier(std::string_view name_sv)
{
    static const std::set<std::string> keywords = {
        "class", "function", "new", "default", "import", "export",
        "extends", "super", "this", "constructor", "var", "let", "const", "return",
        "enum", "interface", "package", "public", "private", "protected", "static"
    };

    std::string name(name_sv);
    if (keywords.count(name)) {
        return name + "_";
    }
    for (auto &c : name) {
        if (c == '-' || c == '.') {
            c = '_';
        }
    }
    return name;
}

/**
 * 获取指定 proto 文件的模块名
 * 具体逻辑：
 * 1. 去掉文件名的 ".proto" 后缀；
 * 2. 截取文件路径中的最后一部分（去除目录路径，只保留文件名）；
 * 3. 将文件名中包含的非法标识符字符（如 '-' 和 '.'）替换为下划线 '_'；
 * 
 * @param f
 * @return
 */
std::string GetProtoModuleName(const FileDescriptor* f)
{
    if (!f) {
       return ""; 
    }
    std::string base = StripProtoSuffix(f->name());
    size_t pos = base.find_last_of("/\\");
    if (pos != std::string::npos) {
        base = base.substr(pos + 1);
    }
    for (auto &c : base) {
        if (c == '-' || c == '.') {
            c = '_';
        }
    }
    return base;
}

/**
 * 递归检查 message 是否需要 collections
 * 
 * @param message
 * @return
 */
bool MessageNeedsCollections(const Descriptor* message)
{
    for (int j = 0; j < message->field_count(); ++j) {
        const FieldDescriptor* field = message->field(j);
        if (field->is_repeated() || field->type() == FieldDescriptor::TYPE_BYTES || field->is_map()) {
            return true;
        }
    }
    // 检查嵌套 message
    for (int k = 0; k < message->nested_type_count(); ++k) {
        if (MessageNeedsCollections(message->nested_type(k))) {
            return true;
        }
    }
    return false;
}

/**
 * 判断整个文件是否需要 collections
 * 
 * @param file
 * @return
 */
bool NeedsCollections(const FileDescriptor* file)
{
    for (int i = 0; i < file->message_type_count(); ++i) {
        if (MessageNeedsCollections(file->message_type(i))) {
            return true;
        }
    }
    return false;
}

/**
 * 生成包含包名和嵌套层级的完整消息名称，例如：package.subpackage.Message.SubMessage
 *
 * @param
 * @return
 */
std::string GetQualifiedMessageName(const Descriptor* desc)
{
    if (!desc) {
       return ""; 
    }
    
    // 构造消息的基本名称
    std::vector<std::string> parts;
    const Descriptor* cur = desc;
    while (cur) {
        parts.push_back(STRING_VIEW_TO_STRING(cur->name()));  // 拼接当前消息类型的名称
        cur = cur->containing_type();  // 递归获取嵌套类型
    }
    std::reverse(parts.begin(), parts.end());  // 反转消息类型名称顺序
    
    // 生成消息类型的完整路径
    std::string q;
    for (size_t i = 0; i < parts.size(); ++i) {
        if (i) q += ".";
        q += parts[i];
    }

    // 获取文件描述符及其 package 名称
    const FileDescriptor* fd = desc->file();
    std::string package = STRING_VIEW_TO_STRING(fd->package());  // 获取 package 名称

    // 如果文件定义了 package，则直接返回 package.消息类型
    if (!package.empty()) {
        return package + "." + q;
    }

    // 如果没有 package，则只返回消息类型名称
    return q;
}

/**
 * 根据字段类型返回对应的 ArkTS 类型名称，例如：int32 → number，int64 → bigint，string → string 等。
 * 
 * @param field
 * @return
 */
std::string MapProtoScalarTypeToArkTS(const FieldDescriptor* field)
{
    if (!field) {
       return "ESObject"; 
    }

    switch (field->type()) {
        case FieldDescriptor::TYPE_INT32:
        case FieldDescriptor::TYPE_UINT32:
        case FieldDescriptor::TYPE_SINT32:
        case FieldDescriptor::TYPE_FIXED32:
        case FieldDescriptor::TYPE_SFIXED32:
        case FieldDescriptor::TYPE_FLOAT:
        case FieldDescriptor::TYPE_DOUBLE:
            return "number";
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64:
            return "bigint";
        case FieldDescriptor::TYPE_BOOL:
            return "boolean";
        case FieldDescriptor::TYPE_STRING:
            return "string";
        case FieldDescriptor::TYPE_BYTES:
            return "collections.Uint8Array";
        case FieldDescriptor::TYPE_ENUM:
            return "number";
        case FieldDescriptor::TYPE_MESSAGE:
            return GetQualifiedMessageName(field->message_type());
        default:
            return "ESObject";
    }
}

/**
 * 支持普通字段、repeated 数组字段及 map<K,V> 字段类型的转换。
 * 
 * @param field
 * @return
 */
std::string MapProtoTypeToArkTS(const FieldDescriptor* field)
{
    if (!field) {
        return "ESObject";
    }

    // map<K,V>
    if (field->is_map()) {
        const Descriptor* entry = field->message_type();
        const FieldDescriptor* key_field = entry->map_key();
        const FieldDescriptor* val_field = entry->map_value();
        return "collections.Map<" + MapProtoTypeToArkTS(key_field) + ", " + MapProtoTypeToArkTS(val_field) + ">";
    }

    // repeated T
    if (field->is_repeated()) {
        std::string elementType = MapProtoScalarTypeToArkTS(field);
        return "collections.Array<" + elementType + ">";
    }

    // 单一类型
    return MapProtoScalarTypeToArkTS(field);
}

/**
 * 生成包含包名、模块别名及嵌套层级的完整枚举名称，例如：module.package.Message.Enum。
 * 
 * @param enm
 * @return
 */
std::string GetQualifiedEnumName(const EnumDescriptor* enm)
{
    if (!enm) {
       return ""; 
    }
    const Descriptor* parent = enm->containing_type();
    std::string base;
    if (!parent) {
        base = STRING_VIEW_TO_STRING(enm->name());
    } else {
        base = GetQualifiedMessageName(parent) + "." + STRING_VIEW_TO_STRING(enm->name());
    }

    const FileDescriptor* fd = enm->file();
    if (fd != g_current_file) {
        std::string alias = GetProtoModuleName(fd);
        std::string pkg = STRING_VIEW_TO_STRING(fd->package());
        if (!alias.empty()) {
            if (!pkg.empty()) {
                return alias + "." + pkg + "." + base;
            } else {
                return alias + "." + base;
            }
        }
    } else {
        std::string pkg = STRING_VIEW_TO_STRING(fd->package());
        if (!pkg.empty()) {
            return pkg + "." + base;
        }
    }
    return base;
}

/**
 * 支持 protobuf 各类型字段（含 repeated、map、enum、message 等），根据字段类型与默认值生成对应的 ArkTS 默认值字符串。
 * 
 * @param field
 * @return
 */
std::string DefaultValue(const FieldDescriptor* field)
{
    if (!field) {
        return "undefined";
    }

    if (field->has_default_value()) {
        switch (field->type()) {
            case FieldDescriptor::TYPE_FLOAT:
            case FieldDescriptor::TYPE_DOUBLE: {
                double v = field->default_value_double();
                if (std::isinf(v)) {
                    return v > 0 ? "Infinity" : "-Infinity";
                }
                if (std::isnan(v)) {
                    return "NaN";
                }
                std::ostringstream oss;
                oss << std::setprecision(15) << v;
                return oss.str();
            }

            case FieldDescriptor::TYPE_INT32:
            case FieldDescriptor::TYPE_SINT32:
            case FieldDescriptor::TYPE_SFIXED32:
            case FieldDescriptor::TYPE_FIXED32:
            case FieldDescriptor::TYPE_UINT32:
                return std::to_string(field->default_value_int32());

            case FieldDescriptor::TYPE_INT64:
            case FieldDescriptor::TYPE_SINT64:
            case FieldDescriptor::TYPE_SFIXED64:
            case FieldDescriptor::TYPE_FIXED64:
            case FieldDescriptor::TYPE_UINT64:
                return std::to_string(field->default_value_int64()) + "n";

            case FieldDescriptor::TYPE_BOOL:
                return field->default_value_bool() ? "true" : "false";

            case FieldDescriptor::TYPE_STRING: {
                std::string val = STRING_VIEW_TO_STRING(field->default_value_string());
            
                // 手动转义（避免依赖 absl）
                auto replace_all = [](std::string& str, const std::string& from, const std::string& to) {
                    size_t start_pos = 0;
                    while ((start_pos = str.find(from, start_pos)) != std::string::npos) {
                        str.replace(start_pos, from.length(), to);
                        start_pos += to.length();
                    }
                };
                replace_all(val, "\\", "\\\\");
                replace_all(val, "\"", "\\\"");
                replace_all(val, "\n", "\\n");
            
                return "\"" + val + "\"";
            }

            case FieldDescriptor::TYPE_BYTES:
                return "new collections.Uint8Array([])";

            case FieldDescriptor::TYPE_ENUM:
                return GetQualifiedEnumName(field->enum_type()) + "." +
                       STRING_VIEW_TO_STRING(field->default_value_enum()->name());

            default:
                return "undefined";
        }
    }

    // 无 default 情况保持原逻辑
    if (field->is_map()) {
        return "new collections.Map()";
    }
    if (field->is_repeated()) {
        return "new collections.Array()";
    }

    switch (field->type()) {
        case FieldDescriptor::TYPE_FLOAT:
        case FieldDescriptor::TYPE_DOUBLE:
        case FieldDescriptor::TYPE_INT32:
        case FieldDescriptor::TYPE_UINT32:
        case FieldDescriptor::TYPE_SINT32:
        case FieldDescriptor::TYPE_FIXED32:
        case FieldDescriptor::TYPE_SFIXED32:
            return "0";
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64:
            return "0n";
        case FieldDescriptor::TYPE_BOOL:
            return "false";
        case FieldDescriptor::TYPE_STRING:
            return "\"\"";
        case FieldDescriptor::TYPE_BYTES:
            return "new collections.Uint8Array()";
        case FieldDescriptor::TYPE_ENUM: {
            const EnumDescriptor* enm = field->enum_type();
            if (enm->value_count() > 0)
                return GetQualifiedEnumName(enm) + "." + STRING_VIEW_TO_STRING(enm->value(0)->name());
            else
                return "0";
        }
        case FieldDescriptor::TYPE_MESSAGE:
            return "new " + GetQualifiedMessageName(field->message_type()) + "()";
        default:
            return "undefined";
    }
}

/**
 * 根据字段类型与属性，返回在 ArkTS 中的实际访问名。
 * 
 * @param field
 * @return 带或不带下划线的字段名
 */
std::string GetFieldAccessName(const FieldDescriptor* field)
{
    if (!field) {
        return "";
    }

    std::string name = STRING_VIEW_TO_STRING(field->name());
    std::string accessName;

    if (field->type() == FieldDescriptor::TYPE_ENUM) {
        accessName = "_" + name;
    } else if (field->containing_oneof() != nullptr &&
               field->containing_oneof()->field_count() != 1) {
        accessName = "_" + name;
    } else if (field->is_optional() && field->has_presence()) {
        accessName = "_" + name;
    } else {
        accessName = name;
    }

    return accessName;
}

/**
 * 打印单个字段的关键信息，便于调试或生成日志。
 * 
 * @param field
 */
void PrintProcessField(const FieldDescriptor* field)
{
    std::string name = SanitizeIdentifier(field->name());
    std::string type = MapProtoTypeToArkTS(field);
    std::string defaultValue = field->has_default_value() ? DefaultValue(field) : "None";

    // 收集字段关键字（可能有多个）
    std::vector<std::string> fieldTypes;

    if (field->is_map()) {
        fieldTypes.push_back("map");
    }
    if (field->is_repeated()) {
        fieldTypes.push_back("repeated");
    }
    if (field->is_optional() && field->has_presence()) {
        fieldTypes.push_back("optional");
    }
    if (field->is_required()) {
        fieldTypes.push_back("required");
    }
    if (field->containing_oneof() != nullptr) {
        fieldTypes.push_back("oneof");
    }

    // 若没有任何特殊标记，默认认为是普通单字段
    if (fieldTypes.empty()) {
        fieldTypes.push_back("singular");
    }

    // 拼接关键字
    std::string fieldTypeStr;
    for (size_t i = 0; i < fieldTypes.size(); ++i) {
        if (i > 0) fieldTypeStr += "|";
        fieldTypeStr += fieldTypes[i];
    }

    // 打印字段类型、字段名、默认值和字段关键字集合
    LOG("[" + fieldTypeStr + " : " + type + " : " + name + " : " + defaultValue + "]");
}

/**
 * 
 * @param field
 * @return
 */
std::string GetEnumValuesCondition(const FieldDescriptor* field, std::string parameter)
{
    std::string enumValuesCondition;
    const EnumDescriptor* enumDesc = field->enum_type();
    for (int i = 0; i < enumDesc->value_count(); ++i) {
        const EnumValueDescriptor* enumValue = enumDesc->value(i);
        if (i > 0) {
            enumValuesCondition += " && ";
        }
        enumValuesCondition += parameter + " !== " + std::to_string(enumValue->number());
    }
    return enumValuesCondition;
}

/**
 * 生成外部 imports（包括 collections 与依赖文件 imports）。
 * 
 * @param printer
 * @param file
 */
void Generator::GenerateImports(io::Printer& printer, const FileDescriptor* file) const
{
    bool needCollections = NeedsCollections(file);
    if (needCollections) {
        printer.Print("import { collections } from '@kit.ArkTS';\n");
    }

    std::set<std::string> imported;
    for (int i = 0; i < file->dependency_count(); ++i) {
        const FileDescriptor* dep = file->dependency(i);
        if (!dep) continue;

        std::string depFile = StripProtoSuffix(dep->name());
        std::string alias = GetProtoModuleName(dep);

        // 获取 package
        std::string package = STRING_VIEW_TO_STRING(dep->package());
        if (!package.empty()) {
            size_t dotPos = package.find('.');
            if (dotPos != std::string::npos) {
                package = package.substr(0, dotPos);
            }
            alias = package;

            // 防止重复导入
            if (imported.count(alias) == 0) {
                printer.Print("import { $alias$ } from './$file$';\n", "alias", alias, "file", depFile);
                imported.insert(alias);
            }
        }
        else {
            // 无 package，导入所有顶层 message 名称
            std::vector<std::string> msgNames;
            for (int j = 0; j < dep->message_type_count(); ++j) {
                const Descriptor* msg = dep->message_type(j);
                if (msg) {
                    msgNames.push_back(STRING_VIEW_TO_STRING(msg->name()));
                }
            }

            if (!msgNames.empty()) {
                std::string joined;
                for (size_t k = 0; k < msgNames.size(); ++k) {
                    if (k > 0) {
                        joined += ", ";
                    }
                    joined += msgNames[k];
                }

                if (imported.count(depFile) == 0) {
                    printer.Print("import { $msgs$ } from './$file$';\n", "msgs", joined, "file", depFile);
                    imported.insert(depFile);
                }
            }
        }
    }

    // TODO：等待修改为真正的Native动态库
    printer.Print("import { encode } from './protobuf';\n");
    printer.Print("import { decode } from './protobuf';\n");
    printer.Print("\n");
}

/**
 * 生成 package 对应的 export namespace ... {
 * 
 * @param printer
 * @param file
 * @param outNsParts
 */
void Generator::GeneratePackageNamespaceBegin(io::Printer& printer, const FileDescriptor* file,
                                              std::vector<std::string>& outNsParts) const
{
    std::string pkg = STRING_VIEW_TO_STRING(file->package());
    outNsParts.clear();
    if (!pkg.empty()) {
        std::stringstream ss(pkg);
        std::string part;
        while (std::getline(ss, part, '.')) {
            outNsParts.push_back(part);
        }
        for (const auto& ns : outNsParts) {
            printer.Print("export namespace $ns$ {\n", "ns", ns);
            printer.Indent();
        }
    }
}

/**
 * 生成 package namespace 结束（与 Begin 对应）
 * 
 * @param printer
 * @param nsParts
 */
void Generator::GeneratePackageNamespaceEnd(io::Printer& printer, const std::vector<std::string>& nsParts) const
{
    if (!nsParts.empty()) {
        for (size_t i = 0; i < nsParts.size(); ++i) {
            printer.Outdent();
            printer.Print("}\n");
        }
    }
}

/**
 * 根据 protobuf 的枚举描述（EnumDescriptor），输出对应的 ArkTS 枚举声明
 * 
 * @param printer
 * @param enm
 */
void Generator::GenerateEnumDefinition(io::Printer& printer, const EnumDescriptor* enm) const
{
    printer.Print("export enum $name$ {\n", "name", STRING_VIEW_TO_STRING(enm->name()));
    printer.Indent();

    for (int i = 0; i < enm->value_count(); ++i) {
        const EnumValueDescriptor* val = enm->value(i);
        printer.Print("$value$ = $num$", "value", val->name(), "num", std::to_string(val->number()));
        printer.Print(i == enm->value_count() - 1 ? "\n" : ",\n");
    }

    printer.Outdent();
    printer.Print("}\n");
}

/**
 * 遍历当前文件中的所有枚举类型，为每个枚举调用 GenerateEnumDefinition，输出对应的 ArkTS 枚举声明。
 *
 * @param printer
 * @param file
 */
void Generator::GenerateFileLevelEnums(io::Printer& printer, const FileDescriptor* file) const
{
    for (int i = 0; i < file->enum_type_count(); ++i) {
        GenerateEnumDefinition(printer, file->enum_type(i));
        printer.Print("\n");
    }
}

/**
 * 生成嵌套类型（包括 message 与 enum，使用 namespace 包裹）
 * 
 * @param printer
 * @param msg
 */
void Generator::GenerateNestedTypes(io::Printer& printer, const Descriptor* msg) const
{
    bool hasNested = false;

    // 检查是否有嵌套的 message 或 enum（排除 map_entry）
    for (int i = 0; i < msg->nested_type_count(); ++i) {
        const Descriptor* nested = msg->nested_type(i);
        if (!nested->options().map_entry()) {
            hasNested = true;
            break;
        }
    }
    if (msg->enum_type_count() > 0) {
        hasNested = true;
    }

    if (!hasNested) {
        return;
    }

    // 打开父级 namespace（以 Parent 名称为 namespace）
    printer.Print("export namespace $Msg$ {\n", "Msg", STRING_VIEW_TO_STRING(msg->name()));
    printer.Indent();

    // === 先生成嵌套 Enum ===
    for (int i = 0; i < msg->enum_type_count(); ++i) {
        const EnumDescriptor* enumDesc = msg->enum_type(i);
        GenerateEnumDefinition(printer, enumDesc);  // 调用已有的 enum 生成函数
        printer.Print("\n");
    }

    // === 再生成嵌套 Message ===
    for (int i = 0; i < msg->nested_type_count(); ++i) {
        const Descriptor* nested = msg->nested_type(i);
        if (nested->options().map_entry()) {
            continue; // 跳过 map_entry
        }
        GenerateMessage(printer, nested); // 递归生成嵌套类型
    }

    printer.Outdent();
    printer.Print("}\n\n");
}

/**
 * 构造函数生成
 * 
 * @param printer
 * @param msg
 * @param requiredFields
 */
void Generator::GenerateConstructorForMessage(io::Printer& printer, const Descriptor* msg,
                                              const std::vector<const FieldDescriptor*>& requiredFields) const
{
    printer.Print("\nconstructor(properties?: $Msg$) {\n", "Msg", STRING_VIEW_TO_STRING(msg->name()));
    printer.Indent();
    
    // 初始化每个字段的默认值
    printer.Print("if (properties !== undefined) {\n");
    printer.Indent();
    
    // 检查必填字段
    if (!requiredFields.empty()) {
        printer.Print("$Msg$.checkRequiredFields(properties);\n", "Msg", STRING_VIEW_TO_STRING(msg->name()));
    }
    
    // 遍历所有字段
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        const std::string fieldName = STRING_VIEW_TO_STRING(field->name());
        printer.Print("this.$name$ = properties.$name$;\n", "name", fieldName);
    }

    printer.Outdent();
    printer.Print("}\n");

    // 完成构造函数部分
    printer.Outdent();
    printer.Print("}\n\n");
}

/**
 * 根据枚举字段的 required、optional、repeated 属性，生成对应的成员变量、getter/setter 方法及枚举值合法性检查逻辑。
 * 
 * @param printer
 * @param field
 */
void Generator::GenerateEnumField(io::Printer& printer, const FieldDescriptor* field) const
{
    std::string name = SanitizeIdentifier(field->name());
    std::string _name = "_" + name;
    std::string enumName = GetQualifiedEnumName(field->enum_type());
    const EnumDescriptor* enm = field->enum_type();

    int defaultNum = 0;
    if (field->has_default_value()) {
        defaultNum = field->default_value_enum()->number();
    } else if (enm->value_count() > 0) {
        defaultNum = enm->value(0)->number();
    }

    std::string parameter = "code";
    // 枚举值合法性检查条件，例如：code !== 0 && code !== 1 && code !== 2
    std::string enumValuesCondition = GetEnumValuesCondition(field, parameter);

    // ======== REQUIRED ========
    if (field->is_required()) {
        printer.Print("private $_name$: number = $def$;\n", "_name", _name, "def", std::to_string(defaultNum));

        printer.Print(
            "get $name$(): number {\n"
            "  return this.$_name$;\n"
            "}\n\n",
            "name", name, "_name", _name);

        printer.Print(
            "set $name$($parameter$: number) {\n"
            "  if (" + enumValuesCondition + ") {\n"
            "    throw new Error('invalid enum value');\n"
            "  }\n"
            "  this.$_name$ = $parameter$;\n"
            "}\n\n",
            "name", name, "_name", _name, "parameter", parameter);
    }
    // ======== OPTIONAL ========
    else if (field->is_optional()) {
        printer.Print("private $_name$?: number;\n", "_name", _name);

        printer.Print(
            "get $name$(): number | undefined {\n"
            "  return this.$_name$ === undefined ? $default$ : this.$_name$;\n"
            "}\n\n",
            "name", name, "_name", _name, "default", std::to_string(defaultNum));

        printer.Print(
            "set $name$(code: number | undefined) {\n"
            "  if (code !== undefined && (" + enumValuesCondition + ")) {\n"
            "    throw new Error('invalid enum code');\n"
            "  }\n"
            "  this.$_name$ = code;\n"
            "}\n\n",
            "name", name, "_name", _name);

        if (field->has_presence()) {
            printer.Print(
                "public has$name$(): boolean {\n"
                "  return this.$_name$ !== undefined;\n"
                "}\n\n",
                "name", name, "_name", _name);
        }
    }
    // ======== REPEATED ========
    else if (field->is_repeated()) {
        printer.Print("private $_name$: collections.Array<number> = $default$;\n",  "_name", _name, "default", DefaultValue(field));

        printer.Print(
            "get $name$(): collections.Array<number> {\n"
            "  return this.$_name$;\n"
            "}\n\n",
            "name", name, "_name", _name);

        printer.Print(
            "set $name$(values: collections.Array<number>) {\n"
            "  if (values !== undefined) {\n"
            "    for (let code of values) {\n"
            "      if (" + enumValuesCondition + ") {\n"
            "        throw new Error('invalid enum code');\n"
            "      }\n"
            "    }\n"
            "    this.$_name$ = values;\n"
            "  }\n"
            "}\n\n",
            "name", name, "_name", _name);
    }
}

/**
 * 生成 map 类型字段的 ArkTS 成员定义代码。
 * 
 * @param printer
 * @param field
 */
void Generator::GenerateMapField(io::Printer& printer, const FieldDescriptor* field) const
{
    std::string name = SanitizeIdentifier(field->name());
    std::string type = MapProtoTypeToArkTS(field);
    
    const Descriptor* entry = field->message_type();
    const FieldDescriptor* key_field = entry->map_key();
    const FieldDescriptor* val_field = entry->map_value();
    
    if (val_field->type() == FieldDescriptor::TYPE_ENUM) {
        std::string _name = "_" + name;
        std::string keyType  = MapProtoTypeToArkTS(key_field);
        printer.Print("private $_name$: $type$ = $default$;\n", "_name", _name, "type", type, "default", DefaultValue(field));
        printer.Print(
            "get $name$(): collections.Map<$keyType$, number> {\n"
            "  return this.$_name$;\n"
            "}\n\n",
            "name", name, "keyType", keyType, "_name", _name);

        printer.Print(
            "set $name$(enumMap: collections.Map<$keyType$, number>) {\n"
            "  if (enumMap !== undefined) {\n"
            "    enumMap.forEach((code: number, key: $keyType$) => {\n"
            "      if (" + GetEnumValuesCondition(val_field, "code") + ") {\n"
            "        throw new Error('invalid enum code');\n"
            "      }\n"
            "    });\n"
            "    this.$_name$ = enumMap;\n"
            "  }\n"
            "}\n\n",
            "name", name, "keyType", keyType, "_name", _name);
    } else {
        printer.Print("$name$: $type$ = $default$;\n", "name", name, "type", type, "default", DefaultValue(field));
    }
    
}

/**
 * 生成 repeated 类型字段的 ArkTS 成员定义代码。
 * 
 * @param printer
 * @param field
 */
void Generator::GenerateRepeatedField(io::Printer& printer, const FieldDescriptor* field) const
{
    std::string name = SanitizeIdentifier(field->name());
    std::string type = MapProtoTypeToArkTS(field);
    printer.Print("$name$: $type$ = $default$;\n", "name", name, "type", type, "default", DefaultValue(field));
}

/**
 * 生成 optional 类型字段的 ArkTS 成员定义代码。
 * 
 * @param printer
 * @param field
 */
void Generator::GenerateOptionalField(io::Printer& printer, const FieldDescriptor* field) const
{
    std::string name = SanitizeIdentifier(field->name());
    std::string type = MapProtoTypeToArkTS(field);
    if (field->has_presence()) {
        std::string _name = "_" + name;
        printer.Print("private $_name$?: $type$;\n", "_name", _name, "type", type);
        printer.Print(
            "get $name$(): $type$ | undefined {\n"
            "  return this.$_name$ === undefined ? $default$ : this.$_name$;\n"
            "}\n\n",
            "name", name, "_name", _name, "type", type, "default", DefaultValue(field));
        printer.Print(
            "set $name$(value: $type$ | undefined) {\n"
            "  this.$_name$ = value;\n"
            "}\n\n",
            "name", name, "_name", _name, "type", type);
        printer.Print("public has$name$(): boolean {\n  return this.$_name$ !== undefined;\n}\n\n", "name", name, "_name", _name);
    } else {
        printer.Print("$name$?: $type$ = $default$;\n", "name", name, "type", type, "default", DefaultValue(field));
    }
}

/**
 * 根据字段类型（map、enum、repeated、required、optional）分别调用对应生成逻辑，输出成员变量及其默认值、访问器等定义。
 * 
 * @param printer
 * @param field
 */
void Generator::GenerateFieldDeclaration(io::Printer& printer, const FieldDescriptor* field) const
{
    if (!field) {
        return;
    }
    
    std::string name = SanitizeIdentifier(field->name());
    std::string type = MapProtoTypeToArkTS(field);

    // Field labels (required/optional/repeated) are not allowed on map fields
    if (field->is_map()) {
        GenerateMapField(printer, field);
        return ;
    }
    // enum is special
    if (field->enum_type()) {
        GenerateEnumField(printer, field);
        return ;
    }
    // repeated
    if (field->is_repeated()) {
        GenerateRepeatedField(printer, field);
    }
    // required
    else if (field->is_required()) {
        printer.Print("$name$: $type$ = $default$;\n", "name", name, "type", type, "default", DefaultValue(field));
    }
    // singular and optional
    else if (field->is_optional()) {
        GenerateOptionalField(printer, field);
    }
    // unknown field
    else {
        LOG("error field");
    }
}

/**
 * 生成 ArkTS 端的必填字段检查方法。该方法会在运行时验证指定对象中所有 required 字段是否已定义。
 * 
 * @param printer
 * @param msg
 * @param requiredFields
 */
void Generator::GenerateCheckRequiredFields(io::Printer& printer, const Descriptor* msg,
                                            const std::vector<const FieldDescriptor*>& requiredFields) const
{
    if (requiredFields.empty()) {
        return;
    }
    
    printer.Print("private static checkRequiredFields(obj: ESObject): void {\n");
    printer.Indent();
    for (const auto* field : requiredFields) {
        std::string name = STRING_VIEW_TO_STRING(field->name());
        std::string accessName = GetFieldAccessName(field);
        
        printer.Print(
            "if (obj['$accessName$'] === undefined) {\n"
            "  throw new Error(\"Required field '$name$' is missing\");\n"
            "}\n",
            "accessName", accessName, "name", name);
    }
    printer.Outdent();
    printer.Print("}\n");
    printer.Print("\n");
}

/**
 * 生成 ArkTS 端的 encode 静态方法。该方法用于将指定的 message 实例编码为 ArrayBuffer。
 * 
 * @param printer
 * @param msg
 * @param requiredFields
 */
void Generator::GenerateEncodeMethod(io::Printer& printer, const Descriptor* msg, const std::vector<const FieldDescriptor*>& requiredFields) const
{
    const std::string typeName = STRING_VIEW_TO_STRING(msg->name());
    printer.Print("public static encode(message: $typeName$): ArrayBuffer {\n", "typeName", typeName);
    printer.Print("  return encode(message, $typeName$.DESC_BASE64, $typeName$.getTypeUrl());\n", "typeName", typeName);
    printer.Print("}\n");
    printer.Print("\n");
}

/**
 * 该方法用于根据可选的属性对象创建并返回当前 message 类型的实例。
 * 
 * @param printer
 * @param msg
 */
void Generator::GenerateCreateMethod(io::Printer& printer, const Descriptor* msg) const
{
    const std::string typeName = STRING_VIEW_TO_STRING(msg->name());
    printer.Print("public static create(properties?: $typeName$): $typeName$ {\n", "typeName", typeName);
    printer.Print("  return new $typeName$(properties);\n", "typeName", typeName);
    printer.Print("}\n");
    printer.Print("\n");
}

/**
 * 生成 ArkTS 端的 verify 静态方法。该方法用于验证传入对象是否符合当前 message 的类型约束，
 * 包括类型检查、必填字段检查、map/repeated/enum/message 等特殊字段的递归校验。
 * 
 * @param printer
 * @param msg
 */
void Generator::GenerateVerifyMethod(io::Printer& printer, const Descriptor* msg) const
{
    printer.Print("public static verify(obj: ESObject): string | null {\n");
    printer.Indent();
    printer.Print("if (typeof obj !== 'object' || obj === null) return 'object expected';\n");
    printer.Print("const keys = Object.keys(obj);\n\n");

    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        if (!field) {
            continue;
        }

        std::string name = STRING_VIEW_TO_STRING(field->name());
        std::string accessName = GetFieldAccessName(field);
        std::string basicType = MapProtoTypeToArkTS(field);

        // ========== map ==========
        if (field->is_map()) {
            const Descriptor* entry = field->message_type();
            const FieldDescriptor* key_field = entry->map_key();
            const FieldDescriptor* val_field = entry->map_value();

            printer.Print("if (keys.includes('$access$')) {\n", "access", accessName);
            printer.Indent();
            printer.Print("if (!(obj['$access$'] instanceof collections.Map)) return '$name$: Map expected';\n",
                          "access", accessName, "name", name);
            printer.Print("try {\n");
            printer.Indent();
            printer.Print("obj['$access$'].forEach((value: ESObject, key: ESObject) => {\n", "access", accessName);
            printer.Indent();

            // 键检查
            switch (key_field->type()) {
                case FieldDescriptor::TYPE_STRING:
                    printer.Print("if (typeof key !== 'string') throw new Error('$name$: map key string expected');\n",
                                  "name", name);
                    break;
                case FieldDescriptor::TYPE_INT64:
                case FieldDescriptor::TYPE_UINT64:
                case FieldDescriptor::TYPE_SINT64:
                case FieldDescriptor::TYPE_FIXED64:
                case FieldDescriptor::TYPE_SFIXED64:
                    printer.Print("if (typeof key !== 'bigint') throw new Error('$name$: map key bigint expected');\n",
                                  "name", name);
                    break;
                default:
                    printer.Print("if (typeof key !== 'number') throw new Error('$name$: map key number expected');\n",
                                  "name", name);
                    break;
            }

            // 值检查
            if (val_field->type() == FieldDescriptor::TYPE_MESSAGE) {
                std::string nestedValType = GetQualifiedMessageName(val_field->message_type());
                printer.Print("const err = $Type$.verify(value);\n", "Type", nestedValType);
                printer.Print("if (err) throw new Error('$name$: ' + err);\n", "name", name);
            } else if (val_field->type() == FieldDescriptor::TYPE_ENUM) {
                std::string enumName = GetQualifiedEnumName(val_field->enum_type());
                printer.Print("const _vals = Object.values($Enum$).filter(v => typeof v === 'number');\n", "Enum", enumName);
                printer.Print("if (!_vals.includes(value)) throw new Error('$name$: map value enum expected');\n",
                              "name", name);
            } else if (val_field->type() == FieldDescriptor::TYPE_BYTES) {
                printer.Print("if (!(value instanceof collections.Uint8Array)) throw new Error('$name$: map value Uint8Array expected');\n",
                              "name", name);
            } else {
                std::string valType = MapProtoTypeToArkTS(val_field);
                printer.Print("if (typeof value !== '$type$') throw new Error('$name$: map value $type$ expected');\n",
                              "name", name, "type", valType);
            }

            printer.Outdent();
            printer.Print("});\n");
            printer.Outdent();
            printer.Print("} catch (error) { return error.message; }\n");
            printer.Outdent();
            printer.Print("}\n\n");
            continue;
        }

        // ========== repeated ==========
        if (field->is_repeated()) {
            printer.Print("if (keys.includes('$access$')) {\n", "access", accessName);
            printer.Indent();
            printer.Print("if (!(obj['$access$'] instanceof collections.Array)) return '$name$: Array expected';\n",
                          "access", accessName, "name", name);

            if (field->type() == FieldDescriptor::TYPE_MESSAGE) {
                std::string nestedType = GetQualifiedMessageName(field->message_type());
                printer.Print("for (let i = 0; i < obj['$access$'].length; i++) {\n", "access", accessName);
                printer.Indent();
                printer.Print("const err = $Type$.verify(obj['$access$'][i]);\n", "Type", nestedType, "access", accessName);
                printer.Print("if (err) return '$name$.' + err;\n", "name", name);
                printer.Outdent();
                printer.Print("}\n");
            } else if (field->type() == FieldDescriptor::TYPE_ENUM) {
                std::string enumName = GetQualifiedEnumName(field->enum_type());
                printer.Print("const _vals = Object.values($Enum$).filter(v => typeof v === 'number');\n", "Enum", enumName);
                printer.Print("for (let i = 0; i < obj['$access$'].length; i++) {\n", "access", accessName);
                printer.Indent();
                printer.Print("if (!_vals.includes(obj['$access$'][i])) return '$name$: enum[] expected';\n",
                              "access", accessName, "name", name);
                printer.Outdent();
                printer.Print("}\n");
            } else if (field->type() == FieldDescriptor::TYPE_BYTES) {
                printer.Print("for (let i = 0; i < obj['$access$'].length; i++) {\n", "access", accessName);
                printer.Indent();
                printer.Print("if (!(obj['$access$'][i] instanceof collections.Uint8Array)) return '$name$: Uint8Array[] expected';\n",
                              "access", accessName, "name", name);
                printer.Outdent();
                printer.Print("}\n");
            } else {
                printer.Print("for (let i = 0; i < obj['$access$'].length; i++) {\n", "access", accessName);
                printer.Indent();
                printer.Print("if (typeof obj['$access$'][i] !== '$type$') return '$name$: $type$[] expected';\n",
                              "access", accessName, "name", name, "type", MapProtoScalarTypeToArkTS(field));
                printer.Outdent();
                printer.Print("}\n");
            }

            printer.Outdent();
            printer.Print("}\n\n");
            continue;
        }

        // ========== required ==========
        if (field->is_required()) {
            printer.Print("if (!keys.includes('$access$')) {\n", "access", accessName);
            printer.Indent();
            printer.Print("return '$name$: missing required field';\n", "name", name);
            printer.Outdent();
            printer.Print("} else {\n");
            printer.Indent();
        
            switch (field->type()) {
                case FieldDescriptor::TYPE_MESSAGE: {
                    std::string nestedType = GetQualifiedMessageName(field->message_type());
                    printer.Print("if (typeof obj['$access$'] !== 'object' || obj['$access$'] === null)\n",
                                  "access", accessName);
                    printer.Indent();
                    printer.Print("return '$name$: object expected';\n",
                                  "name", name);
                    printer.Outdent();
                    printer.Print("const err_$name$ = $Type$.verify(obj['$access$']);\n",
                                  "name", name, "access", accessName, "Type", nestedType);
                    printer.Print("if (err_$name$) return '$name$.' + err_$name$;\n",
                                  "name", name, "name", name);
                    break;
                }
                case FieldDescriptor::TYPE_ENUM: {
                    std::string enumName = GetQualifiedEnumName(field->enum_type());
                    printer.Print("if (typeof obj['$access$'] !== 'number')\n",
                                  "access", accessName);
                    printer.Indent();
                    printer.Print("return '$name$: enum value expected';\n",
                                  "name", name);
                    printer.Outdent();
                    printer.Print("const _vals = Object.values($Enum$).filter(v => typeof v === 'number');\n",
                                  "Enum", enumName);
                    printer.Print("if (!_vals.includes(obj['$access$'])) return '$name$: invalid enum value';\n",
                                  "access", accessName, "name", name);
                    break;
                }
                case FieldDescriptor::TYPE_BYTES:
                    printer.Print("if (!(obj['$access$'] instanceof collections.Uint8Array))\n",
                                  "access", accessName);
                    printer.Indent();
                    printer.Print("return '$name$: Uint8Array expected';\n",
                                  "name", name);
                    printer.Outdent();
                    break;
                default:
                    printer.Print("if (typeof obj['$access$'] !== '$type$')\n",
                                  "access", accessName, "type", basicType);
                    printer.Indent();
                    printer.Print("return '$name$: $type$ expected';\n",
                                  "name", name, "type", basicType);
                    printer.Outdent();
                    break;
            }
        
            printer.Outdent();
            printer.Print("}\n\n"); // 结束 else
            continue;
        }

        // ========== optional / singular ==========
        printer.Print("if (keys.includes('$access$')) {\n", "access", accessName);
        printer.Indent();

        switch (field->type()) {
            case FieldDescriptor::TYPE_MESSAGE: {
                std::string nestedType = GetQualifiedMessageName(field->message_type());
                printer.Print("const err_$name$ = $Type$.verify(obj['$access$']);\n",
                              "name", name, "access", accessName, "Type", nestedType);
                printer.Print("if (err_$name$) return '$name$.' + err_$name$;\n",
                              "name", name, "name", name);
                break;
            }
            case FieldDescriptor::TYPE_ENUM: {
                std::string enumName = GetQualifiedEnumName(field->enum_type());
                printer.Print("const _vals = Object.values($Enum$).filter(v => typeof v === 'number');\n", "Enum", enumName);
                printer.Print("if (!_vals.includes(obj['$access$'])) return '$name$: enum value expected';\n",
                              "access", accessName, "name", name);
                break;
            }
            case FieldDescriptor::TYPE_BYTES:
                printer.Print("if (!(obj['$access$'] instanceof collections.Uint8Array)) return '$name$: Uint8Array expected';\n",
                              "access", accessName, "name", name);
                break;
            default:
                printer.Print("if (typeof obj['$access$'] !== '$type$') return '$name$: $type$ expected';\n",
                              "access", accessName, "name", name, "type", basicType);
                break;
        }

        printer.Outdent();
        printer.Print("}\n\n");
    }

    printer.Print("return null;\n");
    printer.Outdent();
    printer.Print("}\n\n");
}


/**
 * decode 方法生成
 * 
 * @param printer
 * @param msg
 * @param requiredFields
 */
void Generator::GenerateDecodeMethod(io::Printer& printer, const Descriptor* msg, const std::vector<const FieldDescriptor*>& requiredFields) const
{
    const std::string typeName = STRING_VIEW_TO_STRING(msg->name());
    printer.Print("public static decode(buffer: ArrayBuffer): $Msg$ {\n", "Msg", typeName);
    printer.Indent();
    printer.Print("const obj: ESObject = decode(buffer, $typeName$.DESC_BASE64, $typeName$.getTypeUrl());\n", "typeName", typeName);

    // optional default value patch
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        if (field->is_optional() && field->has_default_value()) {
            printer.Print(
                "if (obj['$name$'] === undefined) {\n"
                "  obj['$name$'] = $default$;\n"
                "}\n",
                "name", field->name(),
                "default", DefaultValue(field));
        }
    }

    if (!requiredFields.empty()) {
        printer.Print("$Msg$.checkRequiredFields(obj);\n", "Msg", STRING_VIEW_TO_STRING(msg->name()));
    }
    printer.Print("return new $Msg$();\n", "Msg", STRING_VIEW_TO_STRING(msg->name()));
    printer.Outdent();
    printer.Print("}\n\n");
}

/**
 * 为消息类型生成 `getTypeUrl` 方法，返回该消息类型的标准类型 URL。
 * 如果消息包含嵌套的消息类型，则递归构建类型 URL。
 * 
 * @param printer 用于输出的打印流。
 * @param msg 当前待生成的消息描述符，表示需要生成 `getTypeUrl` 方法的消息类型。
 */
void Generator::GenerateGetTypeUrlMethod(io::Printer& printer, const Descriptor* msg) const
{
    // 获取消息类型的包名和消息类型名称
    const FileDescriptor* file = msg->file();
    std::string package = STRING_VIEW_TO_STRING(file->package());
    std::string messageName = STRING_VIEW_TO_STRING(msg->name());

    // 生成 `getTypeUrl` 方法的代码
    printer.Print("public static getTypeUrl(): string {\n");

    // 检查是否为嵌套消息
    if (msg->containing_type() != nullptr) {
        // 如果是嵌套消息，则递归获取父消息的类型 URL
        std::string parentTypeUrl = GetQualifiedMessageName(msg->containing_type());
        printer.Print("  return \"$parentTypeUrl$.$msg$\";\n", "parentTypeUrl", parentTypeUrl, "msg", messageName);
    } else {
        // 如果是顶层消息
        if (package != "") {
            printer.Print("  return \"$package$.$msg$\";\n", "package", package, "msg", messageName);
        } else {
            printer.Print("  return \"$msg$\";\n", "msg", messageName);
        }
    }
    
    printer.Print("}\n\n");
}

/**
 * 生成 ArkTS 端 oneof 字段的定义与访问方法。
 * 
 * @param printer
 * @param msg
 * @param oneof_idx
 */
void Generator::GenerateOneOfField(io::Printer& printer, const Descriptor* msg, int oneof_idx) const
{
    const OneofDescriptor* oneof = msg->oneof_decl(oneof_idx);
    
    if (oneof->field_count() == 1) {
        // proto3 optional 或者 single field oneof，处理为 optional
        GenerateFieldDeclaration(printer, oneof->field(0));
        return ;
    }
    
    // 先声明 _result 的类型为所有成员类型的联合（去重）
    std::unordered_set<std::string> seenTypes;
    std::string unionTypes;
    for (int i = 0; i < oneof->field_count(); ++i) {
        const FieldDescriptor* field = oneof->field(i);
        std::string t = MapProtoTypeToArkTS(field);
        if (seenTypes.insert(t).second) { // 只有新类型才添加
            if (!unionTypes.empty()) {
                unionTypes += " | ";
            }
            unionTypes += t;
        }
    }
    if (unionTypes.empty()) {
        unionTypes = "ESObject";
    }
    
    printer.Print("private _$oneofName$: $union$ | undefined;\n", "oneofName", SanitizeIdentifier(oneof->name()), "union", unionTypes);

    // 成员私有字段
    for (int i = 0; i < oneof->field_count(); ++i) {
        const FieldDescriptor* field = oneof->field(i);
        printer.Print("private _$name$?: $type$;\n",
        "name", SanitizeIdentifier(field->name()),
        "type", MapProtoTypeToArkTS(field));
    }
    printer.Print("\n");
        
    // set/get 方法：每个 set 会清除其他成员并设置 _result
    for (int i = 0; i < oneof->field_count(); ++i) {
        const FieldDescriptor* field = oneof->field(i);
        std::string methodName = STRING_VIEW_TO_STRING(field->name());
        std::string name = SanitizeIdentifier(field->name());
        std::string type = MapProtoTypeToArkTS(field);
        
        std::string parameter = "value";
        
        // set 方法
        printer.Print("set $name$($parameter$: $type$ | undefined) {\n", "name", name, "type", type, "parameter", parameter);
        // 清除其他成员
        for (int j = 0; j < oneof->field_count(); ++j) {
            if (j == i) {
                continue;
            }
            printer.Print("  this._$other$ = undefined;\n", "other", SanitizeIdentifier(oneof->field(j)->name()));
        }
        // 设置当前成员和 result
        if (field->enum_type()) {
            std::string enumValuesCondition = GetEnumValuesCondition(field, "value");
            printer.Print("  if (" + enumValuesCondition + ") {\n"
                          "    throw new Error('invalid enum code');\n"
                          "  }\n");
        }
        printer.Print("  this._$name$ = $parameter$;\n", "name", name, "parameter", parameter);
        printer.Print("  this._$oneofName$ = $parameter$;\n", "oneofName", SanitizeIdentifier(oneof->name()), "parameter", parameter);
        printer.Print("}\n\n");
    
        // get 方法
        printer.Print("get $name$(): $type$ | undefined {\n  return this._$name$;\n}\n\n", "name", name, "type", type);
    }

    // result getter
    printer.Print("get $oneofName$(): $union$ | undefined {\n  return this._$oneofName$;\n}\n\n",
    "oneofName", SanitizeIdentifier(oneof->name()), "union", unionTypes);
}

/**
 * 生成当前文件的 Base64 编码 Descriptor。
 * 
 * @param printer
 */
void Generator::GenerateDesc(io::Printer& printer) const
{
    // 构造完整 descriptorSet（包含当前文件及其依赖）
    FileDescriptorSet descriptorSet;
    g_current_file->CopyTo(descriptorSet.add_file());
    for (int i = 0; i < g_current_file->dependency_count(); i++) {
        g_current_file->dependency(i)->CopyTo(descriptorSet.add_file());
    }

    // 序列化为二进制
    std::string descBinary;
    descriptorSet.SerializeToString(&descBinary);

    // Base64 编码
    static const char* base64_chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    std::string base64;
    int val = 0, valb = -6;
    for (unsigned char c : descBinary) {
        val = (val << 8) + c;
        valb += 8;
        while (valb >= 0) {
            base64.push_back(base64_chars[(val >> valb) & 0x3F]);
            valb -= 6;
        }
    }
    if (valb > -6) {
        base64.push_back(base64_chars[((val << 8) >> (valb + 8)) & 0x3F]);
    }
    while (base64.size() % 4) {
        base64.push_back('=');
    }

    // 控制行宽，添加换行与缩进
    std::ostringstream formatted;
    const int maxLine = 80;
    std::string indent = "        "; // 两层缩进（4 空格 * 2）
    for (size_t i = 0; i < base64.size(); i += maxLine) {
        std::string segment = base64.substr(i, maxLine);
        formatted << indent << "\"" << segment << "\"";
        if (i + maxLine < base64.size()) {
            formatted << " +\n";
        }
    }

    // 打印结果：赋值换行 + 两层缩进的 Base64 段
    printer.Print("private static DESC_BASE64: string =\n$desc$\n\n", "desc", formatted.str());
}

/**
 * 生成 ArkTS 中的 message 类定义。
 * 
 * @param printer
 * @param msg
 */
void Generator::GenerateMessage(io::Printer& printer, const Descriptor* msg) const
{
    if (msg->options().map_entry()) {
        return; // 跳过 protobuf 自动生成的 map entry
    }

    // TODO: 根据选项生成 sendable
    printer.Print("@Sendable\n");
    printer.Print("export class $Msg$ {\n", "Msg", STRING_VIEW_TO_STRING(msg->name()));
    printer.Indent();

    GenerateDesc(printer);

    std::vector<const FieldDescriptor*> requiredFields;

    std::unordered_set<const OneofDescriptor*> processedOneofs;
    
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        
        PrintProcessField(field);
        
        const OneofDescriptor* oneof = field->containing_oneof();
        
        // 注意： proto3 中 optional 会被视为 oneof，proto2 中 optional 被视为 oneof
        if (oneof) {
            // 如果这个 oneof 已经处理过，跳过后续字段
            if (processedOneofs.count(oneof)) {
                continue;
            }
            // 只在 oneof 第一个字段时生成一次整个 oneof block
            GenerateOneOfField(printer, msg, oneof->index());
            processedOneofs.insert(oneof);
        } else {
            // 非 oneof 普通字段
            GenerateFieldDeclaration(printer, field);
            if (field->is_required()) {
                requiredFields.push_back(field);
            }
        }
    }

    // ---------- constructor ----------
    GenerateConstructorForMessage(printer, msg, requiredFields);

    // ---------- check required fields ----------
    GenerateCheckRequiredFields(printer, msg, requiredFields);
    
    // ---------- create ----------
    GenerateCreateMethod(printer, msg);
    
    // ---------- encode ----------
    GenerateEncodeMethod(printer, msg, requiredFields);
    
    // ---------- decode ----------
    GenerateDecodeMethod(printer, msg, requiredFields);
    
    // ---------- verify ----------
    GenerateVerifyMethod(printer, msg);
    
    // ---------- getTypeUrl ----------
    GenerateGetTypeUrlMethod(printer, msg);

    printer.Outdent();
    printer.Print("}\n\n");

    // ---------- nested types ----------
    GenerateNestedTypes(printer, msg);
}

/**
 * 生成指定文件中的所有 message 类。
 * 
 * @param printer
 * @param file
 */
void Generator::GenerateAllMessages(io::Printer& printer, const FileDescriptor* file) const
{
    for (int i = 0; i < file->message_type_count(); ++i) {
        GenerateMessage(printer, file->message_type(i));
    }
}

/**
 * 生成单个 proto 文件的完整 ArkTS 输出内容。
 * 
 * @param printer
 * @param file
 */
void Generator::GenerateFileContent(io::Printer& printer, const FileDescriptor* file) const
{
    // imports
    GenerateImports(printer, file);

    // package begin
    std::vector<std::string> nsParts;
    GeneratePackageNamespaceBegin(printer, file, nsParts);

    // file-level enums
    GenerateFileLevelEnums(printer, file);

    // messages
    GenerateAllMessages(printer, file);

    // package end
    GeneratePackageNamespaceEnd(printer, nsParts);
}

/**
 * 生成 Any 类型的构造函数
 * 
 * @param printer
 */
void GenerateAnyConstructor(io::Printer& printer)
{
    printer.Print(
        "constructor(properties?: Any) {\n"
        "  if (properties !== undefined) {\n"
        "    this.type_url = properties.type_url || \"\";\n"  // 如果没有传递，使用空字符串作为默认值
        "    this.value = properties.value || new collections.Uint8Array();\n"  // 如果没有传递，初始化为空的 Uint8Array
        "  }\n"
        "}\n\n"
    );
}

/**
 * 生成 Any 类型的字段声明部分
 * 
 * @param printer
 */
void GenerateAnyFieldDeclaration(io::Printer& printer)
{
    printer.Print("type_url: string = \"\";\n");
    printer.Print("value: collections.Uint8Array = new collections.Uint8Array();\n");
}

/**
 * 生成 Any 类型的 PackFrom 方法
 * 
 * @param printer
 */
void GenerateAnyPackFrom(io::Printer& printer)
{
    printer.Print(
        "public PackFrom(message: ESObject): boolean {\n"
        "  if (!message || typeof message !== 'object') return false;\n"
        "  this.type_url = \"type.googleapis.com/\" + message.constructor.name;\n"
        "  return true;\n"
        "}\n\n"
    );
}

/**
 * 生成 Any 类型的 PackFromWithPrefix 方法
 * 
 * @param printer
 */
void GenerateAnyPackFromWithPrefix(io::Printer& printer)
{
    printer.Print(
        "public PackFromWithPrefix(message: ESObject, typeUrlPrefix: string): boolean {\n"
        "  if (!message || typeof message !== 'object') return false;\n"
        "  this.type_url = typeUrlPrefix + \"/\" + message.constructor.name;\n"
        "  return true;\n"
        "}\n\n"
    );
}

/**
 * 生成 Any 类型的 UnpackTo 方法
 * 
 * @param printer
 */
void GenerateAnyUnpackTo(io::Printer& printer)
{
    printer.Print(
        "public UnpackTo<T>(typeUrl: string): T | null {\n"
        "  if (this.type_url !== typeUrl) return null;\n"
        "  return null;\n"
        "}\n\n"
    );
}

/**
 * 生成 Any 类型的 create 方法
 * 
 * @param printer
 */
void GenerateAnyCreate(io::Printer& printer)
{
    printer.Print(
        "public static create(properties?: Any): Any {\n"
        "  return new Any(properties);\n"
        "}\n\n"
    );
}

/**
 * 生成 Any 类型的 verify 方法
 * 
 * @param printer
 */
void GenerateAnyVerify(io::Printer& printer)
{
    printer.Print(
        "public static verify(obj: ESObject): string | null {\n"
        "  if (typeof obj !== 'object' || obj === null) return 'object expected';\n"
        "  if (!obj['type_url'] || typeof obj['type_url'] !== 'string') return 'type_url: string expected';\n"
        "  if (!(obj['value'] instanceof collections.Uint8Array)) return 'value: Uint8Array expected';\n"
        "  return null;\n"
        "}\n\n"
    );
}

/**
 * 生成内置类型 `google.protobuf.Any` 的 ArkTS 实现文件。
 * 
 * @param context
 */
void Generator::GenerateAnyFile(GeneratorContext* context) const
{
    std::string output_filename = GetArkTSOutputFileName(g_current_file->name());
    std::unique_ptr<google::protobuf::io::ZeroCopyOutputStream> out(context->Open(output_filename));
    io::Printer printer(out.get(), '$');

    printer.Print("import { collections } from \"@kit.ArkTS\";\n\n");
    
    printer.Print("export namespace google {\n");
    printer.Indent();
    printer.Print("export namespace protobuf {\n");
    printer.Indent();
    printer.Print("@Sendable\n");
    printer.Print("export class Any {\n");
    printer.Indent();
    
    GenerateAnyFieldDeclaration(printer);  // 生成字段
    
    // 生成方法
    GenerateAnyConstructor(printer);  // 生成构造函数
    GenerateAnyPackFrom(printer);  // PackFrom
    GenerateAnyPackFromWithPrefix(printer);  // PackFromWithPrefix
    GenerateAnyUnpackTo(printer);  // UnpackTo
    GenerateAnyCreate(printer);  // create
    GenerateAnyVerify(printer);  // verify

    printer.Outdent();
    printer.Print("}\n");
    printer.Outdent();
    printer.Print("}\n");
    printer.Outdent();
    printer.Print("}\n");
}

/**
 * 生成单个 proto 文件对应的 ArkTS 源文件。
 * 
 * @param file
 * @param context
 */
void Generator::GenerateSingleFile(const FileDescriptor* file, GeneratorContext* context) const
{
    LOG("Generating file: " + STRING_VIEW_TO_STRING(file->name()));  // 记录日志
    
    g_current_file = file;

    // 处理特殊文件 any.proto
    if (file->name() == "any.proto") {
        GenerateAnyFile(context);
        return;
    }

    std::string output_filename = GetArkTSOutputFileName(file->name());
    std::unique_ptr<google::protobuf::io::ZeroCopyOutputStream> out(context->Open(output_filename));
    io::Printer printer(out.get(), '$');

    GenerateFileContent(printer, file);
}

/**
 * 递归生成指定文件及其所有依赖文件的 ArkTS 源文件。
 * 
 * @param file
 * @param context
 * @param all_files
 * @param generated
 */
void Generator::GenerateFileAndDeps(const FileDescriptor* file, GeneratorContext* context,
                    std::set<const FileDescriptor*>* all_files, std::set<const FileDescriptor*>* generated) const
{
    if (generated->count(file)) {
        return;
    }
    generated->insert(file);

    // 先生成依赖
    for (int i = 0; i < file->dependency_count(); ++i) {
        const FileDescriptor* dep = file->dependency(i);
        if (all_files->count(dep)) {
            GenerateFileAndDeps(dep, context, all_files, generated);
        }
    }

    // 再生成本文件
    GenerateSingleFile(file, context);
}

/**
 * 按依赖顺序生成所有 ArkTS 源文件。
 * 
 * @param files
 * @param context
 */
void Generator::GenerateFilesInDepOrder(const std::vector<const FileDescriptor*>& files, GeneratorContext* context) const
{

    std::set<const FileDescriptor*> all_files(files.begin(), files.end());
    std::set<const FileDescriptor*> generated;

    for (auto* file : files) {
        GenerateFileAndDeps(file, context, &all_files, &generated);
    }
}

/**
 * 生成所有 ArkTS 源文件的入口函数。
 * 
 * @param files
 * @param parameter
 * @param context
 * @param error
 * @return
 */
bool Generator::GenerateAll(const std::vector<const FileDescriptor*>& files, const std::string& parameter,
                 GeneratorContext* context, std::string* error) const
{
    // TODO: parameter 处理
    GenerateFilesInDepOrder(files, context);
    return true;
}

} // namespace arkts
} // namespace compiler
} // namespace protobuf
} // namespace google

int main(int argc, char** argv)
{
    // 初始化日志，清空文件
    google::protobuf::compiler::arkts::Logger::initialize();
    // 记录程序启动日志
    google::protobuf::compiler::arkts::LOG("Program started.");
    
    std::unique_ptr<google::protobuf::compiler::CodeGenerator>
                                                    generator(new google::protobuf::compiler::arkts::Generator());
    return google::protobuf::compiler::PluginMain(argc, argv, generator.get());
}