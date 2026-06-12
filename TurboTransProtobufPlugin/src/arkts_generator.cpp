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

#include "arkts_generator.h"
#include "arkts_generator_util.h"

#include <google/protobuf/compiler/plugin.h>
#include <google/protobuf/descriptor.h>
#include <google/protobuf/descriptor.pb.h>
#include <google/protobuf/io/printer.h>
#include <google/protobuf/io/zero_copy_stream.h>
#include <google/protobuf/text_format.h>
#include <iostream>

// 跨平台加载动态库的头文件
#ifdef _WIN32
#include <windows.h>
#elif __APPLE__
#include <dlfcn.h>
#include <mach-o/dyld.h>
#else
#include <dlfcn.h>
#include <unistd.h>
#endif

#include <fstream>
#include <iomanip>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

/**
 * 生成namespace注释
 * @param namespaceNode
 * @param namespaceName
 */
static void GenerateNamespaceComment(PbNsNode* namespaceNode, std::string namespaceName)
{
    namespaceNode->AddComment("/** Namespace " + namespaceName + ". */");
}

/**
 * 生成enum注释
 * @param enumNode
 * @param enumName
 */
static void GenerateEnumComment(PbEnumNode* enumNode, std::string enumName)
{
    enumNode->AddComment("/** " + enumName + " enum. */");
}

/**
 * 生成message接口注释
 * @param interfaceNode
 * @param msg
 */
static void GenerateInterfaceComment(PbInterfaceNode* interfaceNode, const Descriptor* msg)
{
    interfaceNode->AddComment("/** Properties of a " + StringViewToString(msg->name()) + ". */");
}

/**
 * 生成service接口注释
 * @param interfaceNode
 * @param msg
 */
static void GenerateServiceComment(PbInterfaceNode* interfaceNode, std::string serviceName)
{
    interfaceNode->AddComment("/** Service Interface for " + serviceName + ". */");
}

/**
 * 生成message类注释
 * @param classNode
 * @param msg
 */
static void GenerateClassComment(PbClassNode* classNode, const Descriptor* msg)
{
    classNode->AddComment("/** Represents a " + StringViewToString(msg->name()) + ". */");
}

/**
 * 生成属性注释
 * @param propertyNode
 * @param field
 */
static void GeneratePropertyComment(PbPropertyNode* propertyNode, const FieldDescriptor* field)
{
    propertyNode->AddComment("/** " + StringViewToString(field->containing_type()->name()) + " " +
                             StringViewToString(field->name()) + ". */");
}

/**
 * 生成构造方法注释
 * @param constructorFunc
 * @param msgName
 */
static void GenerateConstructorComment(PbFunNode* constructorFunc, std::string msgName)
{
    constructorFunc->AddComment("/**");
    constructorFunc->AddComment(" * Constructs a new " + msgName + ".");
    constructorFunc->AddComment(" * @param [properties] Properties to set");
    constructorFunc->AddComment(" */");
}

/**
 * 生成create方法注释
 * @param createFunc
 * @param msgName
 */
static void GenerateCreateComment(PbFunNode* createFunc, std::string msgName)
{
    createFunc->AddComment("/**");
    createFunc->AddComment(" * Creates a new " + msgName + " instance using the specified properties.");
    createFunc->AddComment(" * @param [properties] Properties to set");
    createFunc->AddComment(" * @returns " + msgName + " instance");
    createFunc->AddComment(" */");
}

/**
 * 生成CheckRequiredField方法注释
 * @param checkRequiredFieldFunc
 */
static void GenerateCheckRequiredFieldComment(PbFunNode* checkRequiredFieldFunc)
{
    checkRequiredFieldFunc->AddComment("/**");
    checkRequiredFieldFunc->AddComment(" * Checks whether all required fields are present in the given object.");
    checkRequiredFieldFunc->AddComment(" * @param obj The object to validate.");
    checkRequiredFieldFunc->AddComment(" * @throws {Error} If the required field is missing.");
    checkRequiredFieldFunc->AddComment(" * @internal This method is intended for internal use only.");
    checkRequiredFieldFunc->AddComment(" */");
}

/**
 * 生成属性对应get方法注释
 * @param getFunc
 * @param fieldName
 */
static void GenerateGetterComment(PbFunNode* getFunc, std::string fieldName)
{
    getFunc->AddComment("/**");
    getFunc->AddComment(" * Gets the value of `" + fieldName + "`.");
    getFunc->AddComment(" * @returns The current value, or a default value if `" + fieldName + "` is undefined.");
    getFunc->AddComment(" */");
}

/**
 * 生成属性对应set方法注释
 * @param setFunc
 * @param fieldName
 */
static void GenerateSetterComment(PbFunNode* setFunc, std::string fieldName)
{
    setFunc->AddComment("/**");
    setFunc->AddComment(" * Sets the value of `" + fieldName + "`.");
    setFunc->AddComment(" * @param value The value to assign to `" + fieldName + "`.");
    setFunc->AddComment(" */");
}

/**
 * 生成属性对应has方法注释
 * @param hasFunc
 * @param fieldName
 */
static void GenerateHasComment(PbFunNode* hasFunc, std::string fieldName)
{
    hasFunc->AddComment("/**");
    hasFunc->AddComment(" * Checks whether `" + fieldName + "` has been set.");
    hasFunc->AddComment(" * @returns `true` if `" + fieldName + "` has a value; otherwise `false`.");
    hasFunc->AddComment(" */");
}

/**
 * 生成encode方法注释
 * @param encodeFunc
 * @param msgName
 */
static void GenerateEncodeComment(PbFunNode* encodeFunc, std::string msgName)
{
    encodeFunc->AddComment("/**");
    encodeFunc->AddComment(" * Encodes the specified " + msgName + " message.");
    encodeFunc->AddComment(" * @param message " + msgName + " message or plain object to encode");
    encodeFunc->AddComment(" * @returns ArrayBuffer or undefined if encoding fails.");
    encodeFunc->AddComment(" * @throws {Error} if encode error");
    encodeFunc->AddComment(" */");
}

/**
 * 生成decode方法注释
 * @param decodeFunc
 * @param msgName
 */
static void GenerateDecodeComment(PbFunNode* decodeFunc, std::string msgName)
{
    decodeFunc->AddComment("/**");
    decodeFunc->AddComment(" * Decodes a " + msgName + " message from the buffer.");
    decodeFunc->AddComment(" * @param buffer buffer to decode from");
    decodeFunc->AddComment(" * @returns " + msgName + " or undefined if decoding fails.");
    decodeFunc->AddComment(" * @throws {Error} if decode error");
    decodeFunc->AddComment(" */");
}

/**
 * 生成verify方法注释
 * @param verifyFunc
 * @param msgName
 */
static void GenerateVerifyComment(PbFunNode* verifyFunc, std::string msgName)
{
    verifyFunc->AddComment("/**");
    verifyFunc->AddComment(" * Verifies a " + msgName + " plain object.");
    verifyFunc->AddComment(" * @param plainObject Plain object to verify");
    verifyFunc->AddComment(" * @returns `null` if valid, otherwise the reason why it is not");
    verifyFunc->AddComment(" */");
}

/**
 * 生成fromObject方法注释
 * @param fromObjectFunc
 * @param msgName
 */
static void GenerateFromObjectComment(PbFunNode* fromObjectFunc, std::string msgName)
{
    fromObjectFunc->AddComment("/**");
    fromObjectFunc->AddComment(" * Creates a " + msgName +
                               " message from a plain object. "
                               "Also converts values to their respective internal types.");
    fromObjectFunc->AddComment(" * @param plainObject Plain object");
    fromObjectFunc->AddComment(" * @returns " + msgName);
    fromObjectFunc->AddComment(" */");
}

/**
 * 生成toObject方法注释
 * @param toObjectFunc
 * @param msgName
 */
static void GenerateToObjectComment(PbFunNode* toObjectFunc, std::string msgName)
{
    toObjectFunc->AddComment("/**");
    toObjectFunc->AddComment(" * Creates a plain object from a " + msgName +
                             " message. "
                             "Also converts values to other types if specified.");
    toObjectFunc->AddComment(" * @param message " + msgName);
    toObjectFunc->AddComment(" * @returns Plain object");
    toObjectFunc->AddComment(" */");
}

/**
 * 生成getTypeUrl方法注释
 * @param getTypeUrlFunc
 * @param msgName
 */
static void GenerateGetTypeUrlComment(PbFunNode* getTypeUrlFunc, std::string msgName)
{
    getTypeUrlFunc->AddComment("/**");
    getTypeUrlFunc->AddComment(" * Gets the default type url for " + msgName + ".");
    getTypeUrlFunc->AddComment(" * @param [typeUrlPrefix] your custom typeUrlPrefix(default 'type.googleapis.com'))");
    getTypeUrlFunc->AddComment(" * @returns The default type url");
    getTypeUrlFunc->AddComment(" */");
}

/**
 * Add option file import path.
 * @param root
 * @param file
 */
void Generator::AddImportOptionPath(PbFileNode* root, const FileDescriptor* file) const
{
    std::string filePath = GetArkTSOutputFileName(file->name());
    if (filePath == "any.ets") {
        root->AddImport("GeneratorOption, MessageOption", "../../OptionInfo");
        return;
    }

    std::string importPath = "";
    bool bExistDirFlag = false;
    for (char& c : filePath) {
        if ((c == '\\') || (c == '/')) {
            importPath += "../";
            bExistDirFlag = true;
        }
    }
    if (bExistDirFlag) {
        importPath += "OptionInfo";
    } else {
        importPath += "./OptionInfo";
    }
    root->AddImport("GeneratorOption, MessageOption", importPath);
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
        if (!dep) {
            continue;
        }

        bool isAny = StripProtoSuffix(dep->name()) == "google/protobuf/any";
        if (isAny) {
            AddAnyImports(root);
        } else {
            AddDependencyImports(root, dep, imported);
        }
    }

    root->AddImport("addFileDescriptor, addFileOption, encode, decode, addMapData", "@hadss/turbo-trans-protobuf");
    AddImportOptionPath(root, file);
    if (g_options.sendable) {
        root->AddText("type ISendable = lang.ISendable");
    }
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

    // 优先从 g_options.packageOption 中查找
    std::string packageName;
    auto it = g_options.packageOption.find(StringViewToString(file->name()));
    if (it != g_options.packageOption.end()) {
        packageName = it->second;
    } else {
        packageName = StringViewToString(file->package());
    }

    if (packageName.empty()) {
        return created;
    }

    PbNsNode* currentParent = nullptr;  // 当前父节点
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
        GenerateNamespaceComment(currentParent, nsPart);

        if (!currentParent) {
            break;  // 安全检查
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
    GenerateEnumComment(enumNode, StringViewToString(enm->name()));
    if (!enumNode) {
        ArkTSGeneratorError::ThrowFromCode(ERROR_TREE_NODE_ADD);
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
            ArkTSGeneratorError::ThrowFromCode(ERROR_SENDABLE_NESTED);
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
            continue;  // 跳过 map_entry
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
    GenerateConstructorComment(constructorFunc, typeName);
    constructorFunc->AddParam(param, ifaceTypeName, true);
    std::ostringstream constructorBody;
    constructorBody << "if (" + param + " !== undefined) {\n";
    // 检查必填字段
    if (!requiredFields.empty()) {
        constructorBody << "  " + StringViewToString(GetArkTSSafeIdentifier(msg->name())) + ".checkRequiredFields(" +
                               param + ");\n";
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

    PbPropertyNode* propertyNode;
    if (valField->type() == FieldDescriptor::TYPE_ENUM) {
        std::string _name = StringViewToString(FIELD_PREFIX) + name;
        std::string keyType = MapProtoTypeToArkTS(keyField);
        propertyNode = classNode->AddProperty(_name, type, "private", false, DefaultValue(field));
        std::string getReturnType = "" + mapType + "<" + keyType + ", " + StringViewToString(ENUM_TYPE) + ">";
        PbFunNode* getFunc = classNode->AddMethod(name, getReturnType, "get");
        GenerateGetterComment(getFunc, StringViewToString(field->name()));
        std::ostringstream getBody;
        getBody << "return this." << _name << ";";
        getFunc->SetBody(getBody.str());

        PbFunNode* setFunc = classNode->AddMethod(name, "void", "set");
        GenerateSetterComment(setFunc, StringViewToString(field->name()));
        std::string outerParam = "enumMap";
        std::string param = "code";
        setFunc->AddParam(outerParam, getReturnType, false);
        std::ostringstream setBody;
        setBody << "if (" + outerParam + " !== undefined) {\n"
                << "  " + outerParam + ".forEach((" + param + ": " + StringViewToString(ENUM_TYPE) +
                       ", key: " + keyType + ") => {\n"
                << "    if (" + GetEnumValuesCondition(valField, "code") + ") {\n"
                << "      throw new Error('invalid enum code');\n"
                << "    }\n"
                << "  });\n"
                << "  this." + _name + " = " + outerParam + ";\n"
                << "}\n";
        setFunc->SetBody(setBody.str());
    } else {
        propertyNode = classNode->AddProperty(name, type, "", false, DefaultValue(field));
    }
    GeneratePropertyComment(propertyNode, field);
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
    PbPropertyNode* propertyNode = classNode->AddProperty(name, type, "", false, DefaultValue(field));
    GeneratePropertyComment(propertyNode, field);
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
    PbPropertyNode* propertyNode;
    if (field->has_presence()) {
        std::string _name = StringViewToString(FIELD_PREFIX) + name;

        propertyNode = classNode->AddProperty(_name, type, "private", true, "");

        PbFunNode* getFunc;
        std::ostringstream getBody;
        if (field->type() == FieldDescriptor::TYPE_MESSAGE) {
            getFunc = classNode->AddMethod(name, type + " | undefined", "get");
            getBody << "return this." << _name << ";";
        } else {
            getFunc = classNode->AddMethod(name, type, "get");
            std::string defaultValue = DefaultValue(field);
            getBody << "return this." << _name << " === undefined ? " << defaultValue << " : this." << _name << ";";
        }

        GenerateGetterComment(getFunc, StringViewToString(field->name()));
        getFunc->SetBody(getBody.str());

        PbFunNode* setFunc = classNode->AddMethod(name, "void", "set");
        GenerateSetterComment(setFunc, StringViewToString(field->name()));
        std::string param = "value";
        setFunc->AddParam(param, type + " | undefined", false);
        std::ostringstream setBody;
        setBody << "this." + _name + " = " + param + ";";
        setFunc->SetBody(setBody.str());

        PbFunNode* hasFunc =
            classNode->AddMethod(ToCamelCase("has_" + name), StringViewToString(ARKTS_TYPE_BOOLEAN), "public");
        GenerateHasComment(hasFunc, StringViewToString(field->name()));
        std::ostringstream hasBody;
        hasBody << "return this." << _name << " !== undefined;";
        hasFunc->SetBody(hasBody.str());
    } else {
        propertyNode = classNode->AddProperty(name, type, "", true, DefaultValue(field));
    }
    GeneratePropertyComment(propertyNode, field);
}

/**
 * 根据字段类型（map、enum、repeated、required、optional）分别调用对应生成逻辑，输出成员变量及其默认值、访问器等定义。
 * @param classNode
 * @param field
 */
void Generator::GenerateFieldDeclaration(PbClassNode* classNode, const FieldDescriptor* field) const
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string type = MapProtoTypeToArkTS(field);

    // Field labels (required/optional/repeated) are not allowed on map fields
    if (field->is_map()) {
        GenerateMapField(classNode, field);
    } else if (field->is_repeated()) {
        GenerateRepeatedField(classNode, field);
    } else if (field->is_required()) {  // required
        PbPropertyNode* propertyNode = classNode->AddProperty(name, type, "", false, DefaultValue(field));
        GeneratePropertyComment(propertyNode, field);
    } else if (field->is_optional()) {  // singular and optional
        GenerateOptionalField(classNode, field);
    } else {  // unknown field
        ArkTSGeneratorError::ThrowFromCode(ERROR_UNKNOWN_FIELD);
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
    GenerateCheckRequiredFieldComment(checkRequiredFieldsFunc);
    checkRequiredFieldsFunc->AddParam(param, StringViewToString(ARKTS_TYPE_ESOBJECT), false);

    const std::string messageType = GetArkTSSafeIdentifier(msg->name());
    std::ostringstream checkRequiredFieldsBody;
    for (const auto* field : requiredFields) {
        std::string name = GetConvertName(StringViewToString(field->name()));
        std::string fieldFullName = messageType + "." + name;
        checkRequiredFieldsBody << "if (" + param + "['" + name + "'] === undefined) {\n"
                                << "  throw new Error('" + fieldFullName + ": missing required field');\n"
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

    PbFunNode* encodeFunc =
        classNode->AddMethod("encode", StringViewToString(ARKTS_TYPE_ARRAYBUFFER) + " | undefined", "public static");
    GenerateEncodeComment(encodeFunc, StringViewToString(msg->name()));
    encodeFunc->AddParam(param, ifaceTypeName, false);

    std::string msgPartName = GetMsgFullNameWithNs(msg, false);
    msgPartName.erase(std::remove(msgPartName.begin(), msgPartName.end(), '.'), msgPartName.end());
    msgPartName = ToCamelCase(msgPartName);
    msgPartName[0] = std::toupper(static_cast<unsigned char>(msgPartName[0]));
    std::string optionFlagName = "b" + msgPartName + "OptionFlag";
    std::ostringstream encodeBody;
    encodeBody << "add" + msgPartName + "Option();\n";
    encodeBody << "return encode(" + param + ", '" + GetMsgLocalTypeUrl(msg) + "');\n";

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
    GenerateCreateComment(createFunc, StringViewToString(msg->name()));
    createFunc->AddParam(param, typeName + " | " + ifaceTypeName, true);

    std::ostringstream createBody;
    createBody << "if (properties instanceof " + typeName + ") {\n";
    createBody << "  return properties;\n";
    createBody << "} else {\n";
    createBody << "  return new " + typeName + "(" + param + ");\n";
    createBody << "}\n";

    createFunc->SetBody(createBody.str());
}

/**
 * verify：处理map的value类型
 * @param valField
 * @param verifyBody
 * @param param
 * @param fieldFullName
 * @param messageType
 */
static void VerifyWithMapValueType(const FieldDescriptor* valField, std::ostringstream& verifyBody, std::string param,
                                   std::string fieldFullName, std::string messageType)
{
    switch (valField->type()) {
        case FieldDescriptor::TYPE_MESSAGE: {
            std::string nestedValType = GetMsgFullNameWithNs(valField->message_type(), false);
            verifyBody << "      if (typeof value !== 'object') {\n        throw new Error('" + fieldFullName +
                              ": map value object expected');\n      }\n";
            verifyBody << "      const err = " + nestedValType + ".verify(value);\n";
            verifyBody << "      if (err) {\n        throw new Error('" + messageType + "' + '.' + " +
                            "err);\n      }\n";
            break;
        }
        case FieldDescriptor::TYPE_ENUM: {
            verifyBody << "      if (" + GetEnumValuesCondition(valField, "value") + ") {\n        throw new Error('" +
                              fieldFullName + ": map value valid enum code expected');\n      }\n";
            break;
        }
        case FieldDescriptor::TYPE_BYTES: {
            verifyBody << "      if (!(value instanceof " + GetUint8ArrayType() + ")) {\n        throw new Error('" +
                              fieldFullName + ": map value " + GetUint8ArrayType() + " expected');\n      }\n";
            break;
        }
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64: {
            verifyBody << "      if (typeof " + param + " !== 'number' && typeof " + param +
                            " !== 'bigint') {\n        " + "throw new Error('" + fieldFullName +
                            ": map value number or bigint expected');\n      }\n";
            break;
        }
        default: {
            std::string valType = MapProtoTypeToArkTS(valField);
            verifyBody << "      if (typeof value !== '" + valType + "') {\n        throw new Error('" + fieldFullName +
                              ": map value " + valType + " expected');\n      }\n";
        }
    }
}

/**
 * verify map type field
 * @param verifyBody
 * @param field
 * @param plainObject
 */
static void VerifyWithMapType(std::string messageType, std::ostringstream& verifyBody, const FieldDescriptor* field,
                              std::string plainObject)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    const Descriptor* entry = field->message_type();
    const FieldDescriptor* keyField = entry->map_key();
    const FieldDescriptor* valField = entry->map_value();
    std::string param = plainObject + "['" + name + "']";
    verifyBody << "if (" + param + " !== undefined) {\n"
               << "  if (!(" + param + " instanceof " + GetMapType() + ")) {\n    return '" + fieldFullName + ": " +
                      GetMapType() + " expected';\n  }\n"
               << "  try {\n"
               << "    " + param + ".forEach((value: " + StringViewToString(ARKTS_TYPE_ESOBJECT) +
                      ", key: " + StringViewToString(ARKTS_TYPE_ESOBJECT) + ") => {\n";
    // 键检查
    std::string keyType = MapProtoScalarTypeToArkTS(keyField);
    if (keyType == (StringViewToString(ARKTS_TYPE_NUMBER) + " | " + StringViewToString(ARKTS_TYPE_BIGINT))) {
        verifyBody << "      if (typeof key !== 'number' && typeof key !== 'bigint') {\n        throw new Error('" +
                          fieldFullName + ": map key number or bigint expected');\n      }\n";
    } else {
        verifyBody << "      if (typeof key !== '" + keyType + "') {\n        throw new Error('" + fieldFullName +
                        ": map key " + keyType + " expected');\n      }\n";
    }
    // 值检查
    VerifyWithMapValueType(valField, verifyBody, param, fieldFullName, messageType);
    verifyBody << "    });\n";
    verifyBody << "  } catch (error) {\n    return error.message;\n  }\n";
    verifyBody << "}\n";
}

/**
 * verify：处理repeated元素类型
 * @param field
 * @param verifyBody
 * @param param
 * @param fieldFullName
 * @param messageType
 */
static void VerifyWithRepeatedElementType(const FieldDescriptor* field, std::ostringstream& verifyBody,
                                          std::string param, std::string fieldFullName, std::string messageType)
{
    std::string arrayName = param;
    std::string elementName = arrayName + "[i]";
    switch (field->type()) {
        case FieldDescriptor::TYPE_MESSAGE: {
            std::string nestedType = GetMsgFullNameWithNs(field->message_type(), false);
            verifyBody << "    if (typeof " + elementName + " !== 'object') {\n      return '" + fieldFullName +
                              ": array element object expected';\n    }\n";
            verifyBody << "    const err = " + nestedType + ".verify(" + elementName + ");\n";
            verifyBody << "    if (err) {\n      return '" + messageType + "' + '.' + " + "err;\n    }\n";
            break;
        }
        case FieldDescriptor::TYPE_ENUM: {
            verifyBody << "    if (" + GetEnumValuesCondition(field, elementName) + ") {\n      return '" +
                            fieldFullName + ": array element valid enum code expected';\n    }\n";
            break;
        }
        case FieldDescriptor::TYPE_BYTES: {
            verifyBody << "    if (!(" + elementName + " instanceof " + GetUint8ArrayType() + ")) {\n      return '" +
                              fieldFullName + ": array element " + GetUint8ArrayType() + " expected';\n    }\n";
            break;
        }
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64: {
            verifyBody << "    if (typeof " + elementName + " !== 'number' && typeof " + elementName +
                              " !== 'bigint') {\n      return '" + fieldFullName +
                              ": array element number or bigint expected';\n    }\n";
            break;
        }
        default: {
            verifyBody << "    if (typeof " + elementName + " !== '" + MapProtoScalarTypeToArkTS(field) +
                              "') {\n      return '" + fieldFullName + ": array element " +
                              MapProtoScalarTypeToArkTS(field) + " expected';\n    }\n";
        }
    }
}

/**
 * verify repeated type field
 * @param verifyBody
 * @param field
 * @param plainObject
 */
void VerifyWithRepeatedType(std::string messageType, std::ostringstream& verifyBody, const FieldDescriptor* field,
                            std::string plainObject)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    std::string param = plainObject + "['" + name + "']";
    verifyBody << "if (" + param + " !== undefined) {\n";
    verifyBody << "  if (!(" + param + " instanceof " + GetArrayType() + ")) {\n    return '" + fieldFullName + ": " +
                      GetArrayType() + " expected';\n  }\n";
    std::string arrayName = param;
    verifyBody << "  for (let i = 0; i < " + arrayName + ".length; i++) {\n";
    VerifyWithRepeatedElementType(field, verifyBody, param, fieldFullName, messageType);
    verifyBody << "  }\n";
    verifyBody << "}\n";
}

/**
 * verify required type field
 * @param verifyBody
 * @param field
 * @param plainObject
 */
void VerifyWithRequiredType(std::string messageType, std::ostringstream& verifyBody, const FieldDescriptor* field,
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
            std::string nestedType = GetMsgFullNameWithNs(field->message_type(), false);
            verifyBody << "  if (typeof " + param + " !== 'object') {\n    return '" + fieldFullName +
                            ": object expected';\n  }\n";
            verifyBody << "  const err_" + name + " = " + nestedType + ".verify(" + param + ");\n";
            verifyBody << "  if (err_" + name + ") {\n    return '" + messageType + "' + '.' + " + "err_" + name +
                            ";\n  }\n";
            break;
        }
        case FieldDescriptor::TYPE_ENUM: {
            verifyBody << "  if (" + GetEnumValuesCondition(field, param) + ") {\n    return '" + fieldFullName +
                              ": valid enum code expected';\n  }\n";
            break;
        }
        case FieldDescriptor::TYPE_BYTES: {
            verifyBody << "  if (!(" + param + " instanceof " + GetUint8ArrayType() + ")) {\n";
            verifyBody << "    return '" + fieldFullName + ": " + GetUint8ArrayType() + " expected';\n  }\n";
            break;
        }
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64: {
            verifyBody << "  if (typeof " + param + " !== 'number' && typeof " + param + " !== 'bigint') {\n";
            verifyBody << "    return '" + fieldFullName + ": number or bigint expected';\n  }\n";
            break;
        }
        default: {
            verifyBody << "  if (typeof " + param + " !== '" + basicType + "') {\n";
            verifyBody << "    return '" + fieldFullName + ": " + basicType + " expected';\n  }\n";
        }
    }
    verifyBody << "}\n";
}

/**
 * verify singular and optional type field
 * @param verifyBody
 * @param field
 * @param param
 */
void VerifyWithSingularAndOptionalType(std::string messageType, std::ostringstream& verifyBody,
                                       const FieldDescriptor* field, std::string plainObject)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    std::string basicType = MapProtoTypeToArkTS(field);
    std::string param = plainObject + "['" + name + "']";

    verifyBody << "if (" + param + " !== undefined) {\n";
    switch (field->type()) {
        case FieldDescriptor::TYPE_MESSAGE: {
            std::string nestedType = GetMsgFullNameWithNs(field->message_type(), false);
            verifyBody << "  if (typeof " + param + " !== 'object') {\n    return '" + fieldFullName +
                            ": object expected';\n  }\n";
            verifyBody << "  const err_" + name + " = " + nestedType + ".verify(" + param + ");\n";
            verifyBody << "  if (err_" + name + ") {\n    return '" + messageType + "' + '.' + " + "err_" + name +
                            ";\n  }\n";
            break;
        }
        case FieldDescriptor::TYPE_ENUM: {
            verifyBody << "  if (" + GetEnumValuesCondition(field, param) + ") {\n    return '" + fieldFullName +
                              ": valid enum code expected';\n  }\n";
            break;
        }
        case FieldDescriptor::TYPE_BYTES: {
            verifyBody << "  if (!(" + param + " instanceof " + GetUint8ArrayType() + ")) {\n    return '" +
                            fieldFullName + ": " + GetUint8ArrayType() + " expected';\n  }\n";
            break;
        }
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64: {
            verifyBody << "  if (typeof " + param + " !== 'number' && typeof " + param +
                            " !== 'bigint') {\n    return '" + fieldFullName + ": number or bigint expected';\n  }\n";
            break;
        }
        default: {
            verifyBody << "  if (typeof " + param + " !== '" + basicType + "') {\n    return '" + fieldFullName +
                            ": " + basicType + " expected';\n  }\n";
        }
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
    std::string paramType = StringViewToString(ARKTS_TYPE_RECORD) + "<" + StringViewToString(ARKTS_TYPE_STRING) + ", " +
                            StringViewToString(ARKTS_TYPE_ESOBJECT) + ">";
    PbFunNode* verifyFunc =
        classNode->AddMethod("verify", "" + StringViewToString(ARKTS_TYPE_STRING) + " | null", "public static");
    GenerateVerifyComment(verifyFunc, StringViewToString(msg->name()));
    verifyFunc->AddParam(plainObject, paramType, false);

    std::ostringstream verifyBody;
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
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
    std::string param = "buffer";

    PbFunNode* decodeFunc = classNode->AddMethod("decode", typeName + " | undefined", "public static");
    GenerateDecodeComment(decodeFunc, StringViewToString(msg->name()));
    std::string type =  (StringViewToString(ARKTS_MODULE_COLLECTIONS) + "." +
                         StringViewToString(ARKTS_TYPE_ARRAYBUFFER)) + " | " +
                         StringViewToString(ARKTS_TYPE_ARRAYBUFFER);
    decodeFunc->AddParam(param, type, false);

    std::string msgPartName = GetMsgFullNameWithNs(msg, false);
    msgPartName.erase(std::remove(msgPartName.begin(), msgPartName.end(), '.'), msgPartName.end());
    msgPartName = ToCamelCase(msgPartName);
    msgPartName[0] = std::toupper(static_cast<unsigned char>(msgPartName[0]));
    std::string optionFlagName = "b" + msgPartName + "OptionFlag";
    std::ostringstream decodeBody;
    decodeBody << "add" + msgPartName + "Option();\n";
    decodeBody << "return decode(" + param + ", '" + GetMsgLocalTypeUrl(msg) + "') as " + typeName + ";\n";

    decodeFunc->SetBody(decodeBody.str());
}

/**
 * from object:处理map的value类型
 * @param valField
 * @param fromObjectBody
 * @param fieldFullName
 * @param setValue
 */
static void FromObjectWithMapValueType(const FieldDescriptor* valField, std::ostringstream& fromObjectBody,
                                       std::string fieldFullName, std::string& setValue)
{
    switch (valField->type()) {
        case FieldDescriptor::TYPE_MESSAGE: {
            std::string nestedValType = GetMsgFullNameWithNs(valField->message_type(), false);
            fromObjectBody << "    if (typeof value !== 'object') {\n      throw new Error('" + fieldFullName +
                                  ": map value object expected');\n    }\n";
            setValue = nestedValType + ".fromObject(value)";
            break;
        }
        case FieldDescriptor::TYPE_ENUM: {
            fromObjectBody << "    if (" + GetEnumValuesCondition(valField, "value") + ") {\n      throw new Error('" +
                                  fieldFullName + ": map value valid enum code expected');\n    }\n";
            break;
        }
        case FieldDescriptor::TYPE_BYTES: {
            fromObjectBody << "    if (!(value instanceof " + GetUint8ArrayType() + ")) {\n      throw new Error('" +
                                  fieldFullName + ": map value " + GetUint8ArrayType() + " expected');\n    }\n";
            break;
        }
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64: {
            fromObjectBody << "    if (typeof value !== 'number' && typeof value !== 'bigint') {\n      throw "
                                "new Error('" + fieldFullName + ": map value number or bigint expected');\n    }\n";
            break;
        }
        default: {
            std::string valType = MapProtoTypeToArkTS(valField);
            fromObjectBody << "    if (typeof value !== '" + valType + "') {\n      throw new Error('" + fieldFullName +
                                  ": map value " + valType + " expected');\n    }\n";
        }
    }
}

/**
 * from object for map field
 * @param fromObjectBody
 * @param field
 * @param object
 * @param res
 */
void FromObjectWithMapType(std::string messageType, std::ostringstream& fromObjectBody, const FieldDescriptor* field,
                           std::string object, std::string res)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    const Descriptor* entry = field->message_type();
    const FieldDescriptor* keyField = entry->map_key();
    const FieldDescriptor* valField = entry->map_value();

    fromObjectBody << "  if (!(" + object + "['" + name + "'] instanceof " + GetMapType() +
                        ")) {\n    throw new Error('" + fieldFullName + ": " + GetMapType() + " expected');\n  }\n";
    fromObjectBody << "  " + object + "['" + name + "'].forEach((value: " + StringViewToString(ARKTS_TYPE_ESOBJECT) +
                          ", key: " + StringViewToString(ARKTS_TYPE_ESOBJECT) + ") => {\n";
    std::string setValue = "value";
    // 键检查
    std::string keyType = MapProtoScalarTypeToArkTS(keyField);
    if (keyType == (StringViewToString(ARKTS_TYPE_NUMBER) + " | " + StringViewToString(ARKTS_TYPE_BIGINT))) {
        fromObjectBody << "    if (typeof key !== 'number' && typeof key !== 'bigint') {\n      throw new Error('" +
                              fieldFullName + ": map key number or bigint expected');\n    }\n";
    } else {
        fromObjectBody << "    if (typeof key !== '" + keyType + "') {\n      throw new Error('" + fieldFullName +
                            ": map key " + keyType + " expected');\n    }\n";
    }

    // 值检查
    FromObjectWithMapValueType(valField, fromObjectBody, fieldFullName, setValue);
    fromObjectBody << "    " + res + "." + name + ".set(key, " + setValue + ");\n";
    fromObjectBody << "  });\n";
}

/**
 * from object:处理repeated的元素类型
 * @param field
 * @param fromObjectBody
 * @param elementName
 * @param fieldFullName
 * @param setValue
 */
static void FromObjectWithRepeatedEleType(const FieldDescriptor* field, std::ostringstream& fromObjectBody,
                                          std::string elementName, std::string fieldFullName, std::string& setValue)
{
    switch (field->type()) {
        case FieldDescriptor::TYPE_MESSAGE: {
            std::string nestedValType = GetMsgFullNameWithNs(field->message_type(), false);
            fromObjectBody << "    if (typeof " + elementName + " !== 'object') {\n      throw new Error('" +
                                fieldFullName + ": array element object expected');\n    }\n";
            setValue = nestedValType + ".fromObject(" + elementName + ")";
            break;
        }
        case FieldDescriptor::TYPE_ENUM: {
            fromObjectBody << "    if (" + GetEnumValuesCondition(field, elementName) + ") {\n      throw new Error('" +
                                  fieldFullName + ": array element valid enum code expected');\n    }\n";
            break;
        }
        case FieldDescriptor::TYPE_BYTES: {
            fromObjectBody << "    if (!(" + elementName + " instanceof " + GetUint8ArrayType() +
                                  ")) {\n      throw new Error('" + fieldFullName + ": array element " +
                                    GetUint8ArrayType() + " expected');\n    }\n";
            break;
        }
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64: {
            fromObjectBody << "    if (typeof " + elementName + " !== 'number' && typeof " + elementName +
                                  " !== 'bigint') {\n      throw new Error('" + fieldFullName +
                                  ": array element number or bigint expected');\n    }\n";
            break;
        }
        default: {
            std::string valType = MapProtoScalarTypeToArkTS(field);
            fromObjectBody << "    if (typeof " + elementName + " !== '" + valType + "') {\n      throw new Error('" +
                                  fieldFullName + ": array element " + valType + " expected');\n    }\n";
        }
    }
}

/**
 * from object for repeated field
 * @param fromObjectBody
 * @param field
 * @param object
 * @param res
 */
static void FromObjectWithRepeatedType(std::string messageType, std::ostringstream& fromObjectBody,
                                       const FieldDescriptor* field, std::string object, std::string res)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;

    fromObjectBody << "  if (!(" + object + "['" + name + "'] instanceof " + GetArrayType() +
                        ")) {\n    throw new Error('" + fieldFullName + ": " + GetArrayType() + " expected');\n  }\n";
    std::string arrayName = object + "['" + name + "']";
    std::string elementName = arrayName + "[i]";
    fromObjectBody << "  for (let i = 0; i < " + arrayName + ".length; i++) {\n";
    std::string setValue = elementName;
    FromObjectWithRepeatedEleType(field, fromObjectBody, elementName, fieldFullName, setValue);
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
static void FromObjectWithBasicType(std::string messageType, std::ostringstream& fromObjectBody,
                                    const FieldDescriptor* field, std::string object, std::string res)
{
    std::string name = GetConvertName(StringViewToString(field->name()));
    std::string fieldFullName = messageType + "." + name;
    std::string param = object + "['" + name + "']";
    switch (field->type()) {
        case FieldDescriptor::TYPE_MESSAGE: {
            std::string nestedValType = GetMsgFullNameWithNs(field->message_type(), false);
            fromObjectBody << "  if (typeof " + param + " !== 'object') {\n    throw new Error('" + fieldFullName +
                                  ": object expected');\n  }\n";
            fromObjectBody << "  " + res + "." + name + " = " + nestedValType + "." + "fromObject(" + param + ")\n";
            return;
        }
        case FieldDescriptor::TYPE_ENUM: {
            fromObjectBody << "  if (" + GetEnumValuesCondition(field, param) + ") {\n    throw new Error('" +
                                fieldFullName + ": valid enum code expected');\n  }\n";
            break;
        }
        case FieldDescriptor::TYPE_BYTES: {
            fromObjectBody << "  if (!(" + param + " instanceof " + GetUint8ArrayType() +
                                ")) {\n    throw new Error('" + fieldFullName + ": " + GetUint8ArrayType() +
                                " expected');\n  }\n";
            break;
        }
        case FieldDescriptor::TYPE_INT64:
        case FieldDescriptor::TYPE_UINT64:
        case FieldDescriptor::TYPE_SINT64:
        case FieldDescriptor::TYPE_FIXED64:
        case FieldDescriptor::TYPE_SFIXED64: {
            fromObjectBody << "  if (typeof " + param + " !== 'number' && typeof " + param +
                                  " !== 'bigint') {\n    throw new Error('" + fieldFullName +
                                  ": number or bigint expected');\n  }\n";
            break;
        }
        default: {
            std::string valType = MapProtoScalarTypeToArkTS(field);
            fromObjectBody << "  if (typeof " + param + " !== '" + valType + "') {\n    throw new Error('" +
                                fieldFullName + ": " + valType + " expected');\n  }\n";
        }
    }
    fromObjectBody << "  " + res + "." + name + " = " + param + ";\n";
}

/**
 * 从 Record<string, ESObject> 类型转换为指定 messageType
 * @param classNode
 * @param msg
 */
void Generator::GenerateFromObjectMethod(PbClassNode* classNode, const Descriptor* msg) const
{
    const std::string messageType = GetArkTSSafeIdentifier(msg->name());
    std::string inputType = StringViewToString(ARKTS_TYPE_RECORD) + "<" + StringViewToString(ARKTS_TYPE_STRING) + ", " +
                            StringViewToString(ARKTS_TYPE_ESOBJECT) + ">";
    std::string object = "plainObject";
    PbFunNode* fromObjectFunc = classNode->AddMethod("fromObject", messageType, "public static");
    GenerateFromObjectComment(fromObjectFunc, StringViewToString(msg->name()));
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
        if (field->is_required()) {
            std::string fieldFullName = messageType + "." + fieldName;
            fromObjectBody << "} else {\n" << "  throw new Error('" + fieldFullName + ": missing required field');\n"
                                << "}\n";
        } else {
            fromObjectBody << "}\n";
        }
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
    std::string inputParam = "message";
    PbFunNode* toObjectFunc = classNode->AddMethod("toObject", returnType, "public static");
    GenerateToObjectComment(toObjectFunc, StringViewToString(msg->name()));
    toObjectFunc->AddParam(inputParam, messageType, false);

    std::ostringstream toObjectBody;
    std::string param = "res";
    toObjectBody << "let " + param + ": " + returnType + " = {};\n";
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        std::string fieldName = GetConvertName(StringViewToString(field->name()));
        if (field->is_optional() && field->has_presence()) {
            toObjectBody << "if (" + inputParam + "." + ToCamelCase("has_" + fieldName) + "() === true) {\n";
            toObjectBody << "  " + param + "['" + fieldName + "'] = " + inputParam + "." + fieldName + ";\n";
            toObjectBody << "}\n";
        } else {
            toObjectBody << (param + "['" + fieldName + "'] = " + inputParam + "." + fieldName + ";\n");
        }
    }
    toObjectBody << "return " + param + ";\n";

    toObjectFunc->SetBody(toObjectBody.str());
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

    PbFunNode* getTypeUrlFunc =
        classNode->AddMethod("getTypeUrl", StringViewToString(ARKTS_TYPE_STRING), "public static");
    GenerateGetTypeUrlComment(getTypeUrlFunc, StringViewToString(msg->name()));
    getTypeUrlFunc->AddParam(param, StringViewToString(ARKTS_TYPE_STRING), true);

    std::ostringstream getTypeUrlBody;
    getTypeUrlBody << "if (" + param + " === undefined) {\n"
                   << "  " + param + " = 'type.googleapis.com';\n"
                   << "}\n";
    getTypeUrlBody << "return " + param + " + '/" + GetMsgLocalTypeUrl(msg) + "';";
    getTypeUrlFunc->SetBody(getTypeUrlBody.str());
}

/**
 * 生成 oneof 的 getter、setter 方法
 * @param classNode
 * @param oneOf
 * @param oneOfName
 */
static void GenerateOneOfGetAndSetAndHasMethod(PbClassNode* classNode, const OneofDescriptor* oneOf,
                                               std::string oneOfName)
{
    // set/get 方法：每个 set 会清除其他成员并设置 _result
    for (int i = 0; i < oneOf->field_count(); ++i) {
        const FieldDescriptor* field = oneOf->field(i);
        std::string name = GetConvertName(StringViewToString(field->name()));
        std::string type = MapProtoTypeToArkTS(field);
        std::string param = "value";

        // set 方法
        PbFunNode* setFunc = classNode->AddMethod(name, "void", "set");
        GenerateSetterComment(setFunc, StringViewToString(field->name()));
        setFunc->AddParam(param, type + " | undefined", false);
        std::ostringstream setBody;
        setBody << "if (" + param + " === undefined) {\n  this._" << name << " = undefined;\n  return ;\n}\n";
        // 清除其他成员
        for (int j = 0; j < oneOf->field_count(); ++j) {
            if (j == i) {
                continue;
            }
            setBody << "this._" << GetConvertName(StringViewToString(oneOf->field(j)->name())) << " = undefined;\n";
        }
        // 设置当前成员和 result
        if (field->enum_type()) {
            std::string enumValuesCondition = GetEnumValuesCondition(field, "value");
            setBody << "if (value != undefined && " << enumValuesCondition << ") {\n"
                    << "  throw new Error('invalid enum code');\n"
                    << "}\n";
        }
        // 设置当前字段与 result 字段
        setBody << "this._" << name << " = " << param << ";\n";
        setFunc->SetBody(setBody.str());

        // get 方法
        PbFunNode* getFunc = classNode->AddMethod(name, type + " | undefined", "get");
        GenerateGetterComment(getFunc, StringViewToString(field->name()));
        std::ostringstream getBody;
        getBody << "return this._" << name << ";";
        getFunc->SetBody(getBody.str());

        // has 方法
        PbFunNode* hasFunc =
            classNode->AddMethod(ToCamelCase("has_" + name), StringViewToString(ARKTS_TYPE_BOOLEAN), "public");
        GenerateHasComment(hasFunc, StringViewToString(field->name()));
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
        return;
    }

    std::string unionTypes = GetUnionAllTypes(oneOf);
    std::string oneOfName = GetConvertName(StringViewToString(oneOf->name()));

    classNode->AddProperty(StringViewToString(FIELD_PREFIX) + oneOfName, unionTypes + " | undefined", "private", false,
                           "");

    // 成员私有字段
    for (int i = 0; i < oneOf->field_count(); ++i) {
        const FieldDescriptor* field = oneOf->field(i);
        classNode->AddProperty(StringViewToString(FIELD_PREFIX) + GetConvertName(StringViewToString(field->name())),
                               MapProtoTypeToArkTS(field), "private", true, "");
    }

    // set/get/has 方法：每个 set 会清除其他成员并设置 _result
    GenerateOneOfGetAndSetAndHasMethod(classNode, oneOf, oneOfName);

    PbFunNode* resultGetter = classNode->AddMethod(oneOfName, unionTypes + " | undefined", "get");
    GenerateGetterComment(resultGetter, StringViewToString(oneOf->name()));
    std::ostringstream setBody;
    for (int j = 0; j < oneOf->field_count(); ++j) {
        std::string field_name = GetConvertName(StringViewToString(oneOf->field(j)->name()));
        setBody << "if(this._" << field_name << " != undefined) {\nreturn this._" << field_name << ";\n}\n";
    }
    setBody << "return this._" + oneOfName + ";";
    resultGetter->SetBody(setBody.str());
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
    const std::string indent = "        ";  // 与 ArkTS 类属性体内缩进保持一致
    std::ostringstream formatted;

    formatted << "\n" << indent << "'";  // 起始引号
    for (size_t i = 0; i < base64.size(); ++i) {
        formatted << base64[i];
        if ((i + 1) % maxLine == 0 && i + 1 < base64.size()) {
            formatted << "' +\n" << indent << "'";
        }
    }
    formatted << "'";  // 结尾引号和分号
    root->AddProperty("DESC_BASE64", StringViewToString(ARKTS_TYPE_STRING), "let", false, formatted.str());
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
        ArkTSGeneratorError::ThrowFromCode(ERROR_TREE_NODE_ADD);
    }
    GenerateInterfaceComment(interfaceNode, msg);
    for (int i = 0; i < msg->field_count(); ++i) {
        const FieldDescriptor* field = msg->field(i);
        std::string name = GetConvertName(StringViewToString(field->name()));
        std::string type = MapProtoTypeToArkTS(field);

        PbPropertyNode* propertyNode;
        if (field->is_repeated() || field->is_map() || field->is_required()) {
            propertyNode = interfaceNode->AddProperty(name, type, "", false, "");
        } else {
            propertyNode = interfaceNode->AddProperty(name, type + " | undefined", "", true, "");
        }
        GeneratePropertyComment(propertyNode, field);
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
                              std::vector<const FieldDescriptor*>& requiredFields) const
{
    DebugLog("== [Field Generator] Start generating field");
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

using CheckFunc = std::function<void(PbClassNode*, const Descriptor*, std::vector<const FieldDescriptor*>)>;

/**
 * 生成 ArkTS 中的 message 类定义中的可选函数
 * @param classNode
 * @param msg
 * @param requiredFields
 */
void Generator::GenerateMessageOptionalMethod(PbClassNode* classNode, const Descriptor* msg,
                                              std::vector<const FieldDescriptor*> requiredFields) const
{
    if (g_options.generateFuncSet.find(CREATE) != g_options.generateFuncSet.end()) {
        DebugLog("-> [Message Generator] Phase 2-7: Generate create method");
        GenerateCreateMethod(classNode, msg);
    }

    if (g_options.generateFuncSet.find(ENCODE) != g_options.generateFuncSet.end()) {
        DebugLog("-> [Message Generator] Phase 2-8: Generate encode method");
        GenerateEncodeMethod(classNode, msg);
    }

    if (g_options.generateFuncSet.find(DECODE) != g_options.generateFuncSet.end()) {
        DebugLog("-> [Message Generator] Phase 2-9: Generate decode method");
        GenerateDecodeMethod(classNode, msg, requiredFields);
    }

    if (g_options.generateFuncSet.find(FROM_OBJECT) != g_options.generateFuncSet.end()) {
        DebugLog("-> [Message Generator] Phase 2-10: Generate fromObject method");
        GenerateFromObjectMethod(classNode, msg);
    }

    if (g_options.generateFuncSet.find(TO_OBJECT) != g_options.generateFuncSet.end()) {
        DebugLog("-> [Message Generator] Phase 2-11: Generate toObject method");
        GenerateToObjectMethod(classNode, msg);
    }

    if (g_options.generateFuncSet.find(VERIFY) != g_options.generateFuncSet.end()) {
        DebugLog("-> [Message Generator] Phase 2-12: Generate verify method");
        GenerateVerifyMethod(classNode, msg);
    }

    if (g_options.generateFuncSet.find(GET_TYPE_URL) != g_options.generateFuncSet.end()) {
        DebugLog("-> [Message Generator] Phase 2-13: Generate getTypeUrl method");
        GenerateGetTypeUrlMethod(classNode, msg);
    }
}

/**
 * 生成 ArkTS 中的 message 类定义。
 * @param parent
 * @param msg
 */
void Generator::GenerateMessage(PbBaseNodeTree* parent, const Descriptor* msg) const
{
    DebugLog("== [Message Generator] Start generating message");

    DebugLog("-> [Message Generator] Phase 2-1: Generate interface definition");
    GenerateMessageInterface(parent, msg);

    DebugLog("-> [Message Generator] Phase 2-2: Generate class definition");
    PbClassNode* classNode = AddClassSafe(parent, GetArkTSSafeIdentifier(msg->name()), GetInterfaceName(msg->name()));
    if (!classNode) {
        ArkTSGeneratorError::ThrowFromCode(ERROR_TREE_NODE_ADD);
    }
    GenerateClassComment(classNode, msg);

    DebugLog("-> [Message Generator] Phase 2-3: Generate annotation");
    if (g_options.sendable) {
        classNode->AddAnnotation("Sendable");
    }

    DebugLog("-> [Message Generator] Phase 2-4: Generate field declaration");
    std::vector<const FieldDescriptor*> requiredFields;
    GenerateField(classNode, msg, requiredFields);

    DebugLog("-> [Message Generator] Phase 2-5: Generate constructor method");
    GenerateConstructorForMessage(classNode, msg, requiredFields);

    DebugLog("-> [Message Generator] Phase 2-6: Generate required field validation method");
    GenerateCheckRequiredFields(classNode, msg, requiredFields);

    GenerateMessageOptionalMethod(classNode, msg, requiredFields);

    DebugLog("-> [Message Generator] Phase 2-14: Generate nested type");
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
 * 获取当前可执行文件的目录。
 */
static std::string GetExecutableDir()
{
    char path[4096] = {0};
#ifdef _WIN32
    GetModuleFileNameA(NULL, path, sizeof(path));
#elif __APPLE__
    uint32_t size = sizeof(path);
    _NSGetExecutablePath(path, &size);
#elif __linux__
    ssize_t len = readlink("/proc/self/exe", path, sizeof(path) - 1);
    if (len != -1) {
        path[len] = '\0';
    }
#endif
    std::string exePath(path);
    size_t pos = exePath.find_last_of("/\\");
    return (pos != std::string::npos) ? exePath.substr(0, pos) : ".";
}

/**
 * service服务参数结构
 */
struct MethodInfo {
    const char* name;
    const char* inputType;
    const char* outputType;
    int clientStreaming;
    int serverStreaming;
};

typedef char* (*GenerateImportsFunc)();
typedef char* (*GenerateServiceDefinitionFunc)(
    const char* serviceName,
    const char* packageName,
    int methodCount,
    const MethodInfo* methods
);
typedef void (*FreeStringFunc)(char* str);

/**
 * 封装动态库句柄，并调用动态库函数。
 */
class GrpcLibHandle {
private:
    void* handle_;
    FreeStringFunc freeFunc_;
    
public:
    GrpcLibHandle()
        : handle_(nullptr), freeFunc_(nullptr)
    {
        std::string exeDir = GetExecutableDir();
        std::string libPath;
#ifdef _WIN32
        libPath = exeDir + "\\libprotoc_arkts_grpc.dll";
#elif __linux__
        libPath = exeDir + "/libprotoc_arkts_grpc.so";
#elif __APPLE__
        libPath = exeDir + "/libprotoc_arkts_grpc.dylib";
#endif

#ifdef _WIN32
        handle_ = LoadLibraryA(libPath.c_str());
#else
        handle_ = dlopen(libPath.c_str(), RTLD_LAZY);
#endif
        if (!handle_) {
            DebugLog("== [GrpcLibHandle] Failed to load dynamic library");
            return;
        }

        freeFunc_ = GetSymbol<FreeStringFunc>("FreeGeneratedString");
        if (!freeFunc_) {
            DebugLog("== [GrpcLibHandle] FreeGeneratedString function not found");
            Close();
        }
    }
    
    ~GrpcLibHandle()
    {
        Close();
    }
    
    void Close()
    {
        if (handle_) {
#ifdef _WIN32
            FreeLibrary((HMODULE)handle_);
#else
            dlclose(handle_);
#endif
            handle_ = nullptr;
        }
    }
    
    bool IsLoaded() const
    {
        return handle_ != nullptr && freeFunc_ != nullptr;
    }
    
    template<typename FuncType>
    FuncType GetSymbol(const char* name)
    {
        if (!handle_) {
            return nullptr;
        }
#ifdef _WIN32
        return reinterpret_cast<FuncType>(GetProcAddress(static_cast<HMODULE>(handle_), name));
#else
        return reinterpret_cast<FuncType>(dlsym(handle_, name));
#endif
    }
    
    FreeStringFunc GetFreeFunc() const
    {
        return freeFunc_;
    }
};

/**
 * 根据动态库导入 grpc 相关依赖。
 */
static std::string CallGenerateImportsFromLib()
{
    GrpcLibHandle libHandle;
    if (!libHandle.IsLoaded()) {
        return "";
    }
    
    GenerateImportsFunc generateFunc = libHandle.GetSymbol<GenerateImportsFunc>("GenerateImports");
    if (!generateFunc) {
        DebugLog("== [CallGenerateImportsFromLib] GenerateImports function not found");
        return "";
    }
    
    char* result = generateFunc();
    std::string importsCode;
    if (result) {
        importsCode = std::string(result);
        libHandle.GetFreeFunc()(result);
        DebugLog("== [CallGenerateImportsFromLib] Successfully generated import code from dynamic library");
    }
    
    return importsCode;
}

/**
 * 构造grpc动态库参数
 * @param service
 * @param methods
 * @param methodNames
 * @param outputTypes
 * @param inputTypes
 * @param outputTypes
 */
static void PrepareMethodInfos(const ServiceDescriptor* service,
                               std::vector<MethodInfo>& methods,
                               std::vector<std::string>& methodNames,
                               std::vector<std::string>& inputTypes,
                               std::vector<std::string>& outputTypes)
{
    int methodCount = service->method_count();
    methods.reserve(methodCount);
    methodNames.reserve(methodCount);
    inputTypes.reserve(methodCount);
    outputTypes.reserve(methodCount);
    
    for (int i = 0; i < methodCount; ++i) {
        const MethodDescriptor* method = service->method(i);
        methodNames.push_back(StringViewToString(method->name()));
        inputTypes.push_back(GetMsgFullNameWithNs(method->input_type(), false));
        outputTypes.push_back(GetMsgFullNameWithNs(method->output_type(), false));
        
        MethodInfo info;
        info.name = methodNames[i].c_str();
        info.inputType = inputTypes[i].c_str();
        info.outputType = outputTypes[i].c_str();
        info.clientStreaming = method->client_streaming();
        info.serverStreaming = method->server_streaming();
        methods.push_back(info);
    }
}

/**
 * 根据动态库生成grpc服务定义
 * @param service
 * @return
 */
static std::string CallGenerateServiceDefinitionFromLib(const ServiceDescriptor* service)
{
    GrpcLibHandle libHandle;
    if (!libHandle.IsLoaded()) {
        return "";
    }
    
    GenerateServiceDefinitionFunc generateFunc =
        libHandle.GetSymbol<GenerateServiceDefinitionFunc>("GenerateServiceDefinition");
    if (!generateFunc) {
        DebugLog("== [CallGenerateServiceDefinitionFromLib] GenerateServiceDefinition function not found");
        return "";
    }
    
    std::string serviceName = StringViewToString(service->name());
    std::string packageName = StringViewToString(service->file()->package());
    
    std::vector<MethodInfo> methods;
    std::vector<std::string> methodNames;
    std::vector<std::string> inputTypes;
    std::vector<std::string> outputTypes;
    PrepareMethodInfos(service, methods, methodNames, inputTypes, outputTypes);
    
    char* result = generateFunc(
        serviceName.c_str(),
        packageName.c_str(),
        static_cast<int>(methods.size()),
        methods.data()
    );
    
    std::string serviceCode;
    if (result) {
        serviceCode = std::string(result);
        libHandle.GetFreeFunc()(result);
        DebugLog("== [CallGenerateServiceDefinitionFromLib] Successfully generated gRPC Service code");
    } else {
        DebugLog("== [CallGenerateServiceDefinitionFromLib] Failed to generate from dynamic library");
    }
    
    return serviceCode;
}

/**
 * 生成 ArkTS 中的 service 接口定义。
 * @param parent
 * @param service
 */
void Generator::GenerateService(PbBaseNodeTree* parent, const ServiceDescriptor* service) const
{
    std::string serviceCode = CallGenerateServiceDefinitionFromLib(service);
    if (!serviceCode.empty()) {
        parent->AddText(serviceCode);
        DebugLog("== [GenerateService] Using gRPC Service Definition code generated from dynamic library");
    } else {
        DebugLog("== [GenerateService] Dynamic library generation failed, using local logic");
        PbInterfaceNode* interfaceNode = AddInterfaceSafe(parent, GetArkTSSafeIdentifier(service->name()), false);
        if (!interfaceNode) {
            ArkTSGeneratorError::ThrowFromCode(ERROR_TREE_NODE_ADD);
        }
        GenerateServiceComment(interfaceNode, StringViewToString(service->name()));
        for (int i = 0; i < service->method_count(); ++i) {
            const MethodDescriptor* method = service->method(i);
            std::string reqType =
                GetMsgFullNameWithNs(reinterpret_cast<const Descriptor*>(method->input_type()), true);
            std::string callBackType =
                "(error: Error | null, response?: " +
                GetMsgFullNameWithNs(reinterpret_cast<const Descriptor*>(method->output_type()), true) +
                ") => void";
            std::string resType =
                GetMsgFullNameWithNs(reinterpret_cast<const Descriptor*>(method->output_type()), true);
            PbFunNode* callBackFunc = interfaceNode->AddMethod(StringViewToString(method->name()), "void", "");
            callBackFunc->AddParam("request", reqType, false);
            callBackFunc->AddParam("callback", callBackType, false);
            PbFunNode* promiseFunc =
                interfaceNode->AddMethod(StringViewToString(method->name()), "Promise<" + resType + ">", "");
            promiseFunc->AddParam("request", reqType, false);
        }
        if (service->method_count() != 0) {
            parent->AddText("");
        }
    }
}

/**
 * 生成指定文件中的所有 service 接口。
 * @param parent
 * @param file
 */
void Generator::GenerateAllServices(PbBaseNodeTree* parent, const FileDescriptor* file) const
{
    for (int i = 0; i < file->service_count(); ++i) {
        GenerateService(parent, file->service(i));
    }
    if (file->service_count() != 0) {
        parent->AddText("");
    }
}

/**
 * 生成proto文件描述符的全局注册逻辑
 * @param root
 * @param file
 */
void Generator::GenerateDescriptorRegister(PbFileNode* root, const FileDescriptor* file) const
{
    root->AddProperty("addFileDescriptorSuccess", StringViewToString(ARKTS_TYPE_BOOLEAN), "let", false, "false");
    GenerateDesc(root, file);
    root->AddText("if (!addFileDescriptorSuccess) {");
    root->AddText("  addFileDescriptorSuccess = addFileDescriptor(DESC_BASE64);");
    root->AddText("}\n");
}

/**
 * Generate part function name string
 * @param msg
 */
std::string Generator::GenerateMsgPartNameStr(const Descriptor* msg) const
{
    std::string msgPartName = GetMsgFullNameWithNs(msg, false);
    msgPartName.erase(std::remove(msgPartName.begin(), msgPartName.end(), '.'), msgPartName.end());
    msgPartName = ToCamelCase(msgPartName);
    msgPartName[0] = std::toupper(static_cast<unsigned char>(msgPartName[0]));
    return msgPartName;
}

/**
 * Generate function call string
 * @param msg
 * @param msgVec
 */
std::string Generator::GenerateFunCallStr(const Descriptor* msg, std::vector<std::string> &msgVec) const
{
    std::string msgPartName = GenerateMsgPartNameStr(msg);
    if (std::find(msgVec.begin(), msgVec.end(), msgPartName) != msgVec.end()) {
        return "";
    }
    msgVec.push_back(msgPartName);
    std::string funCallStr = "\n  add" + msgPartName + "Option();";
    return funCallStr;
}

/**
 * Insert import data of option
 * @param msg
 * @param partValue
 * @param newImportInfo
 */
void Generator::InsertOptionImporData(std::string key,
                                      std::string partValue,
                                      std::map<std::string, std::vector<std::string>>& newImportInfo) const
{
    auto it = newImportInfo.find(key);
    if (it != newImportInfo.end()) {
        std::vector<std::string> &importVec = it->second;
        auto itVec = find(importVec.begin(), importVec.end(), partValue);
        if (itVec == importVec.end()) {
            importVec.push_back(partValue);
        }
    } else {
        std::vector<std::string> importVec;
        importVec.push_back(partValue);
        newImportInfo.insert(std::make_pair(key, importVec));
    }
}

/**
 * Insert message import data of option
 * @param root
 * @param file
 * @param msg
 * @param newImportInfo
 * @param isAddImport
 */
void Generator::AddSubMessageOptionImport(PbFileNode* root,
                                          const FileDescriptor* file,
                                          const Descriptor* msg,
                                          std::map<std::string, std::vector<std::string>>& newImportInfo,
                                          bool isAddImport) const
{
    if (!isAddImport) {
        return;
    }
    if (file->dependency_count() == 0) {
        return;
    }
    std::string msgPartName = GetMsgFullNameWithNs(msg, false);
    for (int i = 0; i < file->dependency_count(); ++i) {
        const FileDescriptor* dep = file->dependency(i);
        if (dep == nullptr) {
            continue;
        }
        auto allMessages = CollectAllMessages(dep);
        for (const Descriptor* depMsg : allMessages) {
            std::string depMsgPartName = GetMsgFullNameWithNs(depMsg, false);
            if (msgPartName == depMsgPartName) {
                // add import
                std::string msgFunName = GenerateMsgPartNameStr(depMsg);
                std::string funCallStr = "add" + msgFunName + "Option";
                std::string depFile = StripProtoSuffix(dep->name());
                InsertOptionImporData(depFile, funCallStr, newImportInfo);
                return;
            }
        }
    }
}

/**
 * Generate add sub message option call
 * @param root
 * @param file
 * @param field
 * @param msgVec
 * @param newImportInfo
 * @param isAddImport
 */
std::string Generator::AddSubMessageOptionCall(PbFileNode* root,
                                               const FileDescriptor* file,
                                               const FieldDescriptor* field,
                                               std::vector<std::string> &msgVec,
                                               std::map<std::string, std::vector<std::string>>& newImportInfo,
                                               bool isAddImport) const
{
    std::string subFunCallStr = "";
    std::string subSubFunCallStr = "";
    std::string funCallStr = "";

    if (field->type() == FieldDescriptor::TYPE_MESSAGE) {
        funCallStr = GenerateFunCallStr(field->message_type(), msgVec);
        if (funCallStr != "") {
            subFunCallStr += funCallStr;
            subSubFunCallStr = GenerateSubMessageOptionCall(root, file, field->message_type(),
                                                            msgVec, newImportInfo, false);
            subFunCallStr += subSubFunCallStr;
            AddSubMessageOptionImport(root, file, field->message_type(), newImportInfo, isAddImport);
        }
    }
    return subFunCallStr;
}

/**
 * Generate submessage option call
 * @param root
 * @param file
 * @param msg
 * @param msgVec
 * @param newImportInfo
 * @param isAddImport
 */
std::string Generator::GenerateSubMessageOptionCall(PbFileNode* root,
                                                    const FileDescriptor* file,
                                                    const Descriptor* msg,
                                                    std::vector<std::string> &msgVec,
                                                    std::map<std::string, std::vector<std::string>>& newImportInfo,
                                                    bool isAddImport) const
{
    std::string subFunCallStr = "";
    std::string subSubFunCallStr = "";
    std::string funCallStr = "";
    for (int j = 0; j < msg->field_count(); ++j) {
        const FieldDescriptor* field = msg->field(j);
        if (field->is_map()) {
            const Descriptor* entry = field->message_type();
            const FieldDescriptor* keyField = entry->map_key();
            const FieldDescriptor* valField = entry->map_value();
            funCallStr = AddSubMessageOptionCall(root, file, keyField,
                                                 msgVec, newImportInfo, isAddImport);
            if  (funCallStr != "") {
                subFunCallStr += funCallStr;
            }
            funCallStr = AddSubMessageOptionCall(root, file, valField,
                                                 msgVec, newImportInfo, isAddImport);
            if  (funCallStr != "") {
                subFunCallStr += funCallStr;
            }
        } else if (field->type() == FieldDescriptor::TYPE_MESSAGE) {
            funCallStr = GenerateFunCallStr(field->message_type(), msgVec);
            if (funCallStr == "") {
                continue;
            }
            if (isAddImport) {
                subFunCallStr += funCallStr;
            }
            GenerateSubMessageOptionCall(root, file, field->message_type(), msgVec, newImportInfo, false);
            AddSubMessageOptionImport(root, file, field->message_type(), newImportInfo, isAddImport);
        }
    }
    return subFunCallStr;
}

/**
 * Add new import data of option to file.
 * @param root
 * @param newImportInfo
 */
void Generator::AddNewImportToFile(PbFileNode* root,
                                   std::map<std::string, std::vector<std::string>>& newImportInfo) const
{
    for (const auto& importData : newImportInfo) {
        std::string importInterfaceStr = "";
        const std::vector<std::string> &importVec = importData.second;
        for (size_t i = 0; i < importVec.size(); i++) {
            if (i == 0) { // 2表示下标为奇数时,需要增加链接符
                importInterfaceStr += importVec[i];
            } else {
                importInterfaceStr += + ", " + importVec[i];
            }
        }
        std::string importDataStr;
        if (importData.first == "google/protobuf/any") {
            continue;
        }
        std::string prefix = GetRelativePrefix(root->GetNodeName());
        importDataStr = prefix + importDataStr + importData.first;
        root->AddImport(importInterfaceStr, importDataStr);
    }
}

/**
* Calculate the relative path prefix.
* @param rootName
*/
std::string Generator::GetRelativePrefix(const std::string& rootName) const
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

/**
 * 生成ArkTS代码生成选项的全局注册逻辑
 * @param root
 * @param file
 */
void Generator::GenerateFileOptionRegister(PbFileNode* root, const FileDescriptor* file) const
{
    if (file->message_type_count() > 0) {
        std::map<std::string, std::vector<std::string>> newImportInfo;
        auto allMessages = CollectAllMessages(file);
        std::string sendable = g_options.sendable ? "true" : "false";
        std::string namePattern = std::to_string(GeneratorOptions::DefaultPattern);
        for (const Descriptor* msg : allMessages) {
            if (msg->options().map_entry()) {
                continue;  // 跳过 map_entry
            }
            std::string msgPartName = GetMsgFullNameWithNs(msg, false);
            msgPartName.erase(std::remove(msgPartName.begin(), msgPartName.end(), '.'), msgPartName.end());
            msgPartName = ToCamelCase(msgPartName);
            msgPartName[0] = std::toupper(static_cast<unsigned char>(msgPartName[0]));
            std::string optionFlagName = "b" + msgPartName + "OptionFlag";
            root->AddText("let " + optionFlagName + ": boolean = " + "false;");
            root->AddText("export function add" + msgPartName + "Option() {");
            root->AddText("  if(" + optionFlagName + ") {");
            root->AddText("    return;");
            root->AddText("  }\n");
            std::string typeUrl = GetMsgLocalTypeUrl(msg);
            root->AddText(
                "  addMapData("
                "'" +
                typeUrl +
                "', () => {\n"
                "    return new " +
                GetMsgFullNameWithNs(msg, false) +
                "();\n"
                "  });\n");
            std::vector<std::string> nameArray;
            std::vector<std::string> aliasArray;
            GenerateMsgFieldNameAndAliasArray(msg, nameArray, aliasArray);
            std::vector<std::string> msgVec;
            msgVec.push_back(msgPartName);
            root->AddText("  let option = new MessageOption(\n"
                       "    '" + typeUrl + "',\n"
                       "    () => {\n"
                       "      return new " + GetMsgFullNameWithNs(msg, false) + "();\n"
                       "    },\n"
                       "    new GeneratorOption(\n      " + sendable + ",\n      " +
                       ConvertStringArrayToString(nameArray) + ",\n      " +
                       ConvertStringArrayToString(aliasArray) + "\n    )\n  );\n" +
                       "  " + optionFlagName + " = addFileOption([option]);" +
                       GenerateSubMessageOptionCall(root, file, msg, msgVec, newImportInfo, true));
            root->AddText("}\n");
        }
        AddNewImportToFile(root, newImportInfo);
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
    DebugLog("== [File Generator] Start generating file");

    // imports
    DebugLog("-> [File Generator] Phase 1-1: Generate import node");

    // gRPC imports (should be at file level, not inside namespace)
    if (file->service_count() > 0) {
        std::string importsCode = CallGenerateImportsFromLib();
        if (!importsCode.empty()) {
            root->AddText(importsCode);
            DebugLog("== [GenerateFileContent] Using gRPC import code generated from dynamic library");
        }
    }

    GenerateImports(root, file);

    DebugLog("-> [File Generator] Phase 1-2: Generate DESC global code");
    GenerateDescriptorRegister(root, file);

    DebugLog("-> [File Generator] Phase 1-3: Generate FileOption global code");
    GenerateFileOptionRegister(root, file);

    // package namespaces
    DebugLog("-> [File Generator] Phase 1-4: Generate package namespace");
    auto namespaceList = GeneratePackageNamespace(root, file);
    PbBaseNodeTree* targetNamespaceNode = root;
    if (!namespaceList.empty()) {
        targetNamespaceNode = namespaceList.back();
    }

    // file-level enums
    DebugLog("-> [File Generator] Phase 1-5: Generate file-level enum definitions");
    GenerateFileLevelEnums(targetNamespaceNode, file);

    // messages
    DebugLog("-> [File Generator] Phase 1-6: Generate all message definitions");
    GenerateAllMessages(targetNamespaceNode, file);

    DebugLog("-> [File Generator] Phase 1-7: Generate service definitions");
    GenerateAllServices(targetNamespaceNode, file);

    DebugLog("-> [File Generator] Phase 1-8: File generation completed");
    return root->GetTreeNodeStr();
}


/**
 * Generate option file.
 * @return
 */
void Generator::GenerateOptionFile(GeneratorContext* context) const
{
    Log("Generating file: OptionInfo");  // 记录日志
    try {
        std::string outputFilename = GetArkTSOutputFileName("OptionInfo");
        // 使用RAII确保资源自动释放，即使发生异常
        std::unique_ptr<google::protobuf::io::ZeroCopyOutputStream> out(context->Open(outputFilename));
        if (!out) {
            std::string err =
                "Error " + std::to_string(ERROR_UNKNOWN) + ": Failed to open option file: " + outputFilename;
            DebugLog("Error: " + err);
            ArkTSGeneratorError::ThrowFromCode(ERROR_UNKNOWN, "Failed to open option file: " + outputFilename);
        }
        io::Printer printer(out.get(), '$');

        std::string content =
            "/** Generator option information. **/\n"
            "export class GeneratorOption {\n"
            "  sendable: boolean;\n  name: Array<string>;\n  alias: Array<string>;\n\n  /**\n"
            "  * Constructs a new generator option object.\n"
            "  * @param [boolean] sendable to set\n  * @param [Array<string>] name array to set\n"
            "  * @param [Array<string>] alias array to set\n  */\n"
            "  constructor(sendable: boolean, name: Array<string>, alias: Array<string>) {\n"
            "    this.sendable = sendable;\n    this.name = name;\n    this.alias = alias;\n"
            "  }\n}\n\n"
            "/** Message option information. **/\n"
            "export class MessageOption {\n"
            "  typeUrl: string;\n  createInstanceFunc: () => ESObject;\n  option: GeneratorOption;\n\n  /**\n"
            "  * Constructs a new message option object.\n"
            "  * @param [string] type url to set\n  * @param [function] function to set\n"
            "  * @param [GeneratorOption] generator option to set\n  */\n"
            "  constructor(typeUrl: string, createInstanceFunc: () => ESObject, option: GeneratorOption) {\n"
            "    this.typeUrl = typeUrl;\n    this.createInstanceFunc = createInstanceFunc;\n"
            "    this.option = option;\n  }\n}\n";
        printer.Print(content);
        DebugLog("generate option file success\n");
    } catch (const ArkTSGeneratorError& e) {
        throw;
    } catch (const std::exception& e) {
        std::string err = "Error " + std::to_string(ERROR_STD_EXCEPTION) + ": " + e.what() + ", " +
                          g_error_code_message.at(ERROR_STD_EXCEPTION);
        DebugLog("Exception caught: " + err);
        ArkTSGeneratorError::ThrowFromCode(ERROR_STD_EXCEPTION,
                                           "Failed to generate option file: " + std::string(e.what()));
    } catch (...) {
        std::string err = "Error " + std::to_string(ERROR_UNKNOWN) + g_error_code_message.at(ERROR_UNKNOWN);
        DebugLog("Exception caught: generate option file error.");
        ArkTSGeneratorError::ThrowFromCode(ERROR_UNKNOWN, "Failed to generate option file: Unknown error");
    }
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
        if (outputFilename == "any.ets") {
            outputFilename = "google/protobuf/" + outputFilename;
        }
        // 使用RAII确保资源自动释放，即使发生异常
        std::unique_ptr<google::protobuf::io::ZeroCopyOutputStream> out(context->Open(outputFilename));
        if (!out) {
            std::string err =
                "Error " + std::to_string(ERROR_UNKNOWN) + ": Failed to open output file: " + outputFilename;
            DebugLog("Error: " + err);
            return err;
        }
        io::Printer printer(out.get(), '$');

        PbFileNode root(StripProtoSuffix(file->name()));

        std::string content = GenerateFileContent(&root, file);
        printer.Print(content);

        DebugLog("\n[PB Tree Node Structure]\n" + root.GetTreeStructure());
        return "";
    } catch (const ArkTSGeneratorError& e) {
        // 捕获自定义异常
        std::string err = "Error " + std::to_string(e.Code()) + ": " + e.Message();
        DebugLog("Exception caught: " + err);
        return err;
    } catch (const std::exception& e) {
        std::string err = "Error " + std::to_string(ERROR_STD_EXCEPTION) + ": " + e.what() + ", " +
                          g_error_code_message.at(ERROR_STD_EXCEPTION);
        DebugLog("Exception caught: " + err);
        return err;
    } catch (...) {
        std::string err = "Error " + std::to_string(ERROR_UNKNOWN) + g_error_code_message.at(ERROR_UNKNOWN);
        DebugLog("Exception caught: " + err);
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
    try {
        std::vector<std::pair<std::string, std::string>> optionPairs;
        ParseGeneratorParameter(parameter, &optionPairs);
        if (!g_options.ParseFromOptions(optionPairs, error)) {
            return false;
        }
        GenerateOptionFile(context);
        auto [filename, errMsg] = GenerateFilesInDepOrder(files, context);
        if (!errMsg.empty()) {
            if (error) {
                *error = "File: " + filename + ", " + errMsg;
            }
            return false;
        }
        return true;
    } catch (const ArkTSGeneratorError& e) {
        // 捕获自定义异常并返回错误信息
        if (error) {
            *error = "Error " + std::to_string(e.Code()) + ": " + e.Message();
        }
        DebugLog("Exception caught in GenerateAll: " + std::to_string(e.Code()) + ": " + e.Message());
        return false;
    } catch (const std::exception& e) {
        // 捕获标准异常并返回错误信息
        if (error) {
            *error = "Error " + std::to_string(ERROR_STD_EXCEPTION) + ": " + e.what() + ", " +
                     g_error_code_message.at(ERROR_STD_EXCEPTION);
        }
        DebugLog("Standard exception caught in GenerateAll: " + std::string(e.what()));
        return false;
    } catch (...) {
        // 捕获未知异常并返回错误信息
        if (error) {
            *error = "Error " + std::to_string(ERROR_UNKNOWN) + g_error_code_message.at(ERROR_UNKNOWN);
        }
        DebugLog("Unknown exception caught in GenerateAll");
        return false;
    }
}

}  // namespace arkts
}  // namespace compiler
}  // namespace protobuf
}  // namespace google

int main(int argc, char** argv)
{
    // 记录程序启动日志
    google::protobuf::compiler::arkts::Log("protoc-gen-ArkTS started.");

    std::unique_ptr<google::protobuf::compiler::CodeGenerator> generator(
        new google::protobuf::compiler::arkts::Generator());
    return google::protobuf::compiler::PluginMain(argc, argv, generator.get());
}