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

import { TypeNode } from 'ts-morph';
import { NewPropertyKind, NewSerializerMetadata, NewTypeStructure, PropertyKind, SerializerMetadata, TypeStructure } from '..';

/**
 * 类型处理器接口
 * 包含类型从识别到代码生成的完整生命周期
 *
 * 设计原则：
 * - 一个Handler只处理一个PropertyKind
 * - Handler包含完整生命周期：识别→解析→配置→生成→验证
 */
export interface ITypeHandler {
  /** 处理器名称（用于日志和调试） */
  readonly name: string;

  /** 处理的类型种类（一个Handler只处理一个Kind） */
  readonly kind: PropertyKind;

  /** 优先级（用于类型匹配冲突解决，数值越大优先级越高） */
  readonly priority: number;

  /**
   * 判断是否能处理当前类型
   * @param typeNode AST节点
   * @param context 上下文
   */
  matches(typeNode: TypeNode, context: TypeContext): boolean;

  /**
   * 解析类型节点为类型结构
   * @param typeNode AST节点
   * @param context 上下文
   */
  parse(typeNode: TypeNode, context: TypeContext): TypeStructure;

  /**
   * 获取序列化器元数据
   * @param structure 类型结构（parse阶段的输出）
   * @param withParam 是否有with参数
   */
  getSerializerMetadata(structure: TypeStructure, withParam?: string): SerializerMetadata;

  /**
   * 生成序列化器实例化代码
   * @param structure 类型结构
   */
  generateInstantiation(structure: TypeStructure): string;

  /**
   * 生成类型声明
   * @param structure 类型结构
   */
  generateTypeDeclaration(structure: TypeStructure): string;

  /**
   * 生成类型键表达式（用于with序列化器）
   * @param structure 类型结构
   */
  generateTypeKey(structure: TypeStructure): string;

  // ==================== Sendable转换相关 ====================

  /**
   * 生成Sendable类型声明
   * 将普通类型转换为Sendable兼容的类型声明
   *
   * @param structure 类型结构
   * @returns Sendable类型声明字符串
   *
   * @example
   * // 基础类型：string -> string
   * // 数组：Array<User> -> collections.Array<SendableUser>
   * // 自定义类：User -> SendableUser（如果启用了generateSendable）
   */
  generateSendableTypeDeclaration(structure: TypeStructure): string;

  /**
   * 生成属性转换代码
   * 用于生成toSendable/toOrigin方法中的属性转换逻辑
   *
   * @param structure 类型结构
   * @param sourceValue 源值表达式（如"this.name"）
   * @param direction 转换方向
   * @returns 转换后的代码表达式
   *
   * @example
   * // 数组转换（toSendable）：
   * //   sourceValue="this.users" -> "new collections.Array(...this.users)"
   * // 数组转换（toOrigin）：
   * //   sourceValue="this.users" -> "new Array(...this.users)"
   * // 基础类型：
   * //   sourceValue="this.name" -> "this.name"（直接传递）
   */
  generatePropertyConversion(structure: TypeStructure, sourceValue: string, direction: ConversionDirection): string;
}

/**
 * 类型解析器接口
 */
export interface ITypeParser {
  /** 解析器名称（用于日志和调试） */
  readonly name: string;

  /**
   * 解析类型节点为类型结构
   * @param typeNode AST节点
   * @param context 上下文
   * @returns 解析结果, 为 undefined 代表解析器无法处理该类型节点
   */
  parse(typeNode: TypeNode, context: NewTypeContext): NewTypeStructure | undefined;
}

/**
 * 类型生成器接口
 * 
 * 设计原则：
 * - 一个生成器只处理一个 PropertyKind
 */
export interface ITypeGenerator<T extends NewTypeStructure> {
  /** 生成器名称（用于日志和调试） */
  readonly name: string;

  /** 处理的类型种类 */
  readonly kind: NewPropertyKind;

  /**
   * 获取序列化器元数据
   * @param structure 类型结构
   * @return 序列化器元数据
   */
  getSerializerMetadata(structure: T): NewSerializerMetadata;

  /**
   * 获得需要导入的内置序列化器名称数组(如 ['ArraySerializer', 'DateSerializer'])
   * @param structure 类型结构
   * @return 需要导入的内置序列化器名称数组
   */
  getBuiltInSerializerImports(structure: T): string[];

  /**
   * 生成序列化器类型声明
   * @param structure 类型结构
   * @return 序列化器类型声明
   */
  generateSerializerTypeDeclaration(structure: T): string;

  /**
   * 生成序列化器实例化代码
   * @param structure 类型结构
   * @return 序列化器实例化代码
   */
  generateInstantiation(structure: T): string;

  /**
   * 获得编码方法名(如 'encodeSerializableElement')
   * @param structure 类型结构
   * @return 编码方法名
   */
  getEncodeMethod(structure: T): string;

  /**
   * 获得解码方法名(如 'decodeSerializableElement')
   * @param structure 类型结构
   * @return 解码方法名
   */
  getDecodeMethod(structure: T): string;

  /**
   * 生成独立使用的类型声明
   * 适用场景：
   * - 声明单个变量/属性：const fn: () => void;
   * - 函数返回值单独声明：function getFn(): () => void;
   * @param structure 类型结构
   * @return 独立使用的类型声明
   */
  generateTypeDeclaration(structure: T): string;

  /**
   * 生成可用于组成复合类型的类型声明
   * - 联合类型：type FnOrReg = (() => void) | $其他类型;
   * - 交叉类型：type FnAndObj = (() => void) & $其他类型;
   * @param structure 类型结构
   * @return 可用于组成复合类型的类型声明
   */
  generateComposableTypeDeclaration(structure: T): string;

  /**
   * 是否需要类型断言(字符串枚举等情况)
   * @param structure 类型结构
   * @return 需要类型断言
   */
  getNeedsTypeAssertion(structure: T): boolean;

  /**
   * 生成类型键
   * @param structure 类型结构
   * @return 生成类型键
   */
  generateTypeKey(structure: T): string;

  // ==================== Sendable转换相关 ====================

  /**
   * 生成Sendable类型声明
   * 将普通类型转换为Sendable兼容的类型声明
   *
   * @param structure 类型结构
   * @returns Sendable类型声明字符串
   *
   * @example
   * // 基础类型：string -> string
   * // 数组：Array<User> -> collections.Array<SendableUser>
   * // 自定义类：User -> SendableUser（如果启用了generateSendable）
   */
  generateSendableTypeDeclaration(structure: T): string;

  /**
   * 生成属性转换代码
   * 用于生成toSendable/toOrigin方法中的属性转换逻辑
   *
   * @param structure 类型结构
   * @param sourceValue 源值表达式（如"this.name"）
   * @param direction 转换方向
   * @returns 转换后的代码表达式
   *
   * @example
   * // 数组转换（toSendable）：
   * //   sourceValue="this.users" -> "new collections.Array(...this.users)"
   * // 数组转换（toOrigin）：
   * //   sourceValue="this.users" -> "new Array(...this.users)"
   * // 基础类型：
   * //   sourceValue="this.name" -> "this.name"（直接传递）
   */
  generatePropertyConversion(structure: T, sourceValue: string, direction: ConversionDirection): string;
}

/**
 * 类型上下文
 * 贯穿整个处理流程
 */
export interface TypeContext {
  /** 当前泛型参数 */
  genericParams: string[];

  /** 递归深度 */
  depth: number;
}

/**
 * 类型上下文
 * 贯穿整个处理流程
 */
export interface NewTypeContext {

  /**
   * 属性的 `@Serializable.with` 参数值
   */
  withParam: string | undefined;

  /** 当前泛型参数 */
  genericParams: readonly string[];

  /**
   * 所属的属性是否带有问号
   * 1. 仅在处理属性本身的类型时，才会判断属性是否带有问号, 处理属性类型的泛型类型/联合类型成员等附属类型时, 则一律为 false
   * 2. 示例：
   *   - public comment?: string;                    => comment 属性: true
   *   - public name: string;                        => name 属性: false
   *   - public educations?: Array<EducationRecord>; => educations 属性: true; EducationRecord: false
   *   - public value?: number | string;             => value 属性: true; number: false; string: false
   */
  propertyHasQuestionToken: boolean;

  /**
   * 是否为宽容模式
   * - 取值为true: 为 `@Serializable` 的 `with` 参数解析属性类型的场景, 即使上游所有解析器都无法解析该属性类型，
   *              兜底的解析器也可以以「最小限度兼容规则」（如字面量按文本处理）保证解析成功，
   *              避免因类型解析失败导致 `with` 参数指定的序列化器无法生效；
   * - 取值为false: 正常模式
   */
  isSerializableWithLenientMode: boolean;
}

/**
 * 转换方向枚举
 */
export enum ConversionDirection {
  /** 普通类型 -> Sendable类型 (toSendable) */
  TO_SENDABLE = 'TO_SENDABLE',

  /** Sendable类型 -> 普通类型 (toOrigin) */
  TO_ORIGIN = 'TO_ORIGIN'
}
