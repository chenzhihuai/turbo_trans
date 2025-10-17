#include <set>
#include <string>
#include <google/protobuf/compiler/scc.h>
#include <google/protobuf/compiler/code_generator.h>

namespace google {
namespace protobuf {

class Descriptor;
class EnumDescriptor;
class FieldDescriptor;
class OneofDescriptor;
class FileDescriptor;

namespace io {
class Printer;
}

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

  bool Generate(const FileDescriptor* file, const std::string& parameter,
                GeneratorContext* context, std::string* error) const override {
    *error = "Unimplemented Generate() method. Call GenerateAll() instead.";
    return false;
  }

  bool HasGenerateAll() const override { return true; }
  
  /**
   * 生成所有 ArkTS 源文件的入口函数。
   * 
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
     * 
     * @param files
     * @param context
     */
    void GenerateFilesInDepOrder(const std::vector<const FileDescriptor*>& files, GeneratorContext* context) const;
    
    /**
     * 递归生成指定文件及其所有依赖文件的 ArkTS 源文件。
     * 
     * @param file
     * @param context
     * @param all_files
     * @param generated
     */
    void GenerateFileAndDeps(const FileDescriptor* file, GeneratorContext* context,
                    std::set<const FileDescriptor*>* all_files, std::set<const FileDescriptor*>* generated) const;
    
    /**
     * 生成单个 proto 文件对应的 ArkTS 源文件。
     * 
     * @param file
     * @param context
     */
    void GenerateSingleFile(const FileDescriptor* file, GeneratorContext* context) const;
    
    /**
     * 生成内置类型 `google.protobuf.Any` 的 ArkTS 实现文件。
     * 
     * @param context
     */
    void GenerateAnyFile(GeneratorContext* context) const;
    
    /**
     * 生成单个 proto 文件的完整 ArkTS 输出内容。
     * 
     * @param printer
     * @param file
     */
    void GenerateFileContent(io::Printer& printer, const FileDescriptor* file) const;
    
    /**
     * 生成外部 imports（包括 collections 与依赖文件 imports）
     * @param printer
     * @param file
     */
    void GenerateImports(io::Printer& printer, const FileDescriptor* file) const;
    
    /**
     * 生成 package 对应的 export namespace ... {
     * @param printer
     * @param file
     * @param outNsParts
     */
    void GeneratePackageNamespaceBegin(io::Printer& printer, const FileDescriptor* file,
                                       std::vector<std::string>& outNsParts) const;
    
    /**
     * 生成 package namespace 结束（与 Begin 对应）
     * @param printer
     * @param nsParts
     */
    void GeneratePackageNamespaceEnd(io::Printer& printer, const std::vector<std::string>& nsParts) const;
    
    /**
     * 遍历当前文件中的所有枚举类型，为每个枚举调用 GenerateEnumDefinition，输出对应的 ArkTS 枚举声明。
     *
     * @param printer
     * @param file
     */
    void GenerateFileLevelEnums(io::Printer& printer, const FileDescriptor* file) const;
    
    /**
     * 根据 protobuf 的枚举描述（EnumDescriptor），输出对应的 ArkTS 枚举声明，
     * @param printer
     * @param enm
     */
    void GenerateEnumDefinition(io::Printer& printer, const EnumDescriptor* enm) const;
    
    /**
     * 生成指定文件中的所有 message 类。
     * 
     * @param printer
     * @param file
     */
    void GenerateAllMessages(io::Printer& printer, const FileDescriptor* file) const;
    
    /**
     * 生成 ArkTS 中的 message 类定义。
     * 
     * @param printer
     * @param msg
     */
    void GenerateMessage(io::Printer& printer, const Descriptor* msg) const;
    
    /**
     * 根据字段类型（map、enum、repeated、required、optional）分别调用对应生成逻辑，输出成员变量及其默认值、访问器等定义。
     * 
     * @param printer
     * @param field
     */
    void GenerateFieldDeclaration(io::Printer& printer, const FieldDescriptor* field) const;
    
    /**
     * 根据枚举字段的 required、optional、repeated 属性，生成对应的成员变量、getter/setter 方法及枚举值合法性检查逻辑。
     * 
     * @param printer
     * @param field
     */
    void GenerateEnumField(io::Printer& printer, const FieldDescriptor* field) const;
    
    /**
     * 生成 repeated 类型字段的 ArkTS 成员定义代码。
     * 
     * @param printer
     * @param field
     */
    void GenerateRepeatedField(io::Printer& printer, const FieldDescriptor* field) const;
    
    /**
     * 生成 optional 类型字段的 ArkTS 成员定义代码。
     * 
     * @param printer
     * @param field
     */
    void GenerateOptionalField(io::Printer& printer, const FieldDescriptor* field) const;
    
    /**
     * 生成 map 类型字段的 ArkTS 成员定义代码。
     * 
     * @param printer
     * @param field
     */
    void GenerateMapField(io::Printer& printer, const FieldDescriptor* field) const;
    
    /**
     * 构造函数生成
     * 
     * @param printer
     * @param msg
     * @param requiredFields
     */
    void GenerateConstructorForMessage(io::Printer& printer, const Descriptor* msg,
                                       const std::vector<const FieldDescriptor*>& requiredFields) const;
    
    /**
     * 生成 ArkTS 端的必填字段检查方法。该方法会在运行时验证指定对象中所有 required 字段是否已定义。
     * 
     * @param printer
     * @param msg
     * @param requiredFields
     */
    void GenerateCheckRequiredFields(io::Printer& printer, const Descriptor* msg,
                                     const std::vector<const FieldDescriptor*>& requiredFields) const;
    
    /**
     * 该方法用于根据可选的属性对象创建并返回当前 message 类型的实例。
     * 
     * @param printer
     * @param msg
     */
    void GenerateCreateMethod(io::Printer& printer, const Descriptor* msg) const;
    
    /**
     * 生成 ArkTS 端的 encode 静态方法。该方法用于将指定的 message 实例编码为 ArrayBuffer。
     * 
     * @param printer
     * @param msg
     * @param requiredFields
     */
    void GenerateEncodeMethod(io::Printer& printer, const Descriptor* msg,
                              const std::vector<const FieldDescriptor*>& requiredFields) const;
    
    /**
     * 生成 decode 方法，用于解析对象。
     * 
     * @param printer
     * @param msg
     * @param requiredFields
     */
    void GenerateDecodeMethod(io::Printer& printer, const Descriptor* msg,
                              const std::vector<const FieldDescriptor*>& requiredFields) const;
    
    /**
     * 为消息类型生成 `getTypeUrl` 方法，返回该消息类型的标准类型 URL。
     * 如果消息包含嵌套的消息类型，则递归构建类型 URL。
     * 
     * @param printer
     * @param msg
     */
    void GenerateGetTypeUrlMethod(io::Printer& printer, const Descriptor* msg) const;
    
    /**
     * 生成 ArkTS 端的 verify 静态方法。该方法用于验证传入对象是否符合当前 message 的类型约束，
     * 包括类型检查、必填字段检查、map/repeated/enum/message 等特殊字段的递归校验。
     * 
     * @param printer
     * @param msg
     */
    void GenerateVerifyMethod(io::Printer& printer, const Descriptor* msg) const;
    
    /**
     * 生成 ArkTS 端 oneof 字段的定义与访问方法。
     * 
     * @param printer
     * @param msg
     * @param oneof_idx
     */
    void GenerateOneOfField(io::Printer& printer, const Descriptor* msg, int oneof_idx) const;
    
    /**
     * 生成当前文件的 Base64 编码 Descriptor。
     * 
     * @param printer
     */
    void GenerateDesc(io::Printer& printer) const;
    
    /**
     * 生成嵌套类型（包括 message 与 enum，使用 namespace 包裹）
     * @param printer
     * @param msg
     */
    void GenerateNestedTypes(io::Printer& printer, const Descriptor* msg) const;
};

} // namespace arkts
} // namespace compiler
} // namespace protobuf
} // namespace google