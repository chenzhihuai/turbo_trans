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

#ifndef TURBO_TRANS_ARKTS_GENERATOR_H
#define TURBO_TRANS_ARKTS_GENERATOR_H

#include <google/protobuf/compiler/code_generator.h>
#include <google/protobuf/compiler/scc.h>

#include <set>
#include <string>

#include "arkts_generator_error.h"
#include "arkts_generator_logger.h"
#include "arkts_generator_node.h"
#include "arkts_generator_options.h"

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

// CodeGenerator implementation which generates a JavaScript source file and
// header.  If you create your own protocol compiler binary and you want it to
// support JavaScript output, you can do so by registering an instance of this
// CodeGenerator with the CommandLineInterface in your main() function.
class Generator : public CodeGenerator {
public:
    Generator() {}
    virtual ~Generator() {}

    Generator(const Generator&) = delete;

    Generator& operator=(const Generator&) = delete;

    bool Generate(const FileDescriptor* file, const std::string& parameter, GeneratorContext* context,
                  std::string* error) const override
    {
        *error = "Unimplemented Generate() method. Call GenerateAll() instead.";
        return false;
    }

    bool HasGenerateAll() const override { return true; }

    /**
     * 生成所有 ArkTS 源文件的入口函数。
     * @param files
     * @param parameter
     * @param context
     * @param error
     * @return
     */
    bool GenerateAll(const std::vector<const FileDescriptor*>& files, const std::string& parameter,
                     GeneratorContext* context, std::string* error) const override;

    uint64_t GetSupportedFeatures() const override { return FEATURE_PROTO3_OPTIONAL | FEATURE_SUPPORTS_EDITIONS; }
    Edition GetMinimumEdition() const override { return Edition::EDITION_PROTO2; }
    Edition GetMaximumEdition() const override { return Edition::EDITION_2023; }

private:
    /**
     * 按依赖顺序生成所有 ArkTS 源文件。
     * @param files
     * @param context
     * @return
     */
    std::pair<std::string, std::string> GenerateFilesInDepOrder(const std::vector<const FileDescriptor*>& files,
                                                                GeneratorContext* context) const;

    /**
     * 递归生成指定文件及其所有依赖文件的 ArkTS 源文件。
     * @param file
     * @param context
     * @param all_files
     * @param generated
     * @return
     */
    std::pair<std::string, std::string> GenerateFileAndDeps(const FileDescriptor* file, GeneratorContext* context,
                                                            std::set<const FileDescriptor*>* all_files,
                                                            std::set<const FileDescriptor*>* generated) const;

    /**
     * 生成单个 proto 文件对应的 ArkTS 源文件。
     * @param file
     * @param context
     * @return
     */
    std::string GenerateSingleFile(const FileDescriptor* file, GeneratorContext* context) const;

    /**
     * 生成单个 proto 文件的完整 ArkTS 输出内容。
     * @param root
     * @param file
     * @return
     */
    std::string GenerateFileContent(PbFileNode* root, const FileDescriptor* file) const;

    /**
     * 生成外部 imports（包括 collections 与依赖文件 imports）
     * @param root
     * @param file
     */
    void GenerateImports(PbFileNode* root, const FileDescriptor* file) const;

    /**
     * 生成proto文件描述符的全局注册逻辑。
     * @param root
     * @param file
     */
    void GenerateDescriptorRegister(PbFileNode* root, const FileDescriptor* file) const;

    /**
     * 生成ArkTS代码生成选项的全局注册逻辑。
     * @param root
     * @param file
     */
    void GenerateFileOptionRegister(PbFileNode* root, const FileDescriptor* file) const;

    /**
     * 根据 proto 文件的 package 信息，生成对应的命名空间节点树（namespace tree）。
     * @param root
     * @param file
     * @return
     */
    std::vector<PbNsNode*> GeneratePackageNamespace(PbFileNode* root, const FileDescriptor* file) const;

    /**
     * 遍历当前文件中的所有枚举类型，为每个枚举调用 GenerateEnumDefinition，输出对应的 ArkTS 枚举声明。
     * @param parent
     * @param file
     */
    void GenerateFileLevelEnums(PbBaseNodeTree* parent, const FileDescriptor* file) const;

    /**
     * 根据 protobuf 的枚举描述（EnumDescriptor），输出对应的 ArkTS 枚举声明
     * @param parent
     * @param enm
     */
    void GenerateEnumDefinition(PbBaseNodeTree* parent, const EnumDescriptor* enm) const;

    /**
     * 生成指定文件中的所有 service 接口。
     * @param parent
     * @param file
     */
    void GenerateAllServices(PbBaseNodeTree* parent, const FileDescriptor* file) const;

    /**
     * 生成 ArkTS 中的 service 接口定义。
     * @param parent
     * @param service
     */
    void GenerateService(PbBaseNodeTree* parent, const ServiceDescriptor* service) const;

    /**
     * 生成指定文件中的所有 message 类。
     * @param parent
     * @param file
     */
    void GenerateAllMessages(PbBaseNodeTree* parent, const FileDescriptor* file) const;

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
    void GenerateMessageInterface(PbBaseNodeTree* parent, const Descriptor* msg) const;

    /**
     * 生成 ArkTS 中的 message 类定义中的可选函数
     * @param classNode
     * @param msg
     * @param requiredFields
     */
    void GenerateMessageOptionalMethod(PbClassNode* classNode, const Descriptor* msg,
                                       std::vector<const FieldDescriptor*> requiredFields) const;

    /**
     * 生成 ArkTS 中的 message 类定义。
     * @param parent
     * @param msg
     */
    void GenerateMessage(PbBaseNodeTree* parent, const Descriptor* msg) const;

    /**
     * 处理 message 中的 field
     * @param classNode
     * @param msg
     * @param requiredFields
     */
    void GenerateField(PbClassNode* classNode, const Descriptor* msg,
                       std::vector<const FieldDescriptor*>& requiredFields) const;

    /**
     * Get file head information
     * @param
     * @return file head information
     */
    std::string GetFileHeadInfo() const;

    /**
     * option file generate
     * @param context
     */
    void GenerateOptionFile(GeneratorContext* context) const;

    /**
     * Generate add sub message option call
     * @param root
     * @param file
     * @param field
     * @param msgVec
     * @param newImportInfo
     * @param isAddImport
     */
    std::string AddSubMessageOptionCall(PbFileNode* root,
                                        const FileDescriptor* file,
                                        const FieldDescriptor* field,
                                        std::vector<std::string> &msgVec,
                                        std::map<std::string, std::vector<std::string>>& newImportInfo,
                                        bool isAddImport) const;

    /**
     * Generate Generate Function Call String
     * @param msg
     * @param msgVec
     */
    std::string GenerateFunCallStr(const Descriptor* msg, std::vector<std::string>& msgVec) const;

    /**
     * Generate submessage option call
     * @param root
     * @param file
     * @param msg
     * @param msgVec
     * @param isAddImport
     */
    std::string GenerateSubMessageOptionCall(PbFileNode* root,
                                            const FileDescriptor* file,
                                            const Descriptor* msg,
                                            std::vector<std::string> &msgVec,
                                            std::map<std::string, std::vector<std::string>>& newImportInfo,
                                            bool isAddImport) const;

    /**
     * Add option file import path.
     * @param root
     * @param file
     */
    void AddImportOptionPath(PbFileNode* root, const FileDescriptor* file) const;

    /**
     * Add new import data of option to file.
     * @param root
     * @param newImportInfo
     */
    void AddNewImportToFile(PbFileNode* root,
                                   std::map<std::string, std::vector<std::string>>& newImportInfo) const;
    
    /**
     * Calculate the relative path prefix.
     * @param rootName
    */
    std::string GetRelativePrefix(const std::string& rootName) const;

    /**
     * Insert import data of option
     * @param msg
     * @param partValue
     * @param newImportInfo
     */
    void InsertOptionImporData(std::string key,
                                      std::string partValue,
                                      std::map<std::string, std::vector<std::string>>& newImportInfo) const;

    /**
     * Generate part function name string
     * @param msg
     */
    std::string GenerateMsgPartNameStr(const Descriptor* msg) const;

    /**
     * Insert message import data of option
     * @param root
     * @param file
     * @param msg
     * @param newImportInfo
     * @param isAddImport
     */
    void AddSubMessageOptionImport(PbFileNode* root,
                                          const FileDescriptor* file,
                                          const Descriptor* msg,
                                          std::map<std::string, std::vector<std::string>>& newImportInfo,
                                          bool isAddImport) const;
    /**
     * 根据字段类型（map、enum、repeated、required、optional）分别调用对应生成逻辑，输出成员变量及其默认值、访问器等定义。
     * @param classNode
     * @param field
     */
    void GenerateFieldDeclaration(PbClassNode* classNode, const FieldDescriptor* field) const;

    /**
     * 生成 repeated 类型字段的 ArkTS 成员定义代码。
     * @param classNode
     * @param field
     */
    void GenerateRepeatedField(PbClassNode* classNode, const FieldDescriptor* field) const;

    /**
     * 生成 optional 类型字段的 ArkTS 成员定义代码。
     * @param classNode
     * @param field
     */
    void GenerateOptionalField(PbClassNode* classNode, const FieldDescriptor* field) const;

    /**
     * 生成 map 类型字段的 ArkTS 成员定义代码。
     * @param classNode
     * @param field
     */
    void GenerateMapField(PbClassNode* classNode, const FieldDescriptor* field) const;

    /**
     * 构造函数生成
     * @param classNode
     * @param msg
     * @param requiredFields
     */
    void GenerateConstructorForMessage(PbClassNode* classNode, const Descriptor* msg,
                                       const std::vector<const FieldDescriptor*>& requiredFields) const;

    /**
     * 生成 ArkTS 端的必填字段检查方法。该方法会在运行时验证指定对象中所有 required 字段是否已定义。
     * @param classNode
     * @param msg
     * @param requiredFields
     */
    void GenerateCheckRequiredFields(PbClassNode* classNode, const Descriptor* msg,
                                     const std::vector<const FieldDescriptor*>& requiredFields) const;

    /**
     * 该方法用于根据可选的属性对象创建并返回当前 message 类型的实例。
     * @param classNode
     * @param msg
     */
    void GenerateCreateMethod(PbClassNode* classNode, const Descriptor* msg) const;

    /**
     * 生成 ArkTS 端的 encode 静态方法。该方法用于将指定的 message 实例编码为 ArrayBuffer。
     * @param classNode
     * @param msg
     */
    void GenerateEncodeMethod(PbClassNode* classNode, const Descriptor* msg) const;

    /**
     * 生成 decode 方法，用于解析对象。
     * @param classNode
     * @param msg
     * @param requiredFields
     */
    void GenerateDecodeMethod(PbClassNode* classNode, const Descriptor* msg,
                              const std::vector<const FieldDescriptor*>& requiredFields) const;

    /**
     * 从 Record<string, ESObject> 类型转换为指定 messageType
     * @param classNode
     * @param msg
     */
    void GenerateFromObjectMethod(PbClassNode* classNode, const Descriptor* msg) const;

    /**
     * 将指定 messageType 转换为 Record<string, ESObject> 类型
     * @param classNode
     * @param msg
     */
    void GenerateToObjectMethod(PbClassNode* classNode, const Descriptor* msg) const;

    /**
     * 将当前消息对象转换为 Record<string, ESObject> 类型，可带选项
     * @param classNode
     * @param msg
     */
    void GenerateToJSONMethod(PbClassNode* classNode, const Descriptor* msg) const;

    /**
     * 为消息类型生成 `getTypeUrl` 方法，返回该消息类型的标准类型 URL。
     * 如果消息包含嵌套的消息类型，则递归构建类型 URL。
     * @param classNode
     * @param msg
     */
    void GenerateGetTypeUrlMethod(PbClassNode* classNode, const Descriptor* msg) const;

    /**
     * 生成 ArkTS 端的 verify 静态方法。该方法用于验证传入的 plain object 是否符合当前 message 的类型约束，
     * 包括类型检查、必填字段检查、map/repeated/enum/message 等特殊字段的递归校验。
     * @param classNode
     * @param msg
     */
    void GenerateVerifyMethod(PbClassNode* classNode, const Descriptor* msg) const;

    /**
     * 生成 ArkTS 端 oneof 字段的定义与访问方法。
     * @param classNode
     * @param msg
     * @param oneOfIdx
     */
    void GenerateOneOfField(PbClassNode* classNode, const Descriptor* msg, int oneOfIdx) const;

    /**
     * 生成当前文件的 Base64 编码 Descriptor。
     * @param root
     * @param file
     */
    void GenerateDesc(PbFileNode* root, const FileDescriptor* file) const;

    /**
     * 生成嵌套类型（包括 message 与 enum，使用 namespace 包裹）
     * @param parent
     * @param msg
     */
    void GenerateNestedTypes(PbBaseNodeTree* parent, const Descriptor* msg) const;
};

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

// ArkTS values
static constexpr int64_t ARKTS_NUMBER_MAX = 9007199254740992;
static constexpr int64_t ARKTS_NUMBER_MIN = -9007199254740992;

static constexpr std::string_view ENUM_TYPE = ARKTS_TYPE_NUMBER;

static const std::set<std::string> ArkTSReserved = {
    // ---- ArkTS language keywords ----
    "abstract", "any", "as", "async", "await", "bigint", "boolean", "break", "case", "catch", "class", "const",
    "constructor", "continue", "declare", "default", "delete", "do", "else", "enum", "export", "extends", "false",
    "final", "finally", "for", "from", "function", "get", "if", "implements", "import", "in", "instanceof", "interface",
    "is", "let", "module", "namespace", "new", "null", "number", "package", "private", "protected", "public", "return",
    "set", "static", "super", "string", "switch", "symbol", "this", "throw", "true", "try", "typeof", "undefined",
    "void", "while", "with", "yield",

    // ---- Built-in types ----
    "Array", "ArrayBuffer", "BigInt", "BigInt64Array", "BigUint64Array", "Boolean", "DataView", "Date", "Error",
    "Float32Array", "Float64Array", "Function", "JSON", "Map", "Number", "Object", "Promise", "RangeError", "Record",
    "RegExp", "Set", "SharedArrayBuffer", "String", "Symbol", "Uint8Array", "Uint8ClampedArray", "Uint16Array",
    "Uint32Array", "WeakMap", "WeakRef", "WeakSet"};

}  // namespace arkts
}  // namespace compiler
}  // namespace protobuf
}  // namespace google

#endif  // TURBO_TRANS_ARKTS_GENERATOR_H