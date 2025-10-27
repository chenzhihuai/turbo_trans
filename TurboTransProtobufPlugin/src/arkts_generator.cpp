/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#include <iostream>
#include <iomanip>
#include <vector>
#include <sstream>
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

// prefix type
static constexpr std::string_view INTERFACE_PREFIX = "I";
static constexpr std::string_view FIELD_PREFIX = "_";

// ArkTS modules
static const std::string_view ARKTS_MODULE_COLLECTIONS = "collections";
static const std::string_view ARKTS_MODULE_LANG = "lang";

// ArkTS types
static constexpr std::string_view ARKTS_TYPE_ESOBJECT = "ESObject";
static constexpr std::string_view ARKTS_TYPE_NUMBER = "number";
static constexpr std::string_view ARKTS_TYPE_BIGINT = "bigint";
static constexpr std::string_view ARKTS_TYPE_STRING = "string";
static constexpr std::string_view ARKTS_TYPE_BOOLEAN = "boolean";
static constexpr std::string_view ARKTS_TYPE_UINT8ARRAY = "Uint8Array";
static constexpr std::string_view ARKTS_TYPE_ARRAY = "Array";
static constexpr std::string_view ARKTS_TYPE_MAP = "Map";
static constexpr std::string_view ARKTS_TYPE_ARRAYBUFFER = "ArrayBuffer";
static constexpr std::string_view ARKTS_TYPE_RECORD = "Record";

/**
 * enum 类型处理为 number
 */
static constexpr std::string_view ENUM_TYPE = ARKTS_TYPE_NUMBER;

class Logger {
public:
    // 静态方法用于初始化日志文件，每次程序启动时覆盖日志文件
    static void Initialize()
    {
        // 打开文件进行清空（覆盖文件内容）
        std::ofstream logFile("log.txt", std::ios::out | std::ios::trunc);  // 使用 trunc 标志来覆盖文件
        if (logFile.is_open()) {
            logFile.close();
        } else {
            std::cerr << "Unable to open log file for initialization." << std::endl;
        }
    }

    // 静态方法用于记录日志信息
    static void Log(const std::string& message, const std::string& function, int line)
    {
        // 打开文件进行追加写入
        std::ofstream logFile("log.txt", std::ios::out | std::ios::app);
        if (logFile.is_open()) {
            // 写入包含函数名和行号的日志信息
            logFile << "[" << function << " : Line " << line << "] " << message << std::endl;
            logFile.close();
        } else {
            std::cerr << "Unable to open log file." << std::endl;
        }
    }
};

// 宏定义，用于记录日志并自动获取当前函数名和行号
inline void Log(const std::string& message, const char* function = __builtin_FUNCTION(), int line = __builtin_LINE())
{
    Logger::Log(message, function, line);
}

inline std::string StringViewToString(std::string_view sv)
{
    return std::string(sv);
}

// 错误码
// 标准异常
const int ERROR_STD_EXCEPTION   = 6000;
// 未知异常
const int ERROR_UNKNOWN         = 6001;
// Sendable异常
const int ERROR_SENDABLE_NESTED = 6002;
// TreeNode添加异常
const int ERROR_TREE_NODE_ADD   = 6003;

const std::unordered_map<int, std::string> g_errorMap = {
    {ERROR_UNKNOWN, "Unknown exception occurred."},
    {ERROR_STD_EXCEPTION, "Unexpected standard exception occurred."},
    {ERROR_SENDABLE_NESTED, "The 'Sendable' annotation cannot be applied to nested types."},
    {ERROR_TREE_NODE_ADD, "Failed to add a node to the tree."},
};

/**
 * 异常信息类，含错误码（code_）与详细错误信息（message_）。
 */
class ProtoToArkTSException : public std::exception {
public:
    ProtoToArkTSException(int code, const std::string& message) : code_(code), message_(message) {}
    
    int Code() const noexcept
    {
        return code_;
    }
    
    const std::string& Message() const noexcept
    {
        return message_;
    }

private:
    int code_;
    std::string message_;
};

/**
 * 全局选项
 */
static GeneratorOptions g_options;

/**
 * 命名模式 映射表
 */
static const std::unordered_map<std::string, GeneratorOptions::NamingPattern> g_name_pattern = {
    {"DefaultPattern", GeneratorOptions::DefaultPattern},
    {"CamelCase", GeneratorOptions::CamelCase}
};

/**
 * 日志级别 映射表
 */
static const std::unordered_map<std::string, GeneratorOptions::LogPattern> g_log_pattern = {
    {"DefaultLog", GeneratorOptions::DefaultLog},
    {"Debug", GeneratorOptions::Debug}
};

/**
 * 解析命令行选项
 * @param options
 * @param error
 * @return
 */
bool GeneratorOptions::ParseFromOptions(const std::vector<std::pair<std::string, std::string>>& options,
                                        std::string* error)
{
    for (const auto& [key, value] : options) {
        if (key == "namePattern") {
            auto it = g_name_pattern.find(value);
            if (it != g_name_pattern.end()) {
                g_options.namePattern = it->second;
            } else {
                *error = "Unexpected option value for namePattern: " + value;
                return false;
            }
        } else if (key == "sendable") {
            if (value == "true") {
                sendable = true;
            } else if (value == "false") {
                sendable = false;
            } else {
                *error = "Unexpected option value for sendable: " + value;
                return false;
            }
        } else if (key == "logPattern") {
            auto it = g_log_pattern.find(value);
            if (it != g_log_pattern.end()) {
                g_options.logPattern = it->second;
            } else {
                *error = "Unexpected option value for logPattern: " + value;
                return false;
            }
        } else {
            *error = "Unknown option: " + key;
            return false;
        }
    }
    return true;
}

/**
 * 去掉 .proto 后缀
 * @param name
 * @return
 */
std::string StripProtoSuffix(std::string_view name)
{
    static constexpr std::string_view kProtoSuffix = ".proto";

    if (name.size() > kProtoSuffix.size() &&
        name.compare(name.size() - kProtoSuffix.size(), kProtoSuffix.size(), kProtoSuffix) == 0) {
        return std::string(name.substr(0, name.size() - kProtoSuffix.size()));
    }

    return std::string(name);
}

/**
 * 获取生成 ArkTS 文件名
 * @param proto_name
 * @return
 */
std::string GetArkTSOutputFileName(std::string_view protoFileName)
{
    return StripProtoSuffix(protoFileName) + ".ets";
}

/**
 * 关键字命名转换
 * 如果标识符命中关键字或内建类型，则在前面加前缀 "PB_"；
 * 如果本身已经以 "PB_" 开头，也继续再加一个 "PB_"（即 "PB_PB_xxx"）；
 * @param name_sv
 * @return
 */
std::string GetArkTSSafeIdentifier(std::string_view msgName)
{
    static const std::set<std::string> arkTSReserved = {
        // ---- ArkTS language keywords ----
        "abstract", "any", "as", "async", "await", "bigint", "boolean", "break", "case", "catch",
        "class", "const", "constructor", "continue", "declare", "default", "delete", "do", "else",
        "enum", "export", "extends", "false", "final", "finally", "for", "from", "function", "get",
        "if", "implements", "import", "in", "instanceof", "interface", "is", "let", "module",
        "namespace", "new", "null", "number", "package", "private", "protected", "public", "return",
        "set", "static", "super", "string", "switch", "symbol", "this", "throw", "true", "try",
        "typeof", "undefined", "void", "while", "with", "yield",

        // ---- Built-in types ----
        "Array", "ArrayBuffer", "BigInt", "BigInt64Array", "BigUint64Array", "Boolean", "DataView",
        "Date", "Error", "Float32Array", "Float64Array", "Function", "JSON", "Map", "Number",
        "Object", "Promise", "RangeError", "Record", "RegExp", "Set", "SharedArrayBuffer", "String",
        "Symbol", "Uint8Array", "Uint8ClampedArray", "Uint16Array", "Uint32Array", "WeakMap",
        "WeakRef", "WeakSet"
    };

    std::string newName(msgName);

    // 检查是否是关键字
    bool isReserved = arkTSReserved.count(newName) > 0;

    // 检查是否以 "PB_" 开头
    bool hasPBPrefix = newName.rfind("PB_", 0) == 0;
    if (isReserved || hasPBPrefix) {
        newName = "PB_" + newName;
    }

    return newName;
}

/**
 * 获取指定 proto 文件的模块名
 * 具体逻辑：
 * 1. 去掉文件名的 ".proto" 后缀；
 * 2. 截取文件路径中的最后一部分（去除目录路径，只保留文件名）；
 * 3. 将文件名中包含的非法标识符字符（如 '-' 和 '.'）替换为下划线 '_'；
 * @param f
 * @return
 */
std::string GetProtoModuleName(const FileDescriptor* file)
{
    if (!file) {
        return "";
    }
    std::string base = StripProtoSuffix(file->name());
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
 * 根据 sendable 情况选取 Uint8Array 容器
 * @return
 */
std::string GetUint8ArrayType()
{
    if (g_options.sendable) {
        return StringViewToString(ARKTS_MODULE_COLLECTIONS) + "." + StringViewToString(ARKTS_TYPE_UINT8ARRAY);
    } else {
        return StringViewToString(ARKTS_TYPE_UINT8ARRAY);
    }
}

/**
 * 根据 sendable 情况选取 Array 容器
 * @return
 */
std::string GetArrayType()
{
    if (g_options.sendable) {
        return StringViewToString(ARKTS_MODULE_COLLECTIONS) + "." + StringViewToString(ARKTS_TYPE_ARRAY);
    } else {
        return StringViewToString(ARKTS_TYPE_ARRAY);
    }
}

/**
 * 根据 sendable 情况选取 Map 容器
 * @return
 */
std::string GetMapType()
{
    if (g_options.sendable) {
        return StringViewToString(ARKTS_MODULE_COLLECTIONS) + "." + StringViewToString(ARKTS_TYPE_MAP);
    } else {
        return StringViewToString(ARKTS_TYPE_MAP);
    }
}

/**
 * 把任意字符串（如带下划线、短横线或空格的）转换为 驼峰形式
 * @param input
 * @return
 */
std::string ToCamelCase(const std::string& input)
{
    std::string result;
    bool upperNext = false;

    for (size_t i = 0; i < input.size(); ++i) {
        char c = input[i];

        // 判断是否是分隔符（下划线、连字符、空格）
        if (c == '_' || c == '-' || c == ' ') {
            // 仅当下一个字符存在且是字母时，才启用 upperNext
            if (i + 1 < input.size() && std::isalpha(static_cast<unsigned char>(input[i + 1]))) {
                upperNext = true;
                continue; // 跳过当前分隔符
            } else {
                // 否则保持分隔符（例如后面是数字或末尾）
                result += c;
                continue;
            }
        }

        if (result.empty()) {
            // 第一个字母强制小写
            result += static_cast<char>(std::tolower(static_cast<unsigned char>(c)));
        } else if (upperNext) {
            // 分隔符后第一个字母大写
            result += static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
            upperNext = false;
        } else {
            result += c;
        }
    }

    return result;
}

std::string GetConvertName(std::string name)
{
    if (g_options.namePattern == GeneratorOptions::CamelCase) {
        return ToCamelCase(name);
    }
    return name;
}

/**
 * 递归检查 message 是否需要 collections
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
 * 生成包含包名和嵌套层级的完整消息的类名称或接口名称，例如：package.subpackage.Message.SubMessage
 * @param desc
 * @param isInterface 是否返回接口名称
 * @return
 */
std::string GetMessageFullNameWithNamespace(const Descriptor* desc, bool isInterface = true)
{
    if (!desc) {
        return "";
    }
    
    // 构造消息的基本名称
    std::vector<std::string> parts;
    const Descriptor* cur = desc;
    while (cur) {
        parts.push_back(GetArkTSSafeIdentifier(cur->name()));  // 拼接当前消息类型的名称
        cur = cur->containing_type();  // 递归获取嵌套类型
    }
    std::reverse(parts.begin(), parts.end());  // 反转消息类型名称顺序
    
    // 生成消息类型的完整路径
    std::string messageFullName;
    for (size_t i = 0; i < parts.size(); ++i) {
        if (i) {
            messageFullName += ".";
        }
        if (i == parts.size() - 1 && isInterface) {
            messageFullName += StringViewToString(INTERFACE_PREFIX);
        }
        messageFullName += parts[i];
    }

    // 获取文件描述符及其 package 名称
    const FileDescriptor* fd = desc->file();
    std::string package = StringViewToString(fd->package());  // 获取 package 名称
    // 如果文件定义了 package，则直接返回 package.消息类型
    if (!package.empty()) {
        return package + "." + messageFullName;
    }

    // 如果没有 package，则只返回消息类型名称
    return messageFullName;
}

/**
 * 根据字段类型返回对应的 ArkTS 类型名称，例如：int32 → number，int64 → bigint，string → string 等。
 * @param field
 * @return
 */
std::string MapProtoScalarTypeToArkTS(const FieldDescriptor* field)
{
    if (!field) {
        return StringViewToString(ARKTS_TYPE_ESOBJECT);
    }

    switch (field->type()) {
        case FieldDescriptor::TYPE_INT32:
        case FieldDescriptor::TYPE_UINT32:
        case FieldDescriptor::TYPE_SINT32:
        case FieldDescriptor::TYPE_FIXED32:
        case FieldDescriptor::TYPE_SFIXED32:
        case FieldDescriptor::TYPE_FLOAT:
        case FieldDescriptor::TYPE_DOUBLE:
            return StringViewToString(ARKTS_TYPE_NUMBER);
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64:
            return StringViewToString(ARKTS_TYPE_BIGINT);
        case FieldDescriptor::TYPE_BOOL:
            return StringViewToString(ARKTS_TYPE_BOOLEAN);
        case FieldDescriptor::TYPE_STRING:
            return StringViewToString(ARKTS_TYPE_STRING);
        case FieldDescriptor::TYPE_BYTES:
            return GetUint8ArrayType();
        case FieldDescriptor::TYPE_ENUM:
            return StringViewToString(ARKTS_TYPE_NUMBER);
        case FieldDescriptor::TYPE_MESSAGE:
            return GetMessageFullNameWithNamespace(field->message_type());
        default:
            return StringViewToString(ARKTS_TYPE_ESOBJECT);
    }
}

/**
 * 支持普通字段、repeated 数组字段及 map<K,V> 字段类型的转换。
 * @param field
 * @return
 */
std::string MapProtoTypeToArkTS(const FieldDescriptor* field)
{
    if (!field) {
        return StringViewToString(ARKTS_TYPE_ESOBJECT);
    }

    // map<K,V>
    if (field->is_map()) {
        const Descriptor* entry = field->message_type();
        const FieldDescriptor* keyField = entry->map_key();
        const FieldDescriptor* valField = entry->map_value();
        return GetMapType() + "<" + MapProtoTypeToArkTS(keyField) + ", " +
            MapProtoTypeToArkTS(valField) + ">";
    }

    // repeated T
    if (field->is_repeated()) {
        std::string elementType = MapProtoScalarTypeToArkTS(field);
        return GetArrayType() + "<" + elementType + ">";
    }

    // 单一类型
    return MapProtoScalarTypeToArkTS(field);
}

/**
 * 处理 float 和 double 字段显式设置的默认值
 * @param field
 * @return
 */
std::string DefaultValueForFloatAndDouble(const FieldDescriptor* field)
{
    static constexpr int kDoublePrecision = 15; // 浮点数默认输出精度
    
    double v = field->default_value_double();
    if (std::isinf(v)) {
        return v > 0 ? "Infinity" : "-Infinity";
    }
    if (std::isnan(v)) {
        return "NaN";
    }
    std::ostringstream oss;
    oss << std::setprecision(kDoublePrecision) << v;
    return oss.str();
}

/**
 * 处理 string 字段显式设置的默认值
 * @param field
 * @return
 */
std::string DefaultValueForString(const FieldDescriptor* field)
{
    std::string val = StringViewToString(field->default_value_string());
    
    auto replaceAll = [](std::string& str, const std::string& from, const std::string& to) {
        size_t startPos = 0;
        while ((startPos = str.find(from, startPos)) != std::string::npos) {
            str.replace(startPos, from.length(), to);
            startPos += to.length();
        }
    };
    replaceAll(val, "\\", "\\\\");
    replaceAll(val, "\"", "\\\"");
    replaceAll(val, "\n", "\\n");

    return "'" + val + "'";
}

/**
 * 处理 bytes 字段显式设置的默认值
 * @param field
 * @return
 */
std::string DefaultValueForBytes(const FieldDescriptor* field)
{
    std::string val = StringViewToString(field->default_value_string());
    std::ostringstream utf8Stream;

    // 遍历每个字符，转换成 UTF-8 对应的 uint8 值
    for (size_t i = 0; i < val.size(); ++i) {
        if (i > 0) {
            utf8Stream << ", ";
        }
        utf8Stream << static_cast<unsigned int>(static_cast<unsigned char>(val[i]));
    }

    std::string utf8String = utf8Stream.str();
    return "new " + GetUint8ArrayType() + "([" + utf8String + "])";
}

/**
 * 处理显式设置了默认值的字段
 * @param field
 * @return
 */
std::string DealWithHasDefaultValue(const FieldDescriptor* field)
{
    switch (field->type()) {
        case FieldDescriptor::TYPE_FLOAT:
        case FieldDescriptor::TYPE_DOUBLE:
            return DefaultValueForFloatAndDouble(field);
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
        case FieldDescriptor::TYPE_STRING:
            return DefaultValueForString(field);
        case FieldDescriptor::TYPE_BYTES:
            return DefaultValueForBytes(field);
        case FieldDescriptor::TYPE_ENUM:
            return std::to_string(field->default_value_enum()->number());
        default:
            return "undefined";
    }
}

/**
 * 处理未显式设置默认值的字段
 * @param field
 * @return
 */
std::string DealWithNoDefaultValue(const FieldDescriptor* field)
{
    if (field->is_map()) {
        return "new " + GetMapType() + "()";
    }
    if (field->is_repeated()) {
        return "new " + GetArrayType() + "()";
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
            return "new " + GetUint8ArrayType() + "()";
        case FieldDescriptor::TYPE_ENUM: {
            const EnumDescriptor* enm = field->enum_type();
            return std::to_string(enm->value(0)->number());
        }
        case FieldDescriptor::TYPE_MESSAGE:
            return "new " + GetMessageFullNameWithNamespace(field->message_type(), false) + "()";
        default:
            return "undefined";
    }
}

/**
 * 支持 protobuf 各类型字段（含 repeated、map、enum、message 等），根据字段类型与默认值生成对应的 ArkTS 默认值字符串。
 * @param field
 * @return
 */
std::string DefaultValue(const FieldDescriptor* field)
{
    if (!field) {
        return "undefined";
    }

    if (field->has_default_value()) {
        return DealWithHasDefaultValue(field);
    } else {
        return DealWithNoDefaultValue(field);
    }
}

/**
 * 根据字段类型与属性，返回在 ArkTS 中的实际访问名。
 * @param field
 * @return 带或不带下划线的字段名
 */
std::string GetFieldAccessName(const FieldDescriptor* field)
{
    if (!field) {
        return "";
    }

    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string accessName;

    if (field->type() == FieldDescriptor::TYPE_ENUM) {
        accessName = StringViewToString(FIELD_PREFIX) + name;
    } else if (field->containing_oneof() != nullptr &&
               field->containing_oneof()->field_count() != 1) {
        accessName = StringViewToString(FIELD_PREFIX) + name;
    } else if (field->is_optional() && field->has_presence()) {
        accessName = StringViewToString(FIELD_PREFIX) + name;
    } else {
        accessName = name;
    }

    return accessName;
}

/**
 * 生成message对应接口名
 * @param msgName
 * @return
 */
std::string GetInterfaceName(std::string_view msgName)
{
    return StringViewToString(INTERFACE_PREFIX) + GetArkTSSafeIdentifier(msgName);
}

/**
 * 获取 message 的 typeUrl
 * @param msg
 * @return
 */
std::string GetMsgLocalTypeUrl(const Descriptor* msg)
{
    // 获取消息类型的包名和消息类型名称
    const FileDescriptor* file = msg->file();
    std::string package = StringViewToString(file->package());
    std::string messageName = StringViewToString(msg->name());
    
    // 检查是否为嵌套消息
    if (msg->containing_type() != nullptr) {
        // 如果是嵌套消息，则递归获取父消息的类型 URL
        std::string parentTypeUrl = GetMessageFullNameWithNamespace(msg->containing_type());
        return parentTypeUrl + "." + messageName;
    } else {
        // 如果是顶层消息
        if (package != "") {
            return package + "." + messageName;
        } else {
            return messageName;
        }
    }
}

/**
 * 打印单个字段的关键信息，便于调试或生成日志。
 * @param field
 */
void PrintProcessField(const FieldDescriptor* field)
{
    std::string name = StringViewToString(field->name());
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
    Log("[" + fieldTypeStr + " : " + type + " : " + name + " : " + defaultValue + "]");
}

/**
 * 根据给定的字段描述符生成条件字符串，用于检查字段值是否不等于枚举类型的所有可能值。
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
 * // 检查是否需要添加 collections 和 lang 的 imports
 * @param root
 * @param file
 */
void AddCollectionsAndLangImports(PbFileNode* root, const FileDescriptor* file)
{
    bool needCollections = NeedsCollections(file);
    if (needCollections && g_options.sendable) {
        root->AddImport(StringViewToString(ARKTS_MODULE_COLLECTIONS) + ", " +
                        StringViewToString(ARKTS_MODULE_LANG), "@kit.ArkTS");
    } else if (g_options.sendable) {
        root->AddImport(StringViewToString(ARKTS_MODULE_LANG), "@kit.ArkTS");
    }
}

/**
 * 添加 message 类型的 imports
 * @param root
 * @param dep
 * @param depFile
 * @param imported
 */
void AddMessageImports(PbFileNode* root, const FileDescriptor* dep, const std::string& depFile,
                       std::set<std::string>& imported)
{
    std::vector<std::string> msgNames;
    for (int j = 0; j < dep->message_type_count(); ++j) {
        const Descriptor* msg = dep->message_type(j);
        if (msg) {
            msgNames.push_back(StringViewToString(msg->name()));
        }
    }
    if (!msgNames.empty() && imported.count(depFile) == 0) {
        std::string joined;
        for (size_t k = 0; k < msgNames.size(); ++k) {
            if (k) joined += ", ";
            joined += msgNames[k];
        }
        root->AddImport(joined, "./" + depFile);
        imported.insert(depFile);
    }
}

/**
 * 为每个依赖添加 imports
 */
void AddDependencyImports(PbFileNode* root, const FileDescriptor* dep, std::set<std::string>& imported)
{
    std::string depFile = StripProtoSuffix(dep->name());
    std::string alias = GetProtoModuleName(dep);
    std::string package = StringViewToString(dep->package());
    // 如果有 package 名称，取 package 名的首部分作为 alias
    if (!package.empty()) {
        size_t dotPos = package.find('.');
        if (dotPos != std::string::npos) {
            package = package.substr(0, dotPos);
        }
        alias = package;
        // 如果没有导入过这个依赖，添加 import
        if (imported.count(alias) == 0) {
            root->AddImport(alias, "./" + depFile);
            imported.insert(alias);
        }
    } else {
        // 没有 package 名时，根据 message 名称生成 imports
        AddMessageImports(root, dep, depFile, imported);
    }
}

/**
 * 生成外部 imports（包括 collections 与依赖文件 imports）。
 * @param root
 * @param file
 */
void Generator::GenerateImports(PbFileNode* root, const FileDescriptor* file) const
{
    AddCollectionsAndLangImports(root, file);
    
    std::set<std::string> imported;
    for (int i = 0; i < file->dependency_count(); ++i) {
        const FileDescriptor* dep = file->dependency(i);
        if (dep) {
            AddDependencyImports(root, dep, imported);
        }
    }
    
    root->AddImport("addFileDescriptor, encode, decode", "@hadss/turbo-trans-protobuf");
    root->AddText("");
}

/**
 * 根据 proto 文件的 package 信息，生成对应的命名空间节点树（namespace tree）。
 * @param root
 * @param file
 * @return
 */
std::vector<PbNsNode*> Generator::GeneratePackageNamespace(PbFileNode* root, const FileDescriptor* file) const
{
    std::vector<PbNsNode*> created;
    if (!root || !file) {
        return created;
    }

    const std::string packageName = StringViewToString(file->package());
    if (packageName.empty()) {
        return created;
    }

    PbNsNode* currentParent = nullptr; // 当前父节点
    std::stringstream ss(packageName);
    std::string nsPart;

    while (std::getline(ss, nsPart, '.')) {
        if (!currentParent) {
            // 第一层 namespace 挂在 root（PbFileNode）下
            currentParent = root->AddNamespace(nsPart);
        } else {
            // 后续层挂在上一层 namespace 下
            currentParent = currentParent->AddNamespace(nsPart);
        }

        if (!currentParent) {
            break; // 安全检查
        }
        created.push_back(currentParent);
    }

    return created;
}

/**
 * 根据 protobuf 的枚举描述（EnumDescriptor），输出对应的 ArkTS 枚举声明
 * @param parent
 * @param enm
 */
void Generator::GenerateEnumDefinition(PbBaseNodeTree* parent, const EnumDescriptor* enm) const
{
    PbEnumNode* enumNode = AddEnumSafe(parent, StringViewToString(enm->name()));
    if (!enumNode) {
        throw ProtoToArkTSException(ERROR_TREE_NODE_ADD, g_errorMap.at(ERROR_SENDABLE_NESTED));
    }
    for (int i = 0; i < enm->value_count(); ++i) {
        const EnumValueDescriptor* val = enm->value(i);
        enumNode->AddValue(StringViewToString(val->name()), val->number());
    }
}

/**
 * 遍历当前文件中的所有枚举类型，为每个枚举调用 GenerateEnumDefinition，输出对应的 ArkTS 枚举声明。
 * @param parent
 * @param file
 */
void Generator::GenerateFileLevelEnums(PbBaseNodeTree* parent, const FileDescriptor* file) const
{
    for (int i = 0; i < file->enum_type_count(); ++i) {
        GenerateEnumDefinition(parent, file->enum_type(i));
    }
    if (file->enum_type_count() != 0) {
        parent->AddText("");
    }
}

/**
 * 生成嵌套类型（包括 message 与 enum，使用 namespace 包裹）
 * @param parent
 * @param msg
 */
void Generator::GenerateNestedTypes(PbBaseNodeTree* parent, const Descriptor* msg) const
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
        if (g_options.sendable == true) {
            throw ProtoToArkTSException(ERROR_SENDABLE_NESTED, g_errorMap.at(ERROR_SENDABLE_NESTED));
        }
        hasNested = true;
    }

    if (!hasNested) {
        return;
    }

    // 打开父级 namespace（以 Parent 名称为 namespace）
    PbNsNode* messageNamespaceNode = AddNamespaceSafe(parent, GetArkTSSafeIdentifier(msg->name()));

    // === 先生成嵌套 Enum ===
    for (int i = 0; i < msg->enum_type_count(); ++i) {
        const EnumDescriptor* enumDesc = msg->enum_type(i);
        GenerateEnumDefinition(messageNamespaceNode, enumDesc);
    }

    // === 再生成嵌套 Message ===
    for (int i = 0; i < msg->nested_type_count(); ++i) {
        const Descriptor* nested = msg->nested_type(i);
        if (nested->options().map_entry()) {
            continue; // 跳过 map_entry
        }
        GenerateMessage(messageNamespaceNode, nested);
    }
}

/**
 * 构造函数生成
 * @param classNode
 * @param msg
 * @param requiredFields
 */
void Generator::GenerateConstructorForMessage(PbClassNode* classNode, const Descriptor* msg,
                                              const std::vector<const FieldDescriptor*>& requiredFields) const
{
    const std::string typeName = StringViewToString(msg->name());
    std::string ifaceTypeName = GetInterfaceName(msg->name());
    std::string param = "properties";
    
    PbFunNode* constructorFunc = classNode->AddMethod("constructor", "void", "");
    constructorFunc->AddParam(param, ifaceTypeName, true);
    
    std::ostringstream constructorBody;
    constructorBody << "if (" + param + " !== undefined) {\n";
    // 检查必填字段
    if (!requiredFields.empty()) {
        constructorBody << "  " + StringViewToString(msg->name()) + ".checkRequiredFields(" + param + ");\n";
    }
    
    // 遍历所有字段
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        const std::string fieldName = GetConvertName(StringViewToString(field->name()));
        constructorBody << "  this." + fieldName + " = " + param + "." + fieldName + ";\n";
    }

    constructorBody << "}\n";
    // 完成构造函数部分
    constructorFunc->SetBody(constructorBody.str());
}

/**
 * 处理 required 类型 enum
 * @param classNode
 * @param field
 * @param defaultNum
 * @param param
 * @param enumValuesCondition
 */
void DealWithRequiredEnumField(PbClassNode* classNode, const FieldDescriptor* field, std::string defaultNum,
                               std::string param, std::string enumValuesCondition)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string prefixedName = StringViewToString(FIELD_PREFIX) + name;
    
    classNode->AddProperty(prefixedName, StringViewToString(ENUM_TYPE), "private", false, defaultNum);

    PbFunNode* getFunc = classNode->AddMethod(name, StringViewToString(ENUM_TYPE), "get");
    std::ostringstream getBody;
    getBody << "return this." << prefixedName << ";";
    getFunc->SetBody(getBody.str());

    PbFunNode* setFunc = classNode->AddMethod(name, "void", "set");
    setFunc->AddParam(param, StringViewToString(ENUM_TYPE), false);
    std::ostringstream setBody;
    setBody << "if (" + enumValuesCondition + ") {\n"
            << "  throw new Error('invalid enum code');\n"
            << "}\n"
            << "this." + prefixedName + " = " + param + ";";
    setFunc->SetBody(setBody.str());
}

/**
 * 处理 optional 类型 enum
 * @param classNode
 * @param field
 * @param defaultNum
 * @param param
 * @param enumValuesCondition
 */
void DealWithOptionalEnumField(PbClassNode* classNode, const FieldDescriptor* field, std::string defaultNum,
                               std::string param, std::string enumValuesCondition)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string prefixedName = StringViewToString(FIELD_PREFIX) + name;

    classNode->AddProperty(prefixedName, StringViewToString(ENUM_TYPE), "private", true, "");

    PbFunNode* getFunc = classNode->AddMethod(name, StringViewToString(ENUM_TYPE) + " | undefined", "get");
    std::ostringstream getBody;
    getBody << "return this." << prefixedName << " === undefined ? " + defaultNum + " : this." << prefixedName << ";";
    getFunc->SetBody(getBody.str());

    PbFunNode* setFunc = classNode->AddMethod(name, "void", "set");
    setFunc->AddParam(param, StringViewToString(ENUM_TYPE) + " | undefined", false);
    std::ostringstream setBody;
    setBody << "if (" + param + " !== undefined && (" + enumValuesCondition + ")) {\n"
            << "  throw new Error('invalid enum code');\n"
            << "}\n"
            << "this." + prefixedName + " = " + param + ";";
    setFunc->SetBody(setBody.str());

    if (field->has_presence()) {
        PbFunNode* hasFunc = classNode->AddMethod(ToCamelCase("has_" + name),
                                                  StringViewToString(ARKTS_TYPE_BOOLEAN), "public");
        std::ostringstream hasBody;
        hasBody << "return this." << prefixedName << " !== undefined;";
        hasFunc->SetBody(hasBody.str());
    }
}

/**
 * 处理 repeated 类型 enum
 * @param classNode
 * @param field
 */
void DealWithRepeatedEnumField(PbClassNode* classNode, const FieldDescriptor* field)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string prefixedName = StringViewToString(FIELD_PREFIX) + name;

    std::string enumArrayType = GetArrayType() + "<" + StringViewToString(ENUM_TYPE) + ">";
    classNode->AddProperty(prefixedName, enumArrayType, "private", false, DefaultValue(field));

    PbFunNode* getFunc = classNode->AddMethod(name, enumArrayType, "get");
    std::ostringstream getBody;
    getBody << "return this." << prefixedName << ";";
    getFunc->SetBody(getBody.str());
    
    PbFunNode* setFunc = classNode->AddMethod(name, "void", "set");
    std::string outerParam = "values";
    std::string param = "code";
    std::string enumValuesCondition = GetEnumValuesCondition(field, param);
    setFunc->AddParam(outerParam, enumArrayType, false);
    std::ostringstream setBody;
    setBody << "if (" + outerParam + " !== undefined) {\n"
            << "  for (let " + param + " of " + outerParam + ") {\n"
            << "    if (" + enumValuesCondition + ") {\n"
            << "      throw new Error('invalid enum code');\n"
            << "    }\n"
            << "  }\n"
            << "  this." + prefixedName + " = " + outerParam + ";\n"
            << "}\n";
    setFunc->SetBody(setBody.str());
}

/**
 * 根据枚举字段的 required、optional、repeated 属性，生成对应的成员变量、getter/setter 方法及枚举值合法性检查逻辑。
 * @param classNode
 * @param field
 */
void Generator::GenerateEnumField(PbClassNode* classNode, const FieldDescriptor* field) const
{
    const EnumDescriptor* enm = field->enum_type();

    std::string defaultNum = DefaultValue(field);
    std::string param = "code";
    // 枚举值合法性检查条件，例如：code !== 0 && code !== 1 && code !== 2
    std::string enumValuesCondition = GetEnumValuesCondition(field, param);
    
    // ======== REQUIRED ========
    if (field->is_required()) {
        DealWithRequiredEnumField(classNode, field, defaultNum, param,
                                  enumValuesCondition);
    } else if (field->is_optional()) {  // ======== OPTIONAL ========
        DealWithOptionalEnumField(classNode, field, defaultNum, param,
                                  enumValuesCondition);
    } else if (field->is_repeated()) {  // ======== REPEATED ========
        DealWithRepeatedEnumField(classNode, field);
    }
}

/**
 * 生成 map 类型字段的 ArkTS 成员定义代码。
 * @param classNode
 * @param field
 */
void Generator::GenerateMapField(PbClassNode* classNode, const FieldDescriptor* field) const
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string type = MapProtoTypeToArkTS(field);
    std::string mapType = GetMapType();
    
    const Descriptor* entry = field->message_type();
    const FieldDescriptor* keyField = entry->map_key();
    const FieldDescriptor* valField = entry->map_value();
    
    if (valField->type() == FieldDescriptor::TYPE_ENUM) {
        std::string _name = StringViewToString(FIELD_PREFIX) + name;
        std::string keyType  = MapProtoTypeToArkTS(keyField);
        classNode->AddProperty(_name, type, "private", false, DefaultValue(field));
        std::string getReturnType = "" + mapType + "<" + keyType + ", " + StringViewToString(ENUM_TYPE) + ">";
        PbFunNode* getFunc = classNode->AddMethod(name, getReturnType, "get");
        std::ostringstream getBody;
        getBody << "return this." << _name << ";";
        getFunc->SetBody(getBody.str());
        
        PbFunNode* setFunc = classNode->AddMethod(name, "void", "set");
        std::string outerParam = "enumMap";
        std::string param = "code";
        setFunc->AddParam(outerParam, getReturnType, false);
        std::ostringstream setBody;
        setBody << "if (" + outerParam + " !== undefined) {\n"
                << "  " + outerParam + ".forEach((" + param + ": " + StringViewToString(ENUM_TYPE) + ", key: " +
                    keyType + ") => {\n"
                << "    if (" + GetEnumValuesCondition(valField, "code") + ") {\n"
                << "      throw new Error('invalid enum code');\n"
                << "    }\n"
                << "  });\n"
                << "  this." + _name + " = " + outerParam + ";\n"
                << "}\n";
        setFunc->SetBody(setBody.str());
    } else {
        classNode->AddProperty(name, type, "", false, DefaultValue(field));
    }
}

/**
 * 生成 repeated 类型字段的 ArkTS 成员定义代码。
 * @param classNode
 * @param field
 */
void Generator::GenerateRepeatedField(PbClassNode* classNode, const FieldDescriptor* field) const
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string type = MapProtoTypeToArkTS(field);
    classNode->AddProperty(name, type, "", false, DefaultValue(field));
}

/**
 * 生成 optional 类型字段的 ArkTS 成员定义代码。
 * @param classNode
 * @param field
 */
void Generator::GenerateOptionalField(PbClassNode* classNode, const FieldDescriptor* field) const
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string type = MapProtoTypeToArkTS(field);
    if (field->has_presence()) {
        std::string _name = StringViewToString(FIELD_PREFIX) + name;
        
        classNode->AddProperty(_name, type, "private", true, "");
        
        PbFunNode* getFunc = classNode->AddMethod(name, type + " | undefined", "get");
        std::ostringstream getBody;
        getBody << "return this." << _name << " === undefined ? " << DefaultValue(field) << " : this." <<
            _name << ";";
        getFunc->SetBody(getBody.str());
        
        PbFunNode* setFunc = classNode->AddMethod(name, "void", "set");
        std::string param = "value";
        setFunc->AddParam(param, type + " | undefined", false);
        std::ostringstream setBody;
        setBody << "this." + _name + " = " + param + ";";
        setFunc->SetBody(setBody.str());
        
        PbFunNode* hasFunc = classNode->AddMethod(ToCamelCase("has_" + name),
                                                  StringViewToString(ARKTS_TYPE_BOOLEAN), "public");
        std::ostringstream hasBody;
        hasBody << "return this." << _name << " !== undefined;";
        hasFunc->SetBody(hasBody.str());
    } else {
        classNode->AddProperty(name, type, "", true, DefaultValue(field));
    }
}

/**
 * 根据字段类型（map、enum、repeated、required、optional）分别调用对应生成逻辑，输出成员变量及其默认值、访问器等定义。
 * @param classNode
 * @param field
 */
void Generator::GenerateFieldDeclaration(PbClassNode* classNode, const FieldDescriptor* field) const
{
    if (!field) {
        return;
    }
    
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string type = MapProtoTypeToArkTS(field);

    // Field labels (required/optional/repeated) are not allowed on map fields
    if (field->is_map()) {
        GenerateMapField(classNode, field);
        return ;
    }
    // enum is special
    if (field->enum_type()) {
        GenerateEnumField(classNode, field);
        return ;
    }
    // repeated
    if (field->is_repeated()) {
        GenerateRepeatedField(classNode, field);
    } else if (field->is_required()) {  // required
        classNode->AddProperty(name, type, "", false, DefaultValue(field));
    } else if (field->is_optional()) {  // singular and optional
        GenerateOptionalField(classNode, field);
    } else {    // unknown field
        Log("error field");
    }
}

/**
 * 生成 ArkTS 端的必填字段检查方法。该方法会在运行时验证指定对象中所有 required 字段是否已定义。
 * @param classNode
 * @param msg
 * @param requiredFields
 */
void Generator::GenerateCheckRequiredFields(PbClassNode* classNode, const Descriptor* msg,
                                            const std::vector<const FieldDescriptor*>& requiredFields) const
{
    if (requiredFields.empty()) {
        return;
    }
    
    std::string param = "obj";
    PbFunNode* checkRequiredFieldsFunc = classNode->AddMethod("checkRequiredFields", "void", "private static");
    checkRequiredFieldsFunc->AddParam(param, StringViewToString(ARKTS_TYPE_ESOBJECT), false);
    
    std::ostringstream checkRequiredFieldsBody;
    for (const auto* field : requiredFields) {
        std::string name = GetConvertName(StringViewToString(field->name()));
        std::string accessName = GetFieldAccessName(field);
        
        checkRequiredFieldsBody << "if (" + param + "['" + accessName + "'] === undefined) {\n"
                                << "  throw new Error(\"Required field '" + name + "' is missing\");\n"
                                << "}\n";
    }
    
    checkRequiredFieldsFunc->SetBody(checkRequiredFieldsBody.str());
}

/**
 * 生成 ArkTS 端的 encode 静态方法。该方法用于将指定的 message 实例编码为 ArrayBuffer。
 * @param classNode
 * @param msg
 */
void Generator::GenerateEncodeMethod(PbClassNode* classNode, const Descriptor* msg) const
{
    const std::string typeName = GetArkTSSafeIdentifier(msg->name());
    std::string ifaceTypeName = GetInterfaceName(msg->name());
    std::string param = "message";
    
    PbFunNode* encodeFunc = classNode->AddMethod("encode", StringViewToString(ARKTS_TYPE_ARRAYBUFFER),
                                                 "public static");
    encodeFunc->AddParam(param, ifaceTypeName, false);
    
    std::ostringstream encodeBody;
    encodeBody << "return encode(" + param + ", \"" + GetMsgLocalTypeUrl(msg) + "\");\n";

    encodeFunc->SetBody(encodeBody.str());
}

/**
 * 该方法用于根据可选的属性对象创建并返回当前 message 类型的实例。
 * @param classNode
 * @param msg
 */
void Generator::GenerateCreateMethod(PbClassNode* classNode, const Descriptor* msg) const
{
    const std::string typeName = GetArkTSSafeIdentifier(msg->name());
    std::string ifaceTypeName = GetInterfaceName(msg->name());
    std::string param = "properties";
    
    PbFunNode* createFunc = classNode->AddMethod("create", typeName, "public static");
    createFunc->AddParam(param, ifaceTypeName, true);

    std::ostringstream createBody;
    createBody << "return new " + typeName + "(" + param + ");\n";

    createFunc->SetBody(createBody.str());
}

/**
 * verify map type field
 * @param verifyBody
 * @param field
 * @param plainObject
 */
void VerifyWithMapType(std::string messageType, std::ostringstream &verifyBody, const FieldDescriptor* field,
                       std::string plainObject)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    const Descriptor* entry = field->message_type();
    const FieldDescriptor* keyField = entry->map_key();
    const FieldDescriptor* valField = entry->map_value();
    std::string param = plainObject + "['" + name + "']";
    verifyBody << "if (" + param + " !== undefined) {\n" << "  if (!(" + param + " instanceof " + GetMapType() +
        ")) return '" + fieldFullName + ": " + GetMapType() + " expected';\n"
        << "  try {\n"
        << "    " + param + ".forEach((value: " + StringViewToString(ARKTS_TYPE_ESOBJECT) + ", key: " +
            StringViewToString(ARKTS_TYPE_ESOBJECT) + ") => {\n";
    // 键检查
    std::string keyType = MapProtoScalarTypeToArkTS(keyField);
    verifyBody << "      if (typeof key !== '" + keyType + "') throw new Error('" + fieldFullName +
        ": map key " + keyType + " expected');\n";
    // 值检查
    if (valField->type() == FieldDescriptor::TYPE_MESSAGE) {
        std::string nestedValType = GetMessageFullNameWithNamespace(valField->message_type(), false);
        verifyBody << "      if (typeof value !== 'object') throw new Error('" + fieldFullName +
            ": map value object expected');\n";
        verifyBody << "      const err = " + nestedValType + ".verify(value);\n";
        verifyBody << "      if (err) throw new Error('" + messageType + "' + '.' + " + "err);\n";
    } else if (valField->type() == FieldDescriptor::TYPE_ENUM) {
        verifyBody << "      if (" + GetEnumValuesCondition(valField, "value") + ") throw new Error('" +
            fieldFullName + ": map value valid enum code expected');\n";
    } else if (valField->type() == FieldDescriptor::TYPE_BYTES) {
        verifyBody << "      if (!(value instanceof " + GetUint8ArrayType() + ")) throw new Error('" + fieldFullName +
            ": map value " + GetUint8ArrayType() + " expected');\n";
    } else {
        std::string valType = MapProtoTypeToArkTS(valField);
        verifyBody << "      if (typeof value !== '" + valType + "') throw new Error('" + fieldFullName +
            ": map value " + valType + " expected');\n";
    }
    verifyBody << "    });\n";
    verifyBody << "  } catch (error) { return error.message; }\n";
    verifyBody << "}\n";
}

/**
 * verify repeated type field
 * @param verifyBody
 * @param field
 * @param plainObject
 */
void VerifyWithRepeatedType(std::string messageType, std::ostringstream &verifyBody, const FieldDescriptor* field,
                            std::string plainObject)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    std::string param = plainObject + "['" + name + "']";
    
    verifyBody << "if (" + param + " !== undefined) {\n";
    verifyBody << "  if (!(" + param + " instanceof " + GetArrayType() + ")) return '" + fieldFullName +
        ": " + GetArrayType() + " expected';\n";
    std::string arrayName = param;
    std::string elementName = arrayName + "[i]";
    if (field->type() == FieldDescriptor::TYPE_MESSAGE) {
        std::string nestedType = GetMessageFullNameWithNamespace(field->message_type(), false);
        verifyBody << "  for (let i = 0; i < " + arrayName + ".length; i++) {\n";
        verifyBody << "    if (typeof " + elementName + " !== 'object') return '" + fieldFullName +
            ": array element object expected';\n";
        verifyBody << "    const err = " + nestedType + ".verify(" + elementName + ");\n";
        verifyBody << "    if (err) return '" + messageType + "' + '.' + " + "err;\n";
        verifyBody << "  }\n";
    } else if (field->type() == FieldDescriptor::TYPE_ENUM) {
        verifyBody << "  for (let i = 0; i < " + arrayName + ".length; i++) {\n";
        verifyBody << "    if (" + GetEnumValuesCondition(field, elementName) + ") return '" +
            fieldFullName + ": array element valid enum code expected';\n";
        verifyBody << "  }\n";
    } else if (field->type() == FieldDescriptor::TYPE_BYTES) {
        verifyBody << "  for (let i = 0; i < " + arrayName + ".length; i++) {\n";
        verifyBody << "    if (!(" + elementName + " instanceof " + GetUint8ArrayType() +
            ")) return '" + fieldFullName + ": array element " + GetUint8ArrayType() + " expected';\n";
        verifyBody << "  }\n";
    } else {
        verifyBody << "  for (let i = 0; i < " + arrayName + ".length; i++) {\n";
        verifyBody << "    if (typeof " + elementName + " !== '" +
            MapProtoScalarTypeToArkTS(field) + "') return '" + fieldFullName + ": array element " +
            MapProtoScalarTypeToArkTS(field) + " expected';\n";
        verifyBody << "  }\n";
    }
    verifyBody << "}\n";
}

/**
 * verify required type field
 * @param verifyBody
 * @param field
 * @param plainObject
 */
void VerifyWithRequiredType(std::string messageType, std::ostringstream &verifyBody, const FieldDescriptor* field,
                            std::string plainObject)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    std::string basicType = MapProtoTypeToArkTS(field);
    std::string param = plainObject + "['" + name + "']";
    
    verifyBody << "if (" + param + " === undefined) {\n";
    verifyBody << "  return '" + fieldFullName + ": missing required field';\n";
    verifyBody << "} else {\n";

    switch (field->type()) {
        case FieldDescriptor::TYPE_MESSAGE: {
            std::string nestedType = GetMessageFullNameWithNamespace(field->message_type(), false);
            verifyBody << "  if (typeof " + param + " !== 'object') return '" + fieldFullName + ": object expected';\n";
            verifyBody << "  const err_" + name + " = " + nestedType + ".verify(" + param + ");\n";
            verifyBody << "  if (err_" + name + ") return '" + messageType + "' + '.' + " + "err_" + name + ";\n";
            break;
        }
        case FieldDescriptor::TYPE_ENUM: {
            verifyBody << "  if (" + GetEnumValuesCondition(field, param) + ") return '" + fieldFullName
                + ": valid enum code expected';\n";
            break;
        }
        case FieldDescriptor::TYPE_BYTES:
            verifyBody << "  if (!(" + param + " instanceof " + GetUint8ArrayType() + "))\n";
            verifyBody << "    return '" + fieldFullName + ": " + GetUint8ArrayType() + " expected';\n";
            break;
        default:
            verifyBody << "  if (typeof " + param + " !== '" + basicType + "')\n";
            verifyBody << "    return '" + fieldFullName + ": " + basicType + " expected';\n";
            break;
    }
    verifyBody << "}\n";
}

/**
 * verify singular and optional type field
 * @param verifyBody
 * @param field
 * @param param
 */
void VerifyWithSingularAndOptionalType(std::string messageType, std::ostringstream &verifyBody,
                                       const FieldDescriptor* field, std::string plainObject)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    std::string basicType = MapProtoTypeToArkTS(field);
    std::string param = plainObject + "['" + name + "']";
    
    verifyBody << "if (" + param + " !== undefined) {\n";
    switch (field->type()) {
        case FieldDescriptor::TYPE_MESSAGE: {
            std::string nestedType = GetMessageFullNameWithNamespace(field->message_type(), false);
            verifyBody << "  if (typeof " + param + " !== 'object') return '" + fieldFullName + ": object expected';\n";
            verifyBody << "  const err_" + name + " = " + nestedType + ".verify(" + param + ");\n";
            verifyBody << "  if (err_" + name + ") return '" + messageType + "' + '.' + " + "err_" + name + ";\n";
            break;
        }
        case FieldDescriptor::TYPE_ENUM: {
            verifyBody << "  if (" + GetEnumValuesCondition(field, param) + ") return '" + fieldFullName
                + ": valid enum code expected';\n";
            break;
        }
        case FieldDescriptor::TYPE_BYTES:
            verifyBody << "  if (!(" + param + " instanceof " + GetUint8ArrayType() +
                ")) return '" + fieldFullName + ": " + GetUint8ArrayType() + " expected';\n";
            break;
        default:
            verifyBody << "  if (typeof " + param + " !== '" + basicType + "') return '" + fieldFullName +
                ": " + basicType + " expected';\n";
            break;
    }
    verifyBody << "}\n";
}

/**
 * 生成 ArkTS 端的 verify 静态方法。该方法用于验证传入的 plain object 是否符合当前 message 的类型约束，
 * 包括类型检查、必填字段检查、map/repeated/enum/message 等特殊字段的递归校验。
 * @param classNode
 * @param msg
 */
void Generator::GenerateVerifyMethod(PbClassNode* classNode, const Descriptor* msg) const
{
    const std::string messageType = GetArkTSSafeIdentifier(msg->name());
    std::string plainObject = "plainObject";
    std::string paramType = StringViewToString(ARKTS_TYPE_RECORD) + "<" + StringViewToString(ARKTS_TYPE_STRING) +
        ", " + StringViewToString(ARKTS_TYPE_ESOBJECT) + ">";
    PbFunNode* verifyFunc = classNode->AddMethod("verify", "" + StringViewToString(ARKTS_TYPE_STRING) + " | null",
                                                 "public static");
    verifyFunc->AddParam(plainObject, paramType, false);
    
    std::ostringstream verifyBody;
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        if (!field) {
            continue;
        }

        std::string name = GetConvertName(StringViewToString(field->name()));
        std::string accessName = GetFieldAccessName(field);
        std::string basicType = MapProtoTypeToArkTS(field);
        
        // ========== map ==========
        if (field->is_map()) {
            VerifyWithMapType(messageType, verifyBody, field, plainObject);
            continue;
        }
        // ========== repeated ==========
        if (field->is_repeated()) {
            VerifyWithRepeatedType(messageType, verifyBody, field, plainObject);
            continue;
        }
        // ========== required ==========
        if (field->is_required()) {
            VerifyWithRequiredType(messageType, verifyBody, field, plainObject);
            continue;
        }
        // ========== optional / singular ==========
        VerifyWithSingularAndOptionalType(messageType, verifyBody, field, plainObject);
    }
    verifyBody << "return null;";
    verifyFunc->SetBody(verifyBody.str());
}

/**
 * decode 方法生成
 * @param classNode
 * @param msg
 * @param requiredFields
 */
void Generator::GenerateDecodeMethod(PbClassNode* classNode, const Descriptor* msg,
                                     const std::vector<const FieldDescriptor*>& requiredFields) const
{
    const std::string typeName = GetArkTSSafeIdentifier(msg->name());
    const std::string interfaceType = GetInterfaceName(msg->name());
    std::string param = "buffer";
    
    PbFunNode* decodeFunc = classNode->AddMethod("decode", interfaceType, "public static");
    decodeFunc->AddParam(param, StringViewToString(ARKTS_TYPE_ARRAYBUFFER), false);
    
    std::ostringstream decodeBody;
    decodeBody << "const plainObject: " + StringViewToString(ARKTS_TYPE_ESOBJECT) + " = decode(" + param + ", \"" +
        GetMsgLocalTypeUrl(msg) + "\");\n";

    // optional default value patch
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        if (field->is_optional() && field->has_default_value()) {
            decodeBody << "if (plainObject['" + StringViewToString(field->name()) + "'] === undefined) {\n"
                << "  plainObject['" + StringViewToString(field->name()) + "'] = " + DefaultValue(field) + ";\n"
                << "}\n";
        }
    }

    if (!requiredFields.empty()) {
        decodeBody << "" + GetArkTSSafeIdentifier(msg->name()) + ".checkRequiredFields(plainObject);\n";
    }
    decodeBody << "return plainObject as " + interfaceType + ";\n";
    
    decodeFunc->SetBody(decodeBody.str());
}

/**
 * from object for map field
 * @param fromObjectBody
 * @param field
 * @param object
 * @param res
 */
void FromObjectWithMapType(std::string messageType, std::ostringstream &fromObjectBody, const FieldDescriptor* field,
                           std::string object, std::string res)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    const Descriptor* entry = field->message_type();
    const FieldDescriptor* keyField = entry->map_key();
    const FieldDescriptor* valField = entry->map_value();

    fromObjectBody << "  if (!(" + object + "['" + name + "'] instanceof " + GetMapType() + ")) throw new Error('" +
        fieldFullName + ": " + GetMapType() + " expected');\n";
    fromObjectBody << "  " + object + "['" + name + "'].forEach((value: " + StringViewToString(ARKTS_TYPE_ESOBJECT) +
        ", key: " + StringViewToString(ARKTS_TYPE_ESOBJECT) + ") => {\n";
    std::string setValue = "value";
    // 键检查
    std::string keyType = MapProtoScalarTypeToArkTS(keyField);
    fromObjectBody << "    if (typeof key !== '" + keyType + "') throw new Error('" + fieldFullName + ": map key " +
        keyType + " expected');\n";
    // 值检查
    if (valField->type() == FieldDescriptor::TYPE_MESSAGE) {
        std::string nestedValType = GetMessageFullNameWithNamespace(valField->message_type(), false);
        fromObjectBody << "    if (typeof value !== 'object') throw new Error('" + fieldFullName +
            ": map value object expected');\n";
        setValue = nestedValType + ".fromObject(value)";
    } else if (valField->type() == FieldDescriptor::TYPE_ENUM) {
        fromObjectBody << "    if (" + GetEnumValuesCondition(valField, "value") + ") throw new Error('"+
            fieldFullName + ": map value valid enum code expected');\n";
    } else if (valField->type() == FieldDescriptor::TYPE_BYTES) {
        fromObjectBody << "    if (!(value instanceof " + GetUint8ArrayType() + ")) throw new Error('" + fieldFullName +
            ": map value " + GetUint8ArrayType() + " expected');\n";
    } else {
        std::string valType = MapProtoTypeToArkTS(valField);
        fromObjectBody << "    if (typeof value !== '" + valType + "') throw new Error('" + fieldFullName +
            ": map value " + valType + " expected');\n";
    }
    fromObjectBody << "    " + res + "." + name + ".set(key, " + setValue + ");\n";
    fromObjectBody << "  });\n";
}

/**
 * from object for repeated field
 * @param fromObjectBody
 * @param field
 * @param object
 * @param res
 */
void FromObjectWithRepeatedType(std::string messageType, std::ostringstream &fromObjectBody,
                                const FieldDescriptor* field, std::string object, std::string res)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;

    fromObjectBody << "  if (!(" + object + "['" + name + "'] instanceof " + GetArrayType() + ")) throw new Error('" +
        fieldFullName + ": " + GetArrayType() + " expected');\n";
    std::string arrayName = object + "['" + name + "']";
    std::string elementName = arrayName + "[i]";
    fromObjectBody << "  for (let i = 0; i < " + arrayName + ".length; i++) {\n";
    std::string setValue = elementName;
    
    if (field->type() == FieldDescriptor::TYPE_MESSAGE) {
        std::string nestedValType = GetMessageFullNameWithNamespace(field->message_type(), false);
        fromObjectBody << "    if (typeof " + elementName + " !== 'object') throw new Error('" + fieldFullName +
            ": array element object expected');\n";
        setValue = nestedValType + ".fromObject(" + elementName + ")";
    } else if (field->type() == FieldDescriptor::TYPE_ENUM) {
        fromObjectBody << "    if (" + GetEnumValuesCondition(field, elementName) +
            ") throw new Error('" + fieldFullName + ": array element valid enum code expected');\n";
    } else if (field->type() == FieldDescriptor::TYPE_BYTES) {
        fromObjectBody << "    if (!(" + elementName + " instanceof " + GetUint8ArrayType() +
            ")) throw new Error('" + fieldFullName + ": array element " + GetUint8ArrayType() + " expected');\n";
    } else {
        std::string valType = MapProtoScalarTypeToArkTS(field);
        fromObjectBody << "    if (typeof " + elementName + " !== '" + valType + "') throw new Error('" +
            fieldFullName + ": array element " + valType + " expected');\n";
    }
    fromObjectBody << "    " + res + "." + name + ".push(" + setValue + ");\n";
    fromObjectBody << "  }\n";
}

/**
 * from object for singular/optional/required field
 * @param fromObjectBody
 * @param field
 * @param object
 * @param res
 */
void FromObjectWithBasicType(std::string messageType, std::ostringstream &fromObjectBody, const FieldDescriptor* field,
                             std::string object, std::string res)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    std::string param = object + "['" + name + "']";
    if (field->type() == FieldDescriptor::TYPE_MESSAGE) {
        std::string nestedValType = GetMessageFullNameWithNamespace(field->message_type(), false);
        fromObjectBody << "  if (typeof " + param + " !== 'object') throw new Error('" + fieldFullName +
            ": object expected');\n";
        fromObjectBody << "    " + res + "." + name + " = " + nestedValType  + "." + "fromObject(" + param + ")";
        return ;
    } else if (field->type() == FieldDescriptor::TYPE_ENUM) {
        fromObjectBody << "  if (" + GetEnumValuesCondition(field, param) + ") throw new Error('" +
            fieldFullName + ": valid enum code expected');\n";
    } else if (field->type() == FieldDescriptor::TYPE_BYTES) {
        fromObjectBody << "  if (!(" + param + " instanceof " + GetUint8ArrayType() + ")) throw new Error('" +
            fieldFullName + ": " + GetUint8ArrayType() + " expected');\n";
    } else {
        std::string valType = MapProtoScalarTypeToArkTS(field);
        fromObjectBody << "  if (typeof " + param + " !== '" + valType + "') throw new Error('" + fieldFullName + ": " +
            valType + " expected');\n";
    }
    fromObjectBody << "    " + res + "." + name + " = " + param + ";\n";
}

/**
 * 从 Record<string, ESObject> 类型转换为指定 messageType
 * @param classNode
 * @param msg
 */
void Generator::GenerateFromObjectMethod(PbClassNode* classNode, const Descriptor* msg) const
{
    const std::string messageType = GetArkTSSafeIdentifier(msg->name());
    std::string inputType = StringViewToString(ARKTS_TYPE_RECORD) + "<" + StringViewToString(ARKTS_TYPE_STRING) +
        ", " + StringViewToString(ARKTS_TYPE_ESOBJECT) + ">";
    std::string object = "object";
    PbFunNode* fromObjectFunc = classNode->AddMethod("fromObject", messageType, "public static");
    fromObjectFunc->AddParam(object, inputType, false);
    
    std::ostringstream fromObjectBody;
    std::string res = "res";
    fromObjectBody << "let " + res + ": " + messageType + " = new " + messageType + "();\n";
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        std::string fieldName = GetConvertName(StringViewToString(field->name()));
        fromObjectBody << "if (" + object + "['" + fieldName + "'] !== undefined) {\n";
        // ========== map ==========
        if (field->is_map()) {
            FromObjectWithMapType(messageType, fromObjectBody, field, object, res);
            fromObjectBody << "}\n";
            continue;
        }
        // ========== repeated ==========
        if (field->is_repeated()) {
            FromObjectWithRepeatedType(messageType, fromObjectBody, field, object, res);
            fromObjectBody << "}\n";
            continue;
        }
        // ========== optional / singular / required ==========
        FromObjectWithBasicType(messageType, fromObjectBody, field, object, res);
        fromObjectBody << "}\n";
    }
    fromObjectBody << "return " + res + ";\n";
    
    fromObjectFunc->SetBody(fromObjectBody.str());
}

/**
 * 将指定 messageType 转换为 Record<string, ESObject> 类型
 * @param classNode
 * @param msg
 */
void Generator::GenerateToObjectMethod(PbClassNode* classNode, const Descriptor* msg) const
{
    const std::string messageType = GetArkTSSafeIdentifier(msg->name());
    std::string returnType = StringViewToString(ARKTS_TYPE_RECORD) + "<" + StringViewToString(ARKTS_TYPE_STRING) +
        ", " + StringViewToString(ARKTS_TYPE_ESOBJECT) + ">";
    std::string inputParam1 = "message";
    std::string inputParam2 = "options";
    PbFunNode* toObjectFunc = classNode->AddMethod("toObject", returnType, "public static");
    toObjectFunc->AddParam(inputParam1, messageType, false);
    toObjectFunc->AddParam(inputParam2, StringViewToString(ARKTS_TYPE_ESOBJECT), true);
    
    std::ostringstream toObjectBody;
    std::string param = "res";
    toObjectBody << "let " + param + ": " + returnType + " = {};\n";
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        std::string fieldName = GetConvertName(StringViewToString(field->name()));
        if (field->is_optional() && field->has_presence()) {
            toObjectBody << "if (" + inputParam1 + "." + ToCamelCase("has_" + fieldName) + "() === true) {\n";
            toObjectBody << "  " + param + "['" + fieldName + "'] = " + inputParam1 + "." + fieldName + ";\n";
            toObjectBody << "}\n";
        } else {
            toObjectBody << (param + "['" + fieldName + "'] = " + inputParam1 + "." + fieldName + ";\n");
        }
    }
    toObjectBody << "return " + param + ";\n";
    
    toObjectFunc->SetBody(toObjectBody.str());
}

/**
 * 将当前消息对象转换为 Record<string, ESObject> 类型，可带选项
 * @param classNode
 * @param msg
 */
void Generator::GenerateToJSONMethod(PbClassNode* classNode, const Descriptor* msg) const
{
    const std::string messageType = GetArkTSSafeIdentifier(msg->name());
    std::string returnType = StringViewToString(ARKTS_TYPE_RECORD) + "<" + StringViewToString(ARKTS_TYPE_STRING) +
        ", " + StringViewToString(ARKTS_TYPE_ESOBJECT) + ">";
    PbFunNode* toJSONFunc = classNode->AddMethod("toJSON", returnType, "public");
    
    std::ostringstream toJSONBody;
    // TODO：待确认JSON选项
    toJSONBody << "return " + messageType + ".toObject(this, undefined);\n";
    
    toJSONFunc->SetBody(toJSONBody.str());
}

/**
 * 为消息类型生成 `getTypeUrl` 方法，返回该消息类型的标准类型 URL。
 * 如果消息包含嵌套的消息类型，则递归构建类型 URL。
 * @param classNode
 * @param msg
 */
void Generator::GenerateGetTypeUrlMethod(PbClassNode* classNode, const Descriptor* msg) const
{
    std::string param = "typeUrlPrefix";

    PbFunNode* getTypeUrlFunc = classNode->AddMethod("getTypeUrl", StringViewToString(ARKTS_TYPE_STRING),
                                                     "public static");
    getTypeUrlFunc->AddParam(param, StringViewToString(ARKTS_TYPE_STRING), true);

    std::ostringstream getTypeUrlBody;
    getTypeUrlBody << "if (" + param + " === undefined) {\n"
        << "  " + param + " = \"type.googleapis.com\";\n"
        << "}\n";
    getTypeUrlBody << "return " + param + " + \"/" + GetMsgLocalTypeUrl(msg) + "\";";
    getTypeUrlFunc->SetBody(getTypeUrlBody.str());
}

/**
 * 获取 oneof 所有成员类型的联合（去重）
 * @param oneOf
 * @return
 */
std::string GetUnionAllTypes(const OneofDescriptor* oneOf)
{
    std::unordered_set<std::string> seenTypes;
    std::string unionTypes;
    for (int i = 0; i < oneOf->field_count(); ++i) {
        const FieldDescriptor* field = oneOf->field(i);
        std::string t = MapProtoTypeToArkTS(field);
        if (seenTypes.insert(t).second) { // 只有新类型才添加
            if (!unionTypes.empty()) {
                unionTypes += " | ";
            }
            unionTypes += t;
        }
    }
    if (unionTypes.empty()) {
        unionTypes = StringViewToString(ARKTS_TYPE_ESOBJECT);
    }
    return unionTypes;
}

/**
 * 生成 oneof 的 getter、setter 方法
 * @param classNode
 * @param oneOf
 * @param oneOfName
 */
void GenerateOneOfGetAndSetAndHasMethod(PbClassNode* classNode, const OneofDescriptor* oneOf, std::string oneOfName)
{
    // set/get 方法：每个 set 会清除其他成员并设置 _result
    for (int i = 0; i < oneOf->field_count(); ++i) {
        const FieldDescriptor* field = oneOf->field(i);
        std::string name = GetConvertName(StringViewToString(field->name()));
        std::string type = MapProtoTypeToArkTS(field);
        std::string param = "value";

        // set 方法
        PbFunNode* setFunc = classNode->AddMethod(name, "void", "set");
        setFunc->AddParam(param, type + " | undefined", false);
        std::ostringstream setBody;
        // 清除其他成员
        for (int j = 0; j < oneOf->field_count(); ++j) {
            if (j == i) {
                continue;
            }
            setBody << "this._" << GetConvertName(StringViewToString(oneOf->field(j)->name()))
                << " = undefined;\n";
        }
        // 设置当前成员和 result
        if (field->enum_type()) {
            std::string enumValuesCondition = GetEnumValuesCondition(field, "value");
            setBody << "if (" << enumValuesCondition << ") {\n" << "  throw new Error('invalid enum code');\n" << "}\n";
        }
        // 设置当前字段与 result 字段
        setBody << "this._" << name << " = " << param << ";\n";
        setBody << "this._" << oneOfName << " = " << param << ";\n";
        setFunc->SetBody(setBody.str());

        // get 方法
        PbFunNode* getFunc = classNode->AddMethod(name, type + " | undefined", "get");
        std::ostringstream getBody;
        getBody << "return this._" << name << ";";
        getFunc->SetBody(getBody.str());
        
        // has 方法
        PbFunNode* hasFunc = classNode->AddMethod(ToCamelCase("has_" + name),
                                                  StringViewToString(ARKTS_TYPE_BOOLEAN), "public");
        std::ostringstream hasBody;
        hasBody << "return this._" << name << " !== undefined;";
        hasFunc->SetBody(hasBody.str());
    }
}

/**
 * 生成 ArkTS 端 oneof 字段的定义与访问方法。
 * @param classNode
 * @param msg
 * @param oneOfIdx
 */
void Generator::GenerateOneOfField(PbClassNode* classNode, const Descriptor* msg, int oneOfIdx) const
{
    const OneofDescriptor* oneOf = msg->oneof_decl(oneOfIdx);
    if (oneOf->field_count() == 1) {
        // proto3 optional 或者 single field oneof，处理为 optional
        GenerateFieldDeclaration(classNode, oneOf->field(0));
        return ;
    }
    
    std::string unionTypes = GetUnionAllTypes(oneOf);
    std::string oneOfName = GetConvertName(StringViewToString(oneOf->name()));
    
    classNode->AddProperty(StringViewToString(FIELD_PREFIX) + oneOfName, unionTypes + " | undefined", "private",
                           false, "");

    // 成员私有字段
    for (int i = 0; i < oneOf->field_count(); ++i) {
        const FieldDescriptor* field = oneOf->field(i);
        classNode->AddProperty(StringViewToString(FIELD_PREFIX) +
                               GetConvertName(StringViewToString(field->name())),
                               MapProtoTypeToArkTS(field), "private", true, "");
    }

    // set/get/has 方法：每个 set 会清除其他成员并设置 _result
    GenerateOneOfGetAndSetAndHasMethod(classNode, oneOf, oneOfName);

    PbFunNode* resultGetter = classNode->AddMethod(oneOfName, unionTypes + " | undefined", "get");
    resultGetter->SetBody("return this._" + oneOfName + ";");
}

/**
 * 生成当前文件的 Base64 编码 Descriptor。
 * @param root
 */
void Generator::GenerateDesc(PbFileNode* root, const FileDescriptor* file) const
{
    // 构造完整 descriptorSet（包含当前文件及其依赖）
    FileDescriptorSet descriptorSet;
    file->CopyTo(descriptorSet.add_file());
    for (int i = 0; i < file->dependency_count(); i++) {
        file->dependency(i)->CopyTo(descriptorSet.add_file());
    }
    
    std::string descBinary;
    descriptorSet.SerializeToString(&descBinary);
    
    static constexpr int BYTE_BITS = 8;
    static constexpr int BASE64_BITS = 6;
    static constexpr int BASE64_GROUP = 4;
    static const char* base64Chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    std::string base64;
    int val = 0;
    int valb = -BASE64_BITS;
    for (unsigned char c : descBinary) {
        val = (val << BYTE_BITS) + c;
        valb += BYTE_BITS;
        while (valb >= 0) {
            base64.push_back(base64Chars[(val >> valb) & 0x3F]);
            valb -= BASE64_BITS;
        }
    }
    if (valb > -BASE64_BITS) {
        base64.push_back(base64Chars[((val << BYTE_BITS) >> (valb + BYTE_BITS)) & 0x3F]);
    }
    while (base64.size() % BASE64_GROUP) {
        base64.push_back('=');
    }

    // 控制行宽，添加换行与缩进
    const int maxLine = 100;
    const std::string indent = "        "; // 与 ArkTS 类属性体内缩进保持一致
    std::ostringstream formatted;

    formatted << "\n" << indent << "\""; // 起始引号
    for (size_t i = 0; i < base64.size(); ++i) {
        formatted << base64[i];
        if ((i + 1) % maxLine == 0 && i + 1 < base64.size()) {
            formatted << "\" +\n" << indent << "\"";
        }
    }
    formatted << "\""; // 结尾引号和分号
    root->AddProperty("DESC_BASE64", StringViewToString(ARKTS_TYPE_STRING), "let", false, formatted.str());
    root->AddText("");
}

/**
 * 为每个 message 生成对应的接口（interface I<Msg>），
 * 形式为：
 *   export interface IMsg {
 *     field1?: type | undefined;
 *     field2?: type | undefined;
 *     ...
 *   }
 * @param parent
 * @param msg
 */
void Generator::GenerateMessageInterface(PbBaseNodeTree* parent, const Descriptor* msg) const
{
    if (!msg || !parent) {
        return;
    }
    
    // 接口名称：I + MessageName
    std::string interfaceName = GetInterfaceName(msg->name());
    PbInterfaceNode* interfaceNode = AddInterfaceSafe(parent, interfaceName, g_options.sendable);
    if (!interfaceNode) {
        throw ProtoToArkTSException(ERROR_TREE_NODE_ADD, g_errorMap.at(ERROR_SENDABLE_NESTED));
    }

    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        if (!field) {
            continue;
        }

        std::string name = GetConvertName(StringViewToString(field->name()));
        std::string type = MapProtoTypeToArkTS(field);

        if (field->is_repeated() || field->is_map() || field->is_required()) {
            interfaceNode->AddProperty(name, type, "", false, "");
        } else {
            interfaceNode->AddProperty(name, type + " | undefined", "", true, "");
        }
    }
    
    parent->AddText("");
}

/**
 * 处理 message 中的 field
 * @param classNode
 * @param msg
 * @param requiredFields
 */
void Generator::GenerateField(PbClassNode* classNode, const Descriptor* msg,
                              std::vector<const FieldDescriptor*> &requiredFields) const
{
    std::unordered_set<const OneofDescriptor*> processedOneOfs;
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);

        PrintProcessField(field);

        const OneofDescriptor* oneOf = field->containing_oneof();

        // 注意： proto3 中 optional 会被视为 oneof，proto2 中 optional 被视为 oneof
        if (oneOf) {
            // 如果这个 oneof 已经处理过，跳过后续字段
            if (processedOneOfs.count(oneOf)) {
                continue;
            }
            // 只在 oneof 第一个字段时生成一次整个 oneof block
            GenerateOneOfField(classNode, msg, oneOf->index());
            processedOneOfs.insert(oneOf);
        } else {
            // 非 oneof 普通字段
            GenerateFieldDeclaration(classNode, field);
            if (field->is_required()) {
                requiredFields.push_back(field);
            }
        }
    }
}

/**
 * 生成 ArkTS 中的 message 类定义。
 * @param parent
 * @param msg
 */
void Generator::GenerateMessage(PbBaseNodeTree* parent, const Descriptor* msg) const
{
    Log("== [MessageGen] 开始生成 message");

    Log("→ 阶段 1: 生成接口定义 (interface)");
    GenerateMessageInterface(parent, msg);

    Log("→ 阶段 2: 创建类节点");
    PbClassNode* classNode = AddClassSafe(parent, GetArkTSSafeIdentifier(msg->name()),
                                          GetInterfaceName(msg->name()));
    if (!classNode) {
        throw ProtoToArkTSException(ERROR_TREE_NODE_ADD, g_errorMap.at(ERROR_SENDABLE_NESTED));
    }
    Log("→ 阶段 3: 新增注解");
    if (g_options.sendable) {
        classNode->AddAnnotation("Sendable");
    }
    
    Log("→ 阶段 4: 生成字段声明");
    std::vector<const FieldDescriptor*> requiredFields;
    GenerateField(classNode, msg, requiredFields);

    Log("→ 阶段 5: 生成构造函数");
    GenerateConstructorForMessage(classNode, msg, requiredFields);

    Log("→ 阶段 6: 生成必填字段检查方法");
    GenerateCheckRequiredFields(classNode, msg, requiredFields);

    Log("→ 阶段 7: 生成 create 方法");
    GenerateCreateMethod(classNode, msg);

    Log("→ 阶段 8: 生成 encode 方法");
    GenerateEncodeMethod(classNode, msg);

    Log("→ 阶段 9: 生成 decode 方法");
    GenerateDecodeMethod(classNode, msg, requiredFields);
    
    Log("→ 阶段 10: 生成 fromObject 方法");
    GenerateFromObjectMethod(classNode, msg);
    
    Log("→ 阶段 11: 生成 toObject 方法");
    GenerateToObjectMethod(classNode, msg);
    
    Log("→ 阶段 12: 生成 toJSON 方法");
    GenerateToJSONMethod(classNode, msg);

    Log("→ 阶段 13: 生成 verify 方法");
    GenerateVerifyMethod(classNode, msg);

    Log("→ 阶段 14: 生成 getTypeUrl 方法");
    GenerateGetTypeUrlMethod(classNode, msg);

    Log("→ 阶段 15: 生成嵌套类型");
    GenerateNestedTypes(parent, msg);
}

/**
 * 生成指定文件中的所有 message 类。
 * @param parent
 * @param file
 */
void Generator::GenerateAllMessages(PbBaseNodeTree* parent, const FileDescriptor* file) const
{
    for (int i = 0; i < file->message_type_count(); ++i) {
        GenerateMessage(parent, file->message_type(i));
    }
    if (file->message_type_count() != 0) {
        parent->AddText("");
    }
}

/**
 * 生成单个 proto 文件的完整 ArkTS 输出内容。
 * @param root
 * @param file
 * @return
 */
std::string Generator::GenerateFileContent(PbFileNode* root, const FileDescriptor* file) const
{
    Log("== [ArkTS Generator] 开始生成文件");
    
    // imports
    Log("→ 阶段 1: 生成 import 节点");
    GenerateImports(root, file);
    
    Log("→ 阶段 2: 生成 DESC 全局代码");
    root->AddProperty("addFileDescriptorSuccess", StringViewToString(ARKTS_TYPE_BOOLEAN), "let", false, "false");
    GenerateDesc(root, file);
    root->AddText("if (!addFileDescriptorSuccess) {");
    root->AddText("  addFileDescriptorSuccess = addFileDescriptor(DESC_BASE64);");
    root->AddText("}\n");
    
    // package namespaces
    Log("→ 阶段 3: 生成 package 命名空间");
    auto namespaceList = GeneratePackageNamespace(root, file);
    
    PbBaseNodeTree* targetNamespaceNode = root;
    if (!namespaceList.empty()) {
        targetNamespaceNode = namespaceList.back();
    }
    
    // file-level enums
    Log("→ 阶段 4: 生成文件级枚举定义");
    GenerateFileLevelEnums(targetNamespaceNode, file);
    
    // messages
    Log("→ 阶段 5: 生成所有 message 定义");
    GenerateAllMessages(targetNamespaceNode, file);
    
    Log("✓ 阶段 6: 文件生成完成");
    return root->GetTreeNodeStr();
}

/**
 * 生成单个 proto 文件对应的 ArkTS 源文件。
 * @param file
 * @param context
 */
std::string Generator::GenerateSingleFile(const FileDescriptor* file, GeneratorContext* context) const
{
    Log("Generating file: " + StringViewToString(file->name()));  // 记录日志
    try {
        std::string outputFilename = GetArkTSOutputFileName(file->name());
        std::unique_ptr<google::protobuf::io::ZeroCopyOutputStream> out(context->Open(outputFilename));
        io::Printer printer(out.get(), '$');
        
        PbFileNode root(StripProtoSuffix(file->name()));
        
        std::string content = GenerateFileContent(&root, file);
        printer.Print(content);
        
        Log(root.GetTreeStructure());
        return "";
    } catch (const ProtoToArkTSException& e) {
        // 捕获自定义异常
        std::string err = "Error " + std::to_string(e.Code()) + ": " + e.Message();
        Log("Exception caught: " + err);
        return err;
    } catch (const std::exception& e) {
        std::string err = "Error " + std::to_string(ERROR_STD_EXCEPTION) + g_errorMap.at(ERROR_STD_EXCEPTION);
        Log("Exception caught: " + err);
        return err;
    } catch (...) {
        std::string err = "Error " + std::to_string(ERROR_UNKNOWN) + g_errorMap.at(ERROR_UNKNOWN);
        Log("Exception caught: " + err);
        return err;
    }
}

/**
 * 递归生成指定文件及其所有依赖文件的 ArkTS 源文件。
 * @param file
 * @param context
 * @param all_files
 * @param generated
 */
std::pair<std::string, std::string> Generator::GenerateFileAndDeps(const FileDescriptor* file,
                                                                   GeneratorContext* context,
                                                                   std::set<const FileDescriptor*>* all_files,
                                                                   std::set<const FileDescriptor*>* generated) const
{
    if (generated->count(file)) {
        return {"", ""};
    }
    generated->insert(file);

    // 先生成依赖
    for (int i = 0; i < file->dependency_count(); ++i) {
        const FileDescriptor* dep = file->dependency(i);
        if (!all_files->count(dep)) {
            continue;
        }
        auto [depFile, depErr] = GenerateFileAndDeps(dep, context, all_files, generated);
        if (!depErr.empty()) {
            return {depFile, depErr};
        }
    }

    // 再生成本文件
    std::string err = GenerateSingleFile(file, context);
    return {StringViewToString(file->name()), err};
}

/**
 * 按依赖顺序生成所有 ArkTS 源文件。
 * @param files
 * @param context
 */
std::pair<std::string, std::string> Generator::GenerateFilesInDepOrder(const std::vector<const FileDescriptor*>& files,
                                                                       GeneratorContext* context) const
{
    std::set<const FileDescriptor*> all_files(files.begin(), files.end());
    std::set<const FileDescriptor*> generated;

    for (auto* file : files) {
        auto [filename, err] = GenerateFileAndDeps(file, context, &all_files, &generated);
        if (!err.empty()) {
            return {filename, err};
        }
    }
    return {"", ""};
}

/**
 * 生成所有 ArkTS 源文件的入口函数。
 * @param files
 * @param parameter
 * @param context
 * @param error
 * @return
 */
bool Generator::GenerateAll(const std::vector<const FileDescriptor*>& files, const std::string& parameter,
                            GeneratorContext* context, std::string* error) const
{
    std::vector<std::pair<std::string, std::string> > optionPairs;
    ParseGeneratorParameter(parameter, &optionPairs);
    if (!g_options.ParseFromOptions(optionPairs, error)) {
        return false;
    }
    auto [filename, errMsg] = GenerateFilesInDepOrder(files, context);
    if (!errMsg.empty()) {
        if (error) {
            *error = "File: " + filename + ", " + errMsg;
        }
        return false;
    }
    return true;
}

} // namespace arkts
} // namespace compiler
} // namespace protobuf
} // namespace google

int main(int argc, char** argv)
{
    // 初始化日志，清空文件
    google::protobuf::compiler::arkts::Logger::Initialize();
    // 记录程序启动日志
    google::protobuf::compiler::arkts::Log("Program started.");
    
    std::unique_ptr<google::protobuf::compiler::CodeGenerator>
        generator(new google::protobuf::compiler::arkts::Generator());
    return google::protobuf::compiler::PluginMain(argc, argv, generator.get());
}