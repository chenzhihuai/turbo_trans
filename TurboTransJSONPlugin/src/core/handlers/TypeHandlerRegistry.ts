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
import {
  ConversionDirection,
  ITypeGenerator,
  ITypeParser,
  TypeContext
} from './ITypeHandler';
import {
  Logger,
  PropertyKind,
  SerializerMetadata,
  TypeStructure,
  UnknownTypeStructure
} from '..';
import { CustomError, ErrorCodes } from '../utils/CustomError';

export type PriorityItem<T> = {
  item: T,
  priority: number
};

/**
 * 类型处理器注册中心
 */
export class TypeHandlerRegistry {
  private static instance: TypeHandlerRegistry;

  /**
   * 获取单例实例
   */
  public static getInstance(): TypeHandlerRegistry {
    if (!TypeHandlerRegistry.instance) {
      TypeHandlerRegistry.instance = new TypeHandlerRegistry();
    }
    return TypeHandlerRegistry.instance;
  }

  /** 所有已注册的解析器（按优先级从高到低排序） */
  private readonly priorityParsers: PriorityItem<ITypeParser>[] = [];

  /** PropertyKind 到 ITypeGenerator 的 map */
  private readonly generatorMap: Map<PropertyKind, ITypeGenerator<TypeStructure>> = new Map();

  private constructor() {
  }

  // ==================== 注册管理 ====================

  /**
   * 注册类型解析器
   * @param priorityParser 带有优先级的类型解析器
   */
  registerParser(priorityParser: PriorityItem<ITypeParser>): void {
    const priorityParserCopy: PriorityItem<ITypeParser> = { ...priorityParser };
    this.priorityParsers.push(priorityParserCopy);

    this.sortParsers(this.priorityParsers);
  }

  private sortParsers(priorityParsers: PriorityItem<ITypeParser>[]): void {
    // 按优先级排序（优先级高的在前）
    priorityParsers.sort((a, b) => b.priority - a.priority);
  }

  /**
   * 批量注册类型解析器
   * @param priorityParsers 带有优先级的类型解析器数组
   */
  registerAllParsers(priorityParsers: readonly PriorityItem<ITypeParser>[]): void {
    priorityParsers.forEach((parser) => this.registerParser(parser));
  }

  /**
   * 注册类型生成器
   * @param generator 类型生成器
   */
  registerGenerator<T extends TypeStructure>(generator: ITypeGenerator<T>): void {
    if (this.generatorMap.has(generator.kind)) {
      Logger.warn(`Generator for ${generator.kind} kind is already registered, please check.`);
    }
    this.generatorMap.set(generator.kind, generator);
  }

  /**
   * 批量注册类型生成器
   * @param generators 类型生成器数组
   */
  registerAllGenerators<T extends TypeStructure>(generators: readonly ITypeGenerator<T>[]): void {
    generators.forEach((generator) => this.registerGenerator(generator));
  }

  // ==================== 处理器查找 ====================

  /**
   * 根据 PropertyKind 查找类型生成器
   * @param kind PropertyKind
   * @returns 类型生成器
   */
  getGeneratorForKind<T extends TypeStructure>(kind: PropertyKind): ITypeGenerator<T> {
    const generator = this.generatorMap.get(kind);
    if (!generator) {
      // 理论上走不到这里来
      throw new CustomError(`No generator for kind: ${kind}`, ErrorCodes.HANDLER_NOT_FOUND);
    }
    return generator;
  }

  // ==================== 类型解析入口 ====================

  /**
   * 解析类型节点为类型结构
   * @param typeNode AST类型节点
   * @param context 类型上下文
   * @returns 类型结构
   */
  parseType(typeNode: TypeNode, context: TypeContext): TypeStructure {
    // 说明: 不再先尝试类型名称精确匹配, 因为类型名称精确匹配时, 不一定就应该选用相应的解析器
    // 举例说明:
    // `public prop?: Date;`, 应该按照优先级顺序匹配 `UnionTypeParser`, 而不是按名称精确匹配 `DateTypeParser`
    // 随着类型处理的日渐完善和复杂化, 名称精确匹配会变得愈发不可靠
    for (const priorityParser of this.priorityParsers) {
      const typeStructure = priorityParser.item.parse(typeNode, context);
      if (typeStructure) {
        return typeStructure;
      }
    }
    // 容错机制: 已注册的解析器均无法解析时, 返回 UNKNOWN 类型解析结果
    // ClassAnalyzer 会检查是否有 @Transient 注解来决定如何处理
    const typeName = typeNode.getText();
    Logger.warn(`No parsed result for type: ${typeName}, marking as UNKNOWN`);
    return new UnknownTypeStructure([], typeName);
  }

  // ==================== 代码生成入口 ====================

  /**
   * 获取序列化器元数据
   * @param structure 类型结构
   * @return 序列化器元数据
   */
  getSerializerMetadata(structure: TypeStructure): SerializerMetadata {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getSerializerMetadata(structure);
  }

  /**
   * 获得需要导入的内置序列化器名称数组(如 ['ArraySerializer', 'DateSerializer'])
   * @param structure 类型结构
   * @return 需要导入的内置序列化器名称数组
   */
  getBuiltInSerializerImports(structure: TypeStructure): string[] {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getBuiltInSerializerImports(structure);
  }

  /**
   * 生成序列化器实例化代码
   * @param structure 类型结构
   * @returns 实例化代码字符串
   */
  generateInstantiation(structure: TypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateInstantiation(structure);
  }

  /**
   * 获得编码方法名(如 'encodeSerializableElement')
   * @param structure 类型结构
   * @return 编码方法名
   */
  getEncodeMethod(structure: TypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getEncodeMethod(structure);
  }

  /**
   * 获得解码方法名(如 'decodeSerializableElement')
   * @param structure 类型结构
   * @return 解码方法名
   */
  getDecodeMethod(structure: TypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getDecodeMethod(structure);
  }

  /**
   * 生成独立使用的类型声明
   * @param structure 类型结构
   * @returns 独立使用的类型声明
   */
  generateTypeDeclaration(structure: TypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateTypeDeclaration(structure);
  }

  /**
   * 生成可用于组成复合类型的类型声明
   * @param structure 类型结构
   * @returns 可用于组成复合类型的类型声明
   */
  generateComposableTypeDeclaration(structure: TypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateComposableTypeDeclaration(structure);
  }

  /**
   * 是否需要类型断言(字符串枚举等情况)
   * @param structure 类型结构
   * @return 需要类型断言
   */
  getNeedsTypeAssertion(structure: TypeStructure): boolean {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getNeedsTypeAssertion(structure);
  }

  /**
   * 生成序列化器类型声明
   * @param structure 类型结构
   * @returns 序列化器类型声明
   */
  generateSerializerTypeDeclaration(structure: TypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateSerializerTypeDeclaration(structure);
  }

  /**
   * 生成类型键字符串
   * @param structure 类型结构
   * @returns 类型键字符串
   */
  generateTypeKey(structure: TypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateTypeKey(structure);
  }

  /**
   * 生成Sendable类型声明
   * @param structure 类型结构
   * @returns Sendable类型声明
   */
  generateSendableTypeDeclaration(structure: TypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateSendableTypeDeclaration(structure);
  }

  generatePropertyConversion(
    structure: TypeStructure,
    sourceValue: string,
    direction: ConversionDirection
  ): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generatePropertyConversion(structure, sourceValue, direction);
  }
}