import { ClassDeclaration } from 'ts-morph';

export enum PropertyKind {
  // ===== 基础类型（对应PrimitiveKind） =====
  STRING = 'string',        // StringSerializer.INSTANCE
  NUMBER = 'number',        // NumberSerializer.INSTANCE
  BOOLEAN = 'boolean',      // BooleanSerializer.INSTANCE
  BIGINT = 'bigint',        // BigintSerializer.INSTANCE

  // ===== 特殊原始类型 =====
  NULL = 'null',            // NullSerializer.INSTANCE
  UNDEFINED = 'undefined',  // UndefinedSerializer.INSTANCE

  // ===== 集合类型（泛型构造器） =====
  ARRAY = 'array',          // new ArraySerializer<T>(elementSerializer)
  MAP = 'map',              // new MapSerializer<K,V>(keySerializer, valueSerializer)
  SET = 'set',              // new SetSerializer<T>(elementSerializer)

  // ===== 复杂对象类型 =====
  OBJECT = 'object',        // ObjectSerializer.INSTANCE
  GENERIC = 'generic',      // Serializer<T>

  // ===== 高级类型 =====
  UNION = 'union',          // new UnionTypeSerializer<string | number>([string, number])
  OPTIONAL = 'optional',    // new OptionalSerializer<T>(serializer) - for T | undefined
  NULLABLE = 'nullable',    // new NullableSerializer<T>(serializer) - for T | null
  ENUM = 'enum',            // new EnumSerializer<number>('Habit', [['HAVE_FUN', 0], ['READING', 1], ['SPORT', 2]])
}

export interface GenericStructure {
  kind: PropertyKind;                     // 使用完整的PropertyKind，支持所有类型
  elementType?: string;
  keyType?: string;
  valueType?: string;
  dependencies: string[];
  depth: number;
  nestedStructure?: GenericStructure;
  keyStructure?: GenericStructure;        // Map 类型的键结构
  valueStructure?: GenericStructure;      // Map 类型的值结构
  originalTypeText: string;
  unionTypeInfo?: UnionTypeInfo;
  enumInfo?: EnumInfo;
  objectInfo?: ObjectInfo;                // 对象来源信息（当kind为OBJECT时）
}

export interface GenerationMetadata {
  serializerName: string;           // 序列化器名称：ArraySerializer、MapSerializer
  serializerTypeDeclaration: string; // 序列化器类型声明：ArraySerializer<U>、Serializer<T>
  instantiationTemplate: string;    // 实例化模板：new ArraySerializer<User>(UserSerializer.INSTANCE)
  dependencies: string[];           // 依赖序列化器：["UserSerializer", "StringSerializer"]
  encodeMethod: string;             // 编码方法名：encodeSerializableElement
  decodeMethod: string;             // 解码方法名：decodeSerializableElement
  decoderType: string;              // 解码属性类型：string | undefined
  needsTypeAssertion?: boolean;     // 是否需要类型断言（字符串枚举）
}

/**
 * 导入重写配置选项
 */
export interface ImportRewriteOptions {
  enableImportRewrite: boolean;     // 默认 true - 是否启用导入重写
  scanPaths: string[];              // 默认 ['src/main/ets'] - 扫描路径
  preserveOriginalImports: boolean; // 默认 false - 是否保留原导入作为注释（便于回滚）
  updateBuildProfile?: boolean;      // 默认 true - 是否更新 build-profile.json5
}

/**
 * 序列化JSON生成器配置选项
 */
export interface SerializationJsonGeneratorOptions {
  ignoreModuleNames: string[]
  scanDir: string[]
  saveGeneratedFile: boolean
  deserializationMode: DeserializationMode,
  importRewrite?: ImportRewriteOptions  // 导入重写配置（可选）
}

export interface SerializableOptions {
  generateSendable?: boolean;  // 是否生成 Sendable 对象
  with?: string; // 自定义序列化器工厂，完整表达式内容
  deserializationMode?: DeserializationMode; // 反序列化模式：粗糙(性能优先) 或 精确(验证优先)
}

export interface ConstructorParam {
  name: string;
  type: string;
  isOptional?: boolean;      // 是否为可选参数
  hasDefault?: boolean;      // 是否有默认值
  defaultValue?: string;     // 默认值（如果有）
}

export interface EnumMemberInfo {
  name: string;           // 枚举成员名称，如 'HAVE_FUN'
  value: string | number; // 枚举成员值，如 0 或 'football'
  literalValue: string;   // 字面量形式，用于代码生成，如 '0' 或 "'football'"
}

export interface UnionTypeInfo {
  memberTypes: string[];          // 联合成员类型列表，如 ['string', 'number', 'null']
  memberKinds: PropertyKind[];    // 每个成员的PropertyKind
  hasLiteralTypes: boolean;       // 是否包含字面量类型
}

export interface EnumSourceInfo {
  type: 'local' | 'imported';     // 枚举来源类型
  filePath?: string;              // 导入源文件的绝对路径（仅当 type='imported' 时）
  importStatement?: string;       // 原始导入语句（仅当 type='imported' 时）
}

export interface EnumInfo {
  enumName: string;              // 枚举名称
  members: EnumMemberInfo[];     // 枚举成员列表
  valueType: 'string' | 'number'; // 枚举值类型
  source: EnumSourceInfo;        // 枚举来源信息
}

export interface ObjectSourceInfo {
  type: 'local' | 'imported';     // 对象来源类型
  filePath?: string;              // 导入源文件的绝对路径（仅当 type='imported' 时）
  importStatement?: string;       // 原始导入语句（仅当 type='imported' 时）
  objectType: 'class' | 'interface'; // 对象类型（类或接口）
}

export interface ObjectInfo {
  objectName: string;            // 对象名称
  source: ObjectSourceInfo;      // 对象来源信息
}

/**
 * 属性信息接口
 */
export interface PropertyInfo {
  name: string;                           // 属性名
  tsTypeText: string;                     // TypeScript 类型文本
  kind: PropertyKind;                     // 详细类型分类
  isOptional: boolean;                    // 是否可选
  elementType?: PropertyInfo;             // 数组元素类型
  nestedProperties?: PropertyInfo[];      // 嵌套对象属性
  enumInfo?: EnumInfo;                    // 枚举信息（当kind为ENUM时）
  unionTypeInfo?: UnionTypeInfo;          // 联合类型详细信息（当kind为UNION时）
  serialName?: string;                    // 序列化名称
  isRequired: boolean;                    // 是否必填
  isTransient: boolean;                   // 是否临时
  defaultValue?: string;                  // 默认值
  hasDefaultValue?: boolean;              // 是否有默认值
  genericStructure?: GenericStructure;    // 泛型结构分析结果
  generationMetadata?: GenerationMetadata;// 每个属性的完整生成元数据
}

export interface InheritanceInfo {
  baseClassName?: string; // 父类名称
  baseClassSourceFile?: string; // 父类所在文件路径
  isInherited: boolean; // 是否继承自其他类
  inheritanceChain?: string[]; // 完整继承链（从根类到当前类）
}

export interface AnalysisResult {
  className: string;
  requiredNames: string[];
  transientNames: string[];
  serialNameMap: Map<string, string>;
  sourceFilePathAbs: string;
  properties: PropertyInfo[];
  hasConstructor?: boolean; // 是否有构造函数
  constructorParams?: ConstructorParam[]; // 构造函数参数
  serializableOptions?: SerializableOptions; // Serializable 注解选项
  originalClass?: ClassDeclaration; // 原始类的 ClassDeclaration (ts-morph)
  inheritanceInfo?: InheritanceInfo; // 继承信息

  // 泛型相关方法
  isGenericClass(): boolean; // 检查是否为泛型类
  getGenericParameters(): string[]; // 获取泛型参数列表
}

// ============= 模板引擎相关类型定义 =============

export interface TemplateContext {
  // 类级别信息
  className: string;
  isGenericClass: boolean;
  genericParameters: string[];
  genericParametersString: string; // 泛型参数字符串，如 "T, U"
  genericParametersESObjString: string; // ESObject泛型参数字符串，如 "ESObject, ESObject"
  ctorParameters: PropertyInfo[]; // 构造函数参数对应的属性信息
  postConstructorAssignments: PropertyInfo[]; // 构造函数外的属性信息

  // 属性级别信息
  properties: PropertyInfo[];

  // 生成配置
  serialNameConstant: string;
  packageInfo: {
    packageName: string;
    relativePath: string;
  };
}

export interface SerializerMetadata {
  name: string;
  encodeMethod: string;
  decodeMethod: string;
  instantiationTemplate: string;
}

export enum DeserializationMode {
  COARSE = 'coarse',
  PRECISE = 'precise'
}

// ============= Sendable相关类型定义 =============

export interface CompatibilityResult {
  isCompatible: boolean;
  warnings: string[];
  suggestedType?: string;
  reason?: string;
}

export interface ConversionReport {
  className: string;
  totalProperties: number;
  compatibleProperties: number;
  incompatibleProperties: PropertyInfo[];
  warnings: string[];
  generatedSendableClass: boolean;
}