import { ClassDeclaration } from 'ts-morph';
import { PropertyKind } from './services/CodeGenerationService';

/**
 * 序列化JSON生成器配置选项
 */
export interface SerializationJsonGeneratorOptions {
  ignoreModuleNames: string[]
  scanDir: string[]
  saveGeneratedFile: boolean
}

/**
 * Serializable 注解选项接口
 */
export interface SerializableOptions {
  generateSendable?: boolean;  // 是否生成 Sendable 对象
  with?: string; // 自定义序列化器工厂，完整表达式内容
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
 * 枚举成员信息接口
 */
export interface EnumMemberInfo {
  name: string;           // 枚举成员名称，如 'HAVE_FUN'
  value: string | number; // 枚举成员值，如 0 或 'football'
  literalValue: string;   // 字面量形式，用于代码生成，如 '0' 或 "'football'"
}

/**
 * 枚举信息接口
 */
export interface EnumInfo {
  enumName: string;              // 枚举名称
  members: EnumMemberInfo[];     // 枚举成员列表
  valueType: 'string' | 'number'; // 枚举值类型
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
  serialName?: string;                    // 序列化名称
  isRequired: boolean;                    // 是否必填
  isTransient: boolean;                   // 是否临时
  defaultValue?: string;                  // 默认值
  hasDefaultValue?: boolean;              // 是否有默认值
}

/**
 * 继承信息接口
 */
export interface InheritanceInfo {
  baseClassName?: string; // 父类名称
  baseClassSourceFile?: string; // 父类所在文件路径
  isInherited: boolean; // 是否继承自其他类
  inheritanceChain?: string[]; // 完整继承链（从根类到当前类）
}

/**
 * 分析结果接口
 */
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