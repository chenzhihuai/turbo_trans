/**
 * 序列化JSON生成器配置选项
 */
export interface SerializationJsonGeneratorOptions {
  ignoreModuleNames: string[]
  scanDir: string[]
  saveGeneratedFile: boolean
}

/**
 * 属性类型分类枚举
 */
export enum PropertyKind {
  STRING = 'string',
  NUMBER = 'number', 
  BOOLEAN = 'boolean',
  BIGINT = 'bigint',      // BigInt 类型
  OBJECT = 'object',      // 嵌套对象
  ARRAY = 'array',        // 数组类型
  MAP = 'map',            // Map 类型
  GENERIC = 'generic',    // 泛型类型
  ANY = 'any'             // 未知类型
}

/**
 * Serializable 注解选项接口
 */
export interface SerializableOptions {
  generateSendable?: boolean;  // 是否生成 Sendable 对象
}

/**
 * 构造函数参数信息
 */
export interface ConstructorParam {
  name: string;
  type: string;
  isOptional?: boolean;      // 是否为可选参数
  hasDefault?: boolean;      // 是否有默认值
  defaultValue?: string;     // 默认值（如果有）
}

/**
 * 属性信息接口
 */
export interface EnhancedPropertyInfo {
  name: string;                           // 属性名
  tsTypeText: string;                     // TypeScript 类型文本
  kind: PropertyKind;                     // 详细类型分类
  isOptional: boolean;                    // 是否可选
  isArray: boolean;                       // 是否数组类型
  elementType?: EnhancedPropertyInfo;     // 数组元素类型
  nestedProperties?: EnhancedPropertyInfo[]; // 嵌套对象属性
  serialName?: string;                    // 序列化名称
  isRequired: boolean;                    // 是否必填
  isTransient: boolean;                   // 是否临时
  defaultValue?: string;                  // 默认值
  hasDefaultValue?: boolean;              // 是否有默认值
}

/**
 * 分析结果接口
 */
export interface EnhancedAnalysisResult {
  classNames: string;
  requiredNames: string[];
  transientNames: string[];
  serialNameMap: Map<string, string>;
  sourceFilePathAbs: string;
  properties: EnhancedPropertyInfo[];
  hasConstructor?: boolean;               // 是否有构造函数
  constructorParams?: ConstructorParam[]; // 构造函数参数
  serializableOptions?: SerializableOptions; // Serializable 注解选项
}