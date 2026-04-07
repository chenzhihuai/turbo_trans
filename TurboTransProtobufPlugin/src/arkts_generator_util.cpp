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

#include "arkts_generator_util.h"

#include <algorithm>
#include <charconv>

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

std::string StringViewToString(std::string_view sv)
{
    return std::string(sv);
}

std::string StripProtoSuffix(std::string_view name)
{
    static constexpr std::string_view kProtoSuffix = ".proto";
    if (name.size() > kProtoSuffix.size() &&
        name.compare(name.size() - kProtoSuffix.size(), kProtoSuffix.size(), kProtoSuffix) == 0) {
        return std::string(name.substr(0, name.size() - kProtoSuffix.size()));
    }
    return std::string(name);
}

std::string GetRelativePrefix(const std::string& rootName)
{
    int level = 0;
    for (char c : rootName) {
        if (c == '/') level++;
    }
    std::string prefix;
    for (int i = 0; i < level; ++i) {
        prefix += "../";
    }
    if (prefix.empty()) {
        prefix = "./";
    }
    return prefix;
}

std::string GetArkTSOutputFileName(std::string_view protoFileName)
{
    return StripProtoSuffix(protoFileName) + ".ets";
}

std::string GetArkTSSafeIdentifier(std::string_view msgName)
{
    std::string newName(msgName);

    // 检查是否是关键字
    bool isReserved = ArkTSReserved.count(newName) > 0;

    // 检查是否以 "PB_" 开头
    bool hasPBPrefix = newName.rfind("PB_", 0) == 0;
    if (isReserved || hasPBPrefix) {
        newName = "PB_" + newName;
    }

    return newName;
}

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
    for (auto& c : base) {
        if (c == '-' || c == '.') {
            c = '_';
        }
    }
    return base;
}

std::string GetUint8ArrayType()
{
    if (g_options.sendable) {
        return StringViewToString(ARKTS_MODULE_COLLECTIONS) + "." + StringViewToString(ARKTS_TYPE_UINT8ARRAY);
    } else {
        return StringViewToString(ARKTS_TYPE_UINT8ARRAY);
    }
}

std::string GetArrayType()
{
    if (g_options.sendable) {
        return StringViewToString(ARKTS_MODULE_COLLECTIONS) + "." + StringViewToString(ARKTS_TYPE_ARRAY);
    } else {
        return StringViewToString(ARKTS_TYPE_ARRAY);
    }
}

std::string GetMapType()
{
    if (g_options.sendable) {
        return StringViewToString(ARKTS_MODULE_COLLECTIONS) + "." + StringViewToString(ARKTS_TYPE_MAP);
    } else {
        return StringViewToString(ARKTS_TYPE_MAP);
    }
}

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
                continue;  // 跳过当前分隔符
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
    return g_options.namePattern == GeneratorOptions::CamelCase ? ToCamelCase(name) : name;
}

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

bool NeedsCollections(const FileDescriptor* file)
{
    for (int i = 0; i < file->message_type_count(); ++i) {
        if (MessageNeedsCollections(file->message_type(i))) {
            return true;
        }
    }
    return false;
}

template <typename T>
std::string GetMsgFullNameWithNs(T desc, bool isInterface, bool isAlias)
{
    if (!desc) {
        return "";
    }

    if (StringViewToString(desc->name()) == "Any") {
        return g_options.sendable ? "SendableAny" : "Any";
    }

    std::vector<std::string> parts;
    // 先存放当前消息/枚举的名称
    parts.push_back(isAlias ? GetArkTSSafeIdentifier(desc->name()) : StringViewToString(desc->name()));

    const Descriptor* cur = desc->containing_type();
    while (cur) {
        std::string name = isAlias ? GetArkTSSafeIdentifier(cur->name()) : StringViewToString(cur->name());
        parts.push_back(name);         // 拼接当前消息类型的名称
        cur = cur->containing_type();  // 递归获取嵌套类型
    }
    std::reverse(parts.begin(), parts.end());  // 反转消息类型名称顺序

    // 生成消息/枚举类型的完整路径
    std::string fullName;
    for (size_t i = 0; i < parts.size(); ++i) {
        if (i) {
            fullName += ".";
        }
        if (i == parts.size() - 1 && isInterface) {
            fullName += StringViewToString(INTERFACE_PREFIX);
        }
        fullName += parts[i];
    }

    // 获取文件描述符及其 package 名称
    const FileDescriptor* fd = desc->file();
    // 获取 package 名称，优先从 g_options.packageOption 中查找
    std::string package;
    auto it = g_options.packageOption.find(StringViewToString(fd->name()));
    if (it != g_options.packageOption.end()) {
        package = it->second;
    } else {
        package = StringViewToString(fd->package());
    }

    if (package == "google.protobuf") {
        package = g_options.sendable ? "sendableGoogle.protobuf" : "google.protobuf";
    }
    // 如果文件定义了 package，则直接返回 package.消息/枚举类型
    if (!package.empty()) {
        return package + "." + fullName;
    }

    // 如果没有 package，则只返回消息/枚举类型名称
    return fullName;
}

std::string MapProtoScalarTypeToArkTS(const FieldDescriptor* field)
{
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
            return StringViewToString(ARKTS_TYPE_NUMBER) + " | " + StringViewToString(ARKTS_TYPE_BIGINT);
        case FieldDescriptor::TYPE_BOOL:
            return StringViewToString(ARKTS_TYPE_BOOLEAN);
        case FieldDescriptor::TYPE_STRING:
            return StringViewToString(ARKTS_TYPE_STRING);
        case FieldDescriptor::TYPE_BYTES:
            return GetUint8ArrayType();
        case FieldDescriptor::TYPE_ENUM:
            return GetMsgFullNameWithNs(field->enum_type(), false);
        case FieldDescriptor::TYPE_MESSAGE:
            return GetMsgFullNameWithNs(field->message_type(), false);
        default:
            return StringViewToString(ARKTS_TYPE_ESOBJECT);
    }
}

std::string MapProtoTypeToArkTS(const FieldDescriptor* field)
{
    if (field->is_map()) {
        const Descriptor* entry = field->message_type();
        const FieldDescriptor* keyField = entry->map_key();
        const FieldDescriptor* valField = entry->map_value();
        return GetMapType() + "<" + MapProtoTypeToArkTS(keyField) + ", " + MapProtoTypeToArkTS(valField) + ">";
    }
    // repeated T
    if (field->is_repeated()) {
        std::string elementType = MapProtoScalarTypeToArkTS(field);
        return GetArrayType() + "<" + elementType + ">";
    }
    // 单一类型
    return MapProtoScalarTypeToArkTS(field);
}

template <typename T>
std::string DefaultValueForFloatingPoint(T value)
{
    if (std::isinf(value)) {
        return value > 0 ? "Infinity" : "-Infinity";
    }

    if (std::isnan(value)) {
        return "NaN";
    }

    return std::to_string(value);
}

std::string HandleNonPrintableChars(unsigned char c)
{
    static constexpr size_t processUnitCount = 2;
    if (c < 0x20) {  // 控制字符范围（ASCII 0x00 ~ 0x1F）
        constexpr char hexDigits[] = "0123456789ABCDEF";
        char buf[processUnitCount];
        buf[0] = hexDigits[(c >> 4) & 0x0F];  // 高4位
        buf[1] = hexDigits[c & 0x0F];         // 低4位
        return std::string(buf, processUnitCount);
    } else {
        return std::string(1, static_cast<char>(c));
    }
}

std::string DefaultValueForString(const FieldDescriptor* field)
{
    static constexpr size_t escapeExpansionFactor = 4;
    std::string val = StringViewToString(field->default_value_string());
    std::string out;
    out.reserve(val.size() * escapeExpansionFactor);

    for (unsigned char c : val) {
        switch (c) {
            case '\\':
                out += "\\\\";
                break;  // 反斜杠转义
            case '"':
                out += "\\\"";
                break;  // 双引号转义
            case '\n':
                out += "\\n";
                break;  // 换行
            case '\r':
                out += "\\r";
                break;  // 回车
            case '\t':
                out += "\\t";
                break;  // 制表符
            case '\b':
                out += "\\b";
                break;  // 退格
            case '\f':
                out += "\\f";
                break;  // 换页
            default:
                out += HandleNonPrintableChars(c);  // 调用子函数处理其他字符
        }
    }

    return "'" + out + "'";
}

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

std::string DefaultValueForSign64(int64_t defaultValue)
{
    if (defaultValue >= ARKTS_NUMBER_MIN && defaultValue <= ARKTS_NUMBER_MAX) {
        return std::to_string(defaultValue);
    } else {
        return std::to_string(defaultValue) + "n";
    }
}

std::string DefaultValueForUnSign64(uint64_t defaultValue)
{
    return defaultValue <= ARKTS_NUMBER_MAX ? std::to_string(defaultValue) : std::to_string(defaultValue) + "n";
}

std::string DealWithHasDefaultValue(const FieldDescriptor* field)
{
    switch (field->type()) {
        case FieldDescriptor::TYPE_FLOAT:
            return DefaultValueForFloatingPoint(field->default_value_float());
        case FieldDescriptor::TYPE_DOUBLE:
            return DefaultValueForFloatingPoint(field->default_value_double());
        case FieldDescriptor::TYPE_INT32:
        case FieldDescriptor::TYPE_SINT32:
        case FieldDescriptor::TYPE_SFIXED32:
            return std::to_string(field->default_value_int32());
        case FieldDescriptor::TYPE_FIXED32:
        case FieldDescriptor::TYPE_UINT32:
            return std::to_string(field->default_value_uint32());
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_SFIXED64:
            return DefaultValueForSign64(field->default_value_int64());
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_UINT64:
            return DefaultValueForUnSign64(field->default_value_uint64());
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
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64:
            return "0";
        case FieldDescriptor::TYPE_BOOL:
            return "false";
        case FieldDescriptor::TYPE_STRING:
            return "''";
        case FieldDescriptor::TYPE_BYTES:
            return "new " + GetUint8ArrayType() + "()";
        case FieldDescriptor::TYPE_ENUM: {
            const EnumDescriptor* enm = field->enum_type();
            return std::to_string(enm->value(0)->number());
        }
        case FieldDescriptor::TYPE_MESSAGE:
            return "new " + GetMsgFullNameWithNs(field->message_type(), false) + "()";
        default:
            return "undefined";
    }
}

std::string DefaultValue(const FieldDescriptor* field)
{
    if (field->has_default_value()) {
        return DealWithHasDefaultValue(field);
    } else {
        return DealWithNoDefaultValue(field);
    }
}

std::string GetFieldAccessName(const FieldDescriptor* field)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string accessName;

    if (field->type() == FieldDescriptor::TYPE_ENUM) {
        accessName = StringViewToString(FIELD_PREFIX) + name;
    } else if (field->containing_oneof() != nullptr && field->containing_oneof()->field_count() != 1) {
        accessName = StringViewToString(FIELD_PREFIX) + name;
    } else if (field->is_optional() && field->has_presence()) {
        accessName = StringViewToString(FIELD_PREFIX) + name;
    } else {
        accessName = name;
    }

    return accessName;
}

std::string GetInterfaceName(std::string_view msgName)
{
    return StringViewToString(INTERFACE_PREFIX) + GetArkTSSafeIdentifier(msgName);
}

std::string GetMsgLocalTypeUrl(const Descriptor* msg)
{
    // 获取消息类型的包名和消息类型名称
    const FileDescriptor* file = msg->file();
    std::string package = StringViewToString(file->package());
    std::string messageName = StringViewToString(msg->name());

    // 检查是否为嵌套消息
    if (msg->containing_type() != nullptr) {
        // 如果是嵌套消息，则递归获取父消息的类型 URL
        std::string parentTypeUrl = GetMsgFullNameWithNs(msg->containing_type(), false, false);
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
    DebugLog("-> [Field Generator] Label: " + fieldTypeStr + ", Type: " + type + ", Name: " + name +
             ", Default: " + defaultValue);
}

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

void AddCollectionsAndLangImports(PbFileNode* root, const FileDescriptor* file)
{
    root->AddImport(StringViewToString(ARKTS_MODULE_COLLECTIONS), "@kit.ArkTS");
    if (g_options.sendable) {
        root->AddImport(StringViewToString(ARKTS_MODULE_LANG), "@kit.ArkTS");
    }
}

void AddAnyImports(PbFileNode* root)
{
    if (g_options.sendable) {
        root->AddImport("SendableAny, addSendableAnyOption", "@hadss/turbo-trans-protobuf");
    } else {
        root->AddImport("Any, addAnyOption", "@hadss/turbo-trans-protobuf");
    }
}

void AddMessageImports(PbFileNode* root, const FileDescriptor* dep, const std::string& depFile,
                       std::set<std::string>& imported)
{
    std::vector<std::string> typeNames;
    // 收集 Message
    for (int j = 0; j < dep->message_type_count(); ++j) {
        const Descriptor* msg = dep->message_type(j);
        if (msg) {
            std::string safeName = StringViewToString(GetArkTSSafeIdentifier(msg->name()));
            typeNames.push_back(safeName);
            typeNames.push_back(std::string(INTERFACE_PREFIX) + safeName);
        }
    }
    // 收集 Enum
    for (int j = 0; j < dep->enum_type_count(); ++j) {
        const EnumDescriptor* em = dep->enum_type(j);
        if (em) {
            std::string safeName = StringViewToString(GetArkTSSafeIdentifier(em->name()));
            typeNames.push_back(safeName);
        }
    }
    // 判断是否需要导入
    if (!typeNames.empty() && imported.count(depFile) == 0) {
        std::string joined;
        for (size_t k = 0; k < typeNames.size(); ++k) {
            if (k) {
                joined += ", ";
            }
            joined += typeNames[k];
        }
        std::string importDataStr;
        if (depFile == "any") {
            importDataStr += "google/protobuf/";
        }
        std::string prefix = GetRelativePrefix(root->GetNodeName());
        importDataStr = prefix + importDataStr + depFile;
        if (dep->enum_type_count()) {
            root->AddImportSp(importDataStr);
        }
        root->AddImport(joined, importDataStr);
        imported.insert(depFile);
    }
}

void AddDependencyImports(PbFileNode* root, const FileDescriptor* dep, std::set<std::string>& imported)
{
    std::string depFile = StripProtoSuffix(dep->name());
    std::string alias = GetProtoModuleName(dep);
    // 获取 package 名称，优先从 g_options.packageOption 中查找
    std::string package;
    auto it = g_options.packageOption.find(StringViewToString(dep->name()));
    if (it != g_options.packageOption.end()) {
        package = it->second;
    } else {
        package = StringViewToString(dep->package());
    }

    // 如果有 package 名称，取 package 名的首部分作为 alias
    if (!package.empty()) {
        size_t dotPos = package.find('.');
        if (dotPos != std::string::npos) {
            package = package.substr(0, dotPos);
        }
        alias = package;
        // 如果没有导入过这个依赖，添加 import
            if (imported.count(alias) == 0) {
            std::string importDataStr;
            if (depFile == "any") {
                importDataStr += "google/protobuf/";
            }
            std::string prefix = GetRelativePrefix(root->GetNodeName());
            importDataStr = prefix + importDataStr + depFile;
            if (dep->enum_type_count()) {
                root->AddImportSp(importDataStr);
            }
            root->AddImport(alias, importDataStr);
            imported.insert(alias);
        }
    } else {
        // 没有 package 名时，根据 message 名称生成 imports
        AddMessageImports(root, dep, depFile, imported);
    }
}

bool IfFieldHasPrefix(const FieldDescriptor* field)
{
    if (field->is_optional() && field->has_presence()) {
        return true;
    }
    if (field->is_map()) {
        const Descriptor* entry = field->message_type();
        const FieldDescriptor* valField = entry->map_value();
        return valField->type() == FieldDescriptor::TYPE_ENUM;
    }
    return false;
}

void GenerateMsgFieldNameAndAliasArray(const Descriptor* msg, std::vector<std::string>& nameArray,
                                       std::vector<std::string>& aliasArray)
{
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        std::string name = StringViewToString(field->name());
        std::string alias = (IfFieldHasPrefix(field) ? StringViewToString(FIELD_PREFIX) : "") + GetConvertName(name);
        nameArray.push_back(name);
        aliasArray.push_back(alias);
    }
}

std::string ConvertStringArrayToString(const std::vector<std::string>& array)
{
    std::string res = "[";
    for (int i = 0; i < array.size(); i++) {
        res += "'" + array[i] + "'";
        if (i != array.size() - 1) {
            res += ", ";
        }
    }
    res += "]";
    return res;
}

void CollectAllMessages(const Descriptor* parent, std::vector<const Descriptor*>& out)
{
    out.push_back(parent);
    for (int i = 0; i < parent->nested_type_count(); ++i) {
        CollectAllMessages(parent->nested_type(i), out);
    }
}

std::vector<const Descriptor*> CollectAllMessages(const FileDescriptor* file)
{
    std::vector<const Descriptor*> result;
    for (int i = 0; i < file->message_type_count(); ++i) {
        CollectAllMessages(file->message_type(i), result);
    }
    return result;
}

std::string GetUnionAllTypes(const OneofDescriptor* oneOf)
{
    std::unordered_set<std::string> seenTypes;
    std::string unionTypes;
    for (int i = 0; i < oneOf->field_count(); ++i) {
        const FieldDescriptor* field = oneOf->field(i);
        std::string t = MapProtoTypeToArkTS(field);
        if (seenTypes.insert(t).second) {  // 只有新类型才添加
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

}  // namespace arkts
}  // namespace compiler
}  // namespace protobuf
}  // namespace google