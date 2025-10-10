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
import { ClassDetails, EnumDetails, PropertyKind, TypeAnalysisResult, TypeDependency, TypeKind, TypeStructure } from '../index';
import { CustomTypeAnalyzer } from './CustomTypeAnalyzer';

export class SyntaxKindTypeAnalyzer {
  private static readonly ARRAY_TYPE_NAMES = new Set(['Array', 'ReadonlyArray']);
  private static readonly SET_TYPE_NAMES = new Set(['Set', 'ReadonlySet']);
  private static readonly MAP_TYPE_NAMES = new Set(['Map', 'ReadonlyMap']);
  private static readonly RECORD_TYPE_NAME = 'Record'
  private static readonly COLLECTIONS_ARRAY_TYPE_NAME = 'collections.Array'
  private static readonly COLLECTIONS_MAP_TYPE_NAME = 'collections.Map'
  private static readonly COLLECTIONS_SET_TYPE_NAME = 'collections.Set'

  /**
   * 解析TypeNode并返回完整的类型分析结果
   *
   * @param typeNode TypeScript AST类型节点
   * @param genericParams 泛型参数
   * @returns 完整的类型分析结果
   */
  public static analyzeType(typeNode: TypeNode, genericParams: string[]): TypeAnalysisResult {
    const result = this.parseTypeNode(typeNode, genericParams);
    return { kind: result.kind, structure: result, dependencies: result.dependencies};
  }
  /** 便捷方法：快速检查类型种类 */
  public static getTypeKind(typeNode: TypeNode, genericParams: string[]): PropertyKind {
    const result = this.analyzeType(typeNode, genericParams);
    return result.kind;
  }
  /** 便捷方法：获取类型依赖 */
  public static getTypeDependencies(typeNode: TypeNode, genericParams: string[]): TypeDependency[] {
    const result = this.analyzeType(typeNode, genericParams);
    return result.dependencies;
  }
  /** 便捷方法：获取类型中是否包含泛型参数 */
  public static containsGenericType(structure: TypeStructure): boolean {
    // 检查当前节点是否为泛型
    if (structure.kind === PropertyKind.GENERIC) {
      return true;
    }

    // 递归检查泛型参数（如 Array<T>, Map<K,V>）
    if (structure.args) {
      return structure.args.some(arg => this.containsGenericType(arg));
    }

    // 递归检查联合类型的成员（如 T | string | number）
    if (structure.unionDetails) {
      return structure.unionDetails.some(member => this.containsGenericType(member));
    }

    // 递归检查可选/可空类型的内部类型（如 T | undefined, T | null）
    if (structure.innerDetails) {
      return this.containsGenericType(structure.innerDetails);
    }

    return false;
  }

  private static parseTypeNode(typeNode: TypeNode, genericParams: string[]): TypeStructure {
    // 记录解析路径
    const kind = typeNode.getKind();

    // 根据SyntaxKind分发处理
    switch (kind) {
      // 基础类型
      case SyntaxKind.StringKeyword:
        return this.createPrimitiveStructure(PropertyKind.STRING, typeNode);
      case SyntaxKind.NumberKeyword:
        return this.createPrimitiveStructure(PropertyKind.NUMBER, typeNode);
      case SyntaxKind.BooleanKeyword:
        return this.createPrimitiveStructure(PropertyKind.BOOLEAN, typeNode);
      case SyntaxKind.BigIntKeyword:
        return this.createPrimitiveStructure(PropertyKind.BIGINT, typeNode);
      case SyntaxKind.UndefinedKeyword:
        return this.createPrimitiveStructure(PropertyKind.UNDEFINED, typeNode);
      // 数组类型 (T[])
      case SyntaxKind.ArrayType:
        return this.parseArrayType(typeNode, genericParams);
      // 类型引用 (Array<T>, Map<K,V>, Set<T>, 自定义类型)
      case SyntaxKind.TypeReference:
        return this.parseTypeReference(typeNode, genericParams);
      // 联合类型 (T | U)
      case SyntaxKind.UnionType:
        return this.parseUnionType(typeNode, genericParams);
      // 字面量类型 (null, "string", 123, true等)
      case SyntaxKind.LiteralType:
        return this.parseLiteralType(typeNode);
      // 函数类型 ((x: T) => U)
      case SyntaxKind.FunctionType:
        throw new Error(`不支持函数类型: ${typeNode.getText()}`);
      default:
        throw new Error(`不支持的SyntaxKind: ${SyntaxKind[kind]} (${kind})----${typeNode.getText()}`);
    }
  }
  /** 解析数组类型 (T[]) */
  private static parseArrayType(typeNode: TypeNode, genericParams: string[]): TypeStructure {
    const arrayType = typeNode.asKindOrThrow(SyntaxKind.ArrayType);
    const elementTypeNode = arrayType.getElementTypeNode();

    // 递归解析元素类型
    const elementStructure = this.parseTypeNode(elementTypeNode, genericParams);

    return {
      kind: PropertyKind.ARRAY,
      depth: 1 + elementStructure.depth,
      sourceText: typeNode.getText(),
      dependencies: elementStructure.dependencies,
      args: [elementStructure],
    };
  }
  /** 解析类型引用 (Array<T>, collections.Array<T>, Map<K,V>, collections.Map<K, V>, Set<T>, collections.Set<T>, 自定义类型) */
  private static parseTypeReference(typeNode: TypeNode, genericParams: string[]): TypeStructure {
    const typeRef = typeNode.asKindOrThrow(SyntaxKind.TypeReference);
    const typeName = typeRef.getTypeName().getText();
    const typeArgs = typeRef.getTypeArguments();

    // 检查是否为泛型参数
    if (genericParams.includes(typeName)) {
      return {
        kind: PropertyKind.GENERIC,
        depth: 0,
        sourceText: typeNode.getText(),
        dependencies: []
      };
    }

    // 检查是否为已知的泛型容器类型
    if (this.ARRAY_TYPE_NAMES.has(typeName)) {
      return this.parseGenericArray(typeArgs, typeNode, genericParams);
    }

    if (this.SET_TYPE_NAMES.has(typeName)) {
      return this.parseGenericSet(typeArgs, typeNode, genericParams);
    }

    if (this.MAP_TYPE_NAMES.has(typeName)) {
      return this.parseGenericMap(typeArgs, typeNode, genericParams);
    }

    if (this.RECORD_TYPE_NAME === typeName) {
      return this.parseGenericRecord(typeArgs, typeNode, genericParams);
    }

    if (this.COLLECTIONS_ARRAY_TYPE_NAME === typeName) {
      return this.parseGenericCollectionsArray(typeArgs, typeNode, genericParams);
    }

    if (this.COLLECTIONS_MAP_TYPE_NAME === typeName) {
      return this.parseGenericCollectionsMap(typeArgs, typeNode, genericParams);
    }

    if (this.COLLECTIONS_SET_TYPE_NAME === typeName) {
      return this.parseGenericCollectionsSet(typeArgs, typeNode, genericParams);
    }

    // 自定义类型
    return this.parseCustomType(typeArgs, typeNode, genericParams);
  }
  /** 解析泛型数组 (Array<T>, ReadonlyArray<T>) */
  private static parseGenericArray(typeArgs: TypeNode[], typeNode: TypeNode, genericParams: string[]): TypeStructure {
    if (typeArgs.length === 0) {
      throw new Error(`Array类型缺少元素类型参数: ${typeNode.getText()}`);
    }

    const elementTypeNode = typeArgs[0];
    const elementStructure = this.parseTypeNode(elementTypeNode, genericParams);

    return {
      kind: PropertyKind.ARRAY,
      depth: 1 + elementStructure.depth,
      sourceText: typeNode.getText(),
      dependencies: elementStructure.dependencies,
      args: [elementStructure]
    };
  }
  /** 解析泛型collections数组 (collections.Array<T>) */
  private static parseGenericCollectionsArray(typeArgs: TypeNode[], typeNode: TypeNode, genericParams: string[]): TypeStructure {
    if (typeArgs.length === 0) {
      throw new Error(`collections.Array类型缺少元素类型参数: ${typeNode.getText()}`);
    }

    const elementTypeNode = typeArgs[0];
    const elementStructure = this.parseTypeNode(elementTypeNode, genericParams);

    return {
      kind: PropertyKind.COLLECTIONS_ARRAY,
      depth: 1 + elementStructure.depth,
      sourceText: typeNode.getText(),
      dependencies: elementStructure.dependencies,
      args: [elementStructure]
    };
  }
  /** 解析泛型Set (Set<T>, ReadonlySet<T>) */
  private static parseGenericSet(typeArgs: TypeNode[], typeNode: TypeNode, genericParams: string[]): TypeStructure {
    if (typeArgs.length === 0) {
      throw new Error(`Set类型缺少元素类型参数: ${typeNode.getText()}`);
    }

    const elementTypeNode = typeArgs[0];
    const elementStructure = this.parseTypeNode(elementTypeNode, genericParams);

    return {
      kind: PropertyKind.SET,
      depth: 1 + elementStructure.depth,
      sourceText: typeNode.getText(),
      dependencies: elementStructure.dependencies,
      args: [elementStructure]
    };
  }
  /** 解析泛型collections.Set (collections.Set<T>) */
  private static parseGenericCollectionsSet(typeArgs: TypeNode[], typeNode: TypeNode, genericParams: string[]): TypeStructure {
    if (typeArgs.length === 0) {
      throw new Error(`collections.Set类型缺少元素类型参数: ${typeNode.getText()}`);
    }

    const elementTypeNode = typeArgs[0];
    const elementStructure = this.parseTypeNode(elementTypeNode, genericParams);

    return {
      kind: PropertyKind.COLLECTIONS_SET,
      depth: 1 + elementStructure.depth,
      sourceText: typeNode.getText(),
      dependencies: elementStructure.dependencies,
      args: [elementStructure]
    };
  }
  /** 解析泛型Map (Map<K,V>, ReadonlyMap<K,V>) */
  private static parseGenericMap(typeArgs: TypeNode[], typeNode: TypeNode, genericParams: string[]): TypeStructure {
    if (typeArgs.length < 2) {
      throw new Error(`Map类型需要键和值两个类型参数: ${typeNode.getText()}`);
    }

    const keyTypeNode = typeArgs[0];
    const valueTypeNode = typeArgs[1];

    const keyStructure = this.parseTypeNode(keyTypeNode, genericParams);
    const valueStructure = this.parseTypeNode(valueTypeNode, genericParams);

    const allDependencies = [...keyStructure.dependencies, ...valueStructure.dependencies];
    const maxDepth = Math.max(keyStructure.depth, valueStructure.depth);

    return {
      kind: PropertyKind.MAP,
      depth: 1 + maxDepth,
      sourceText: typeNode.getText(),
      dependencies: allDependencies,
      args: [keyStructure, valueStructure]
    };
  }
  /** 解析泛型collections.Map (collections.Map<K, V>) */
  private static parseGenericCollectionsMap(typeArgs: TypeNode[], typeNode: TypeNode, genericParams: string[]): TypeStructure {
    if (typeArgs.length < 2) {
      throw new Error(`Collections.Map类型需要键和值两个类型参数: ${typeNode.getText()}`);
    }

    const keyTypeNode = typeArgs[0];
    const valueTypeNode = typeArgs[1];

    const keyStructure = this.parseTypeNode(keyTypeNode, genericParams);
    const valueStructure = this.parseTypeNode(valueTypeNode, genericParams);

    const allDependencies = [...keyStructure.dependencies, ...valueStructure.dependencies];
    const maxDepth = Math.max(keyStructure.depth, valueStructure.depth);

    return {
      kind: PropertyKind.COLLECTIONS_MAP,
      depth: 1 + maxDepth,
      sourceText: typeNode.getText(),
      dependencies: allDependencies,
      args: [keyStructure, valueStructure]
    };
  }
  /** 解析泛型Record (Record<K,V>) */
  private static parseGenericRecord(typeArgs: TypeNode[], typeNode: TypeNode, genericParams: string[]): TypeStructure {
    if (typeArgs.length < 2) {
      throw new Error(`Record类型需要键和值两个类型参数: ${typeNode.getText()}`);
    }

    const keyTypeNode = typeArgs[0];
    const valueTypeNode = typeArgs[1];

    const keyStructure = this.parseTypeNode(keyTypeNode, genericParams);
    const valueStructure = this.parseTypeNode(valueTypeNode, genericParams);

    const allDependencies = [...keyStructure.dependencies, ...valueStructure.dependencies];
    const maxDepth = Math.max(keyStructure.depth, valueStructure.depth);

    return {
      kind: PropertyKind.RECORD,
      depth: 1 + maxDepth,
      sourceText: typeNode.getText(),
      dependencies: allDependencies,
      args: [keyStructure, valueStructure]
    };
  }
  /** 解析自定义类型 */
  private static parseCustomType(typeArgs: TypeNode[], typeNode: TypeNode, genericParams: string[]): TypeStructure {
    const dependencies: TypeDependency[] = [];
    // 如果有泛型参数，递归解析它们
    const args: TypeStructure[] = typeArgs.map((arg) => {
      const argStructure = this.parseTypeNode(arg, genericParams)
      dependencies.push(...argStructure.dependencies)
      return argStructure
    })
    const typeRef = typeNode.asKindOrThrow(SyntaxKind.TypeReference);
    const typeName = typeRef.getTypeName().getText();

    const typeDependency = CustomTypeAnalyzer.getInstance().findDefinition(typeName, typeRef.getSourceFile())

    if (!typeDependency) {
      throw new Error('未知类型' + typeNode.getText());
    }

    if (typeDependency.typeKind === TypeKind.ENUM) {
      return this.createEnumStructure(typeDependency)
    }
    let depth = 0
    if (args.length > 0) {
      const maxDepth = Math.max(...args.map(args => args.depth))
      depth = 1 + maxDepth
    }

    return {
      kind: PropertyKind.OBJECT,
      depth: depth,
      sourceText: typeNode.getText(),
      classDetails: typeDependency.details as ClassDetails,
      dependencies: [typeDependency, ...dependencies],
      args: args
    };
  }
  /** 解析联合类型 (T | U) */
  private static parseUnionType(typeNode: TypeNode, genericParams: string[]): TypeStructure {
    const unionType = typeNode.asKindOrThrow(SyntaxKind.UnionType);
    const memberTypes = unionType.getTypeNodes();

    // 检查是否为可选类型模式 (T | undefined)
    if (memberTypes.length === 2) {
      const hasUndefined = memberTypes.some(t => t.getKind() === SyntaxKind.UndefinedKeyword);
      const hasNull = memberTypes.some(t =>
        t.getKind() === SyntaxKind.LiteralType && t.getText() === 'null'
      );

      if (hasUndefined || hasNull) {
        const nonNullUndefinedType = memberTypes.find(t =>
          t.getKind() !== SyntaxKind.UndefinedKeyword &&
          !(t.getKind() === SyntaxKind.LiteralType && t.getText() === 'null')
        );

        if (nonNullUndefinedType) {
          const innerStructure = this.parseTypeNode(nonNullUndefinedType, genericParams);
          const kind = hasUndefined ? PropertyKind.OPTIONAL : PropertyKind.NULLABLE;

          return {
            kind,
            depth: innerStructure.depth + 1,
            sourceText: typeNode.getText(),
            dependencies: innerStructure.dependencies,
            innerDetails: innerStructure
          };
        }
      }
    }

    // 处理普通联合类型
    const members: TypeStructure[] = [];
    const allDependencies: TypeDependency[] = [];

    for (const memberType of memberTypes) {
      const memberStructure = this.parseTypeNode(memberType, genericParams);
      members.push(memberStructure);
      allDependencies.push(...memberStructure.dependencies);
    }

    return {
      kind: PropertyKind.UNION,
      depth: 0,
      sourceText: typeNode.getText(),
      dependencies: [...allDependencies], // 去重
      unionDetails: members
    };
  }
  /** 解析字面量类型 */
  private static parseLiteralType(typeNode: TypeNode): TypeStructure {
    const literalText = typeNode.getText();

    // 特殊处理 null
    if (literalText === 'null') {
      return this.createPrimitiveStructure(PropertyKind.NULL, typeNode);
    }

    // 其他字面量类型通常不被序列化框架支持
    throw new Error(`不支持字面量类型: ${literalText}`);
  }
  /** 创建基础类型结构 */
  private static createPrimitiveStructure(kind: PropertyKind, typeNode: TypeNode): TypeStructure {
    return {
      kind,
      depth: 0,
      sourceText: typeNode.getText(),
      dependencies: []
    };
  }
  /** 创建枚举类型结构 */
  private static createEnumStructure(typeDependency: TypeDependency): TypeStructure {
    return {
      kind: PropertyKind.ENUM,
      depth: 0,
      sourceText: typeDependency.typeName,
      enumDetails: typeDependency.details as EnumDetails,
      dependencies: [typeDependency]
    };
  }
}