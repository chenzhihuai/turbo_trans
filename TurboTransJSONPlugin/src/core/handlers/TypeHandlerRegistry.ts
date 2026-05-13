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

import { SyntaxKind, TypeNode } from 'ts-morph';
import {
  ConversionDirection,
  ITypeGenerator,
  ITypeHandler,
  ITypeParser,
  NewTypeContext,
  TypeContext
} from './ITypeHandler';
import {
  Logger,
  NewPropertyKind,
  NewSerializerMetadata,
  NewTypeStructure,
  PropertyKind,
  TypeStructure,
  UnknownTypeStructure
} from '..';
import { CustomError, ErrorCodes } from '../utils/CustomError';

export class TypeHandlerRegistry {
  private static instance: TypeHandlerRegistry;

  /** 所有已注册的处理器（按注册顺序） */
  private handlers: ITypeHandler[] = [];

  /** Kind到Handler的快速查找表 */
  private kindMap: Map<PropertyKind, ITypeHandler> = new Map();

  /** 类型名称到Handler的快速查找表（支持多个候选） */
  private nameMap: Map<string, ITypeHandler[]> = new Map();

  private constructor() {
  }

  /**
   * 获取单例实例
   */
  static getInstance(): TypeHandlerRegistry {
    if (!TypeHandlerRegistry.instance) {
      TypeHandlerRegistry.instance = new TypeHandlerRegistry();
    }
    return TypeHandlerRegistry.instance;
  }

  // ==================== 注册管理 ====================

  /**
   * 注册类型处理器
   * @param handler 类型处理器实例
   */
  register(handler: ITypeHandler): void {
    // 添加到列表
    this.handlers.push(handler);

    // 按优先级排序（优先级高的在前）
    this.handlers.sort((a, b) => b.priority - a.priority);

    // 更新Kind映射（只保留最高优先级）
    const existingHandler = this.kindMap.get(handler.kind);
    if (!existingHandler || handler.priority > existingHandler.priority) {
      this.kindMap.set(handler.kind, handler);
    }

    // 更新类型名称映射（支持多个候选）
    const typeName = this.extractTypeName(handler.kind);
    const candidates = this.nameMap.get(typeName) || [];
    candidates.push(handler);
    candidates.sort((a, b) => b.priority - a.priority);
    this.nameMap.set(typeName, candidates);
  }

  /**
   * 批量注册处理器
   * @param handlers 处理器数组
   */
  registerAll(handlers: ITypeHandler[]): void {
    handlers.forEach((handler) => this.register(handler));
  }

  // ==================== 处理器查找 ====================

  /**
   * 根据PropertyKind查找处理器
   * @param kind PropertyKind
   * @returns 对应的处理器，如果不存在返回undefined
   */
  getHandlerForKind(kind: PropertyKind): ITypeHandler {
    const handler = this.kindMap.get(kind);
    if (!handler) {
      // 理论上走不到这里来
      throw new CustomError(`No handler for kind: ${kind}`, ErrorCodes.HANDLER_NOT_FOUND);
    }
    return handler;
  }

  /**
   * 根据类型节点查找匹配的处理器
   * @param typeNode AST类型节点
   * @param context 上下文
   * @returns 匹配的处理器，如果没有匹配返回undefined
   */
  findHandler(typeNode: TypeNode, context: TypeContext): ITypeHandler | undefined {
    const typeName = typeNode.getText();

    // 策略1: 先尝试类型名称精确匹配
    const candidates = this.nameMap.get(this.normalizeTypeName(typeName));
    if (candidates && candidates.length > 0) {
      for (const handler of candidates) {
        if (handler.matches(typeNode, context)) {
          return handler;
        }
      }
    }

    // 策略2: 遍历所有处理器（按优先级顺序）
    for (const handler of this.handlers) {
      if (handler.matches(typeNode, context)) {
        return handler;
      }
    }

    Logger.warn(`No handler found for type: ${typeName}`);
    return undefined;
  }

  // ==================== 类型解析入口 ====================

  /**
   * 解析类型节点为类型结构
   * @param typeNode AST类型节点
   * @param context 类型上下文
   * @returns 类型结构
   */
  parseType(typeNode: TypeNode, context: TypeContext): TypeStructure {

    // 字面量类型检测：除了 null 和 undefined，其他字面量类型都不支持
    if (typeNode.getKind() === SyntaxKind.LiteralType) {
      const literal = typeNode.asKindOrThrow(SyntaxKind.LiteralType);
      const literalValue = literal.getLiteral();
      const literalKind = literalValue.getKind();

      // 允许 null 和 undefined 字面量
      if (literalKind !== SyntaxKind.NullKeyword && literalKind !== SyntaxKind.UndefinedKeyword) {
        throw new CustomError(
          `不支持字面量类型 '${typeNode.getText()}'（无论出现在何处）。\n` +
            `不支持的字面量类型包括：字符串字面量（如 'admin'）、数字字面量（如 123）、布尔字面量（如 true）。\n` +
            `即使在联合类型、Type 别名、泛型参数中使用字面量也不支持。\n` +
            `请使用基础类型：string、number、boolean 替代字面量类型。`,
          ErrorCodes.LITERAL_NOT_SOPPORT);
      }
    }

    // 处理 ParenthesizedType (括号类型)例如 (string|number)
    if (typeNode.getKind() === SyntaxKind.ParenthesizedType) {
      // 对于括号类型，我们解析其内部的类型
      const parenthesizedType = typeNode.asKindOrThrow(SyntaxKind.ParenthesizedType);
      const innerTypeNode = parenthesizedType.getTypeNode();

      // 递归解析括号内的类型
      return this.parseType(innerTypeNode, context);
    }

    const handler = this.findHandler(typeNode, context);
    if (!handler) {
      // 容错机制：找不到处理器时返回 UNKNOWN 类型
      // ClassAnalyzer 会检查是否有 @Transient 注解来决定如何处理
      const typeName = typeNode.getText();
      Logger.warn(`No handler found for type: ${typeName}, marking as UNKNOWN`);

      return {
        kind: PropertyKind.UNKNOWN,
        depth: 0,
        sourceText: typeName,
        args: [],
        dependencies: []
      };
    }

    return handler.parse(typeNode, context);
  }

  // ==================== 代码生成入口 ====================

  /**
   * 生成序列化器实例化代码
   * @param structure 类型结构
   * @returns 实例化代码字符串
   */
  generateInstantiation(structure: TypeStructure): string {
    const handler = this.getHandlerForKind(structure.kind);

    return handler.generateInstantiation(structure);
  }

  generateTypeKey(structure: TypeStructure): string {
    const handler = this.getHandlerForKind(structure.kind);

    return handler.generateTypeKey(structure);
  }

  // ==================== 辅助方法 ====================

  /**
   * 从PropertyKind提取类型名称
   * @param kind PropertyKind
   * @returns 类型名称
   * @example 'string' -> 'string', 'array' -> 'Array', 'collections.Array' -> 'Array'
   */
  private extractTypeName(kind: PropertyKind): string {
    // 处理collections.*类型
    if (kind.startsWith('collections.')) {
      return kind.split('.')[1];
    }

    // 基础类型直接返回
    return kind;
  }

  /**
   * 规范化类型名称（用于查找）
   * @param typeName 原始类型名称
   * @returns 规范化后的名称
   * @example 'Array<string>' -> 'Array', 'collections.Array<T>' -> 'Array'
   */
  private normalizeTypeName(typeName: string): string {
    // 移除泛型参数
    const withoutGenerics = typeName.split('<')[0].trim();

    // 处理collections.*
    if (withoutGenerics.startsWith('collections.')) {
      return withoutGenerics.split('.')[1];
    }

    return withoutGenerics;
  }
}

export type PriorityItem<T> = {
  item: T,
  priority: number
};

/**
 * 类型处理器注册中心
 */
export class NewTypeHandlerRegistry {
  private static instance: NewTypeHandlerRegistry;

  /**
   * 获取单例实例
   */
  public static getInstance(): NewTypeHandlerRegistry {
    if (!NewTypeHandlerRegistry.instance) {
      NewTypeHandlerRegistry.instance = new NewTypeHandlerRegistry();
    }
    return NewTypeHandlerRegistry.instance;
  }

  /** 所有已注册的解析器（按优先级从高到低排序） */
  private readonly priorityParsers: PriorityItem<ITypeParser>[] = [];

  /** PropertyKind 到 ITypeGenerator 的 map */
  private readonly generatorMap: Map<NewPropertyKind, ITypeGenerator<NewTypeStructure>> = new Map();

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
  registerGenerator<T extends NewTypeStructure>(generator: ITypeGenerator<T>): void {
    if (this.generatorMap.has(generator.kind)) {
      Logger.warn(`Generator for ${generator.kind} kind is already registered, please check.`);
    }
    this.generatorMap.set(generator.kind, generator);
  }

  /**
   * 批量注册类型生成器
   * @param generators 类型生成器数组
   */
  registerAllGenerators<T extends NewTypeStructure>(generators: readonly ITypeGenerator<T>[]): void {
    generators.forEach((generator) => this.registerGenerator(generator));
  }

  // ==================== 处理器查找 ====================

  /**
   * 根据 PropertyKind 查找类型生成器
   * @param kind PropertyKind
   * @returns 类型生成器
   */
  getGeneratorForKind<T extends NewTypeStructure>(kind: NewPropertyKind): ITypeGenerator<T> {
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
  parseType(typeNode: TypeNode, context: NewTypeContext): NewTypeStructure {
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
  getSerializerMetadata(structure: NewTypeStructure): NewSerializerMetadata {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getSerializerMetadata(structure);
  }

  /**
   * 获得需要导入的内置序列化器名称数组(如 ['ArraySerializer', 'DateSerializer'])
   * @param structure 类型结构
   * @return 需要导入的内置序列化器名称数组
   */
  getBuiltInSerializerImports(structure: NewTypeStructure): string[] {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getBuiltInSerializerImports(structure);
  }

  /**
   * 生成序列化器实例化代码
   * @param structure 类型结构
   * @returns 实例化代码字符串
   */
  generateInstantiation(structure: NewTypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateInstantiation(structure);
  }

  /**
   * 获得编码方法名(如 'encodeSerializableElement')
   * @param structure 类型结构
   * @return 编码方法名
   */
  getEncodeMethod(structure: NewTypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getEncodeMethod(structure);
  }

  /**
   * 获得解码方法名(如 'decodeSerializableElement')
   * @param structure 类型结构
   * @return 解码方法名
   */
  getDecodeMethod(structure: NewTypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getDecodeMethod(structure);
  }

  /**
   * 生成独立使用的类型声明
   * @param structure 类型结构
   * @returns 独立使用的类型声明
   */
  generateTypeDeclaration(structure: NewTypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateTypeDeclaration(structure);
  }

  /**
   * 生成可用于组成复合类型的类型声明
   * @param structure 类型结构
   * @returns 可用于组成复合类型的类型声明
   */
  generateComposableTypeDeclaration(structure: NewTypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateComposableTypeDeclaration(structure);
  }

  /**
   * 是否需要类型断言(字符串枚举等情况)
   * @param structure 类型结构
   * @return 需要类型断言
   */
  getNeedsTypeAssertion(structure: NewTypeStructure): boolean {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.getNeedsTypeAssertion(structure);
  }

  /**
   * 生成序列化器类型声明
   * @param structure 类型结构
   * @returns 序列化器类型声明
   */
  generateSerializerTypeDeclaration(structure: NewTypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateSerializerTypeDeclaration(structure);
  }

  /**
   * 生成类型键字符串
   * @param structure 类型结构
   * @returns 类型键字符串
   */
  generateTypeKey(structure: NewTypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateTypeKey(structure);
  }

  /**
   * 生成Sendable类型声明
   * @param structure 类型结构
   * @returns Sendable类型声明
   */
  generateSendableTypeDeclaration(structure: NewTypeStructure): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generateSendableTypeDeclaration(structure);
  }

  generatePropertyConversion(
    structure: NewTypeStructure,
    sourceValue: string,
    direction: ConversionDirection
  ): string {
    const generator = this.getGeneratorForKind(structure.kind);
    return generator.generatePropertyConversion(structure, sourceValue, direction);
  }
}