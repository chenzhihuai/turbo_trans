/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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

import { ArrayTypeNode, SyntaxKind, TypeNode, TypeReferenceNode } from 'ts-morph';
import {
  GenericContainerPropertyKind,
  GenericContainerTypeStructure,
  NewPropertyKind,
  TypeDependency,
  NewTypeStructure
} from '../../Types';
import { ITypeParser, NewTypeContext } from '../ITypeHandler';
import { CustomError, ErrorCodes } from '../../utils/CustomError';
import { Logger } from '../../logger/Logger';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';
import { CustomTypeAnalyzer } from '../../analyzers/CustomTypeAnalyzer';

/**
 * 数组类型简写解析器
 */
class ArrayTypeShorthandParser implements ITypeParser {
  public readonly name = 'ArrayTypeShorthandParser';

  parse(typeNode: TypeNode, context: NewTypeContext): GenericContainerTypeStructure | undefined {
    if (!typeNode.isKind(SyntaxKind.ArrayType)) {
      return undefined;
    }
    // 数组字面量语法: T[]
    return this.parseArrayTypeShorthand(typeNode, context);
  }

  private parseArrayTypeShorthand(typeNode: ArrayTypeNode, context: NewTypeContext): GenericContainerTypeStructure {
    const elementTypeNode = typeNode.getElementTypeNode();
    const elementStructure = NewTypeHandlerRegistry.getInstance().parseType(elementTypeNode, context);
    return new GenericContainerTypeStructure(
      NewPropertyKind.ARRAY,
      [],
      [elementStructure],
      typeNode.getText()
    );
  }
}

abstract class BaseTypeReferenceGenericContainerTypeParser implements ITypeParser {
  abstract readonly name: string;
  /**
   * 支持的类型名称，如 ['Array'], ['Map'], ['collections.Array']
   */
  abstract readonly typeNames: readonly string[];
  /**
   * 泛型参数数量
   */
  abstract readonly argsCount: 1 | 2;
  /**
   * 解析成的属性类别
   */
  abstract readonly kind: GenericContainerPropertyKind;

  parse(typeNode: TypeNode, context: NewTypeContext): GenericContainerTypeStructure | undefined {
    // 支持泛型语法: Array<T>, Map<K,V>, collections.Array<T>
    if (!typeNode.isKind(SyntaxKind.TypeReference)) {
      return undefined;
    }
    const nodeTypeName = typeNode.getTypeName().getText();
    if (!this.typeNames.includes(nodeTypeName)) {
      return undefined;
    }
    // 处理泛型语法: Array<T>, Map<K,V>
    return this.parseTypeStructure(typeNode, context, nodeTypeName);
  }

  private parseTypeStructure(
    typeNode: TypeReferenceNode,
    context: NewTypeContext,
    nodeTypeName: string
  ): GenericContainerTypeStructure {
    const typeArgNodes = typeNode.getTypeArguments();
    if (typeArgNodes.length !== this.argsCount) {
      throw new CustomError(
        `${this.name} expects ${this.argsCount} type argument(s), got ${typeArgNodes.length}`,
        ErrorCodes.GENERIC_NOT_MATCH
      );
    }

    const registry = NewTypeHandlerRegistry.getInstance();
    const typeArgumentStructures: readonly NewTypeStructure[] = typeArgNodes.map((typeArgNode) => {
      Logger.debug(`${this.name} parse: ${typeNode.getText()} -> ${typeNode.getKind()}`);
      return registry.parseType(typeArgNode, context);
    });
    return new GenericContainerTypeStructure(
      this.kind,
      this.getDirectDependencies(typeNode, nodeTypeName),
      typeArgumentStructures,
      typeNode.getText()
    );
  }

  private getDirectDependencies(typeNode: TypeNode, nodeTypeName: string): TypeDependency[] {
    const typeDependency = CustomTypeAnalyzer.getInstance().findDefinition(nodeTypeName, typeNode.getSourceFile());
    if (typeDependency === null) {
      return [];
    }
    return [typeDependency];
  }

}

class ArrayTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'ArrayTypeParser';
  public readonly typeNames = ['Array'];
  public readonly argsCount = 1;
  public readonly kind = NewPropertyKind.ARRAY;
}

class MapTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'MapTypeParser';
  public readonly typeNames = ['Map'];
  public readonly argsCount = 2;
  public readonly kind = NewPropertyKind.MAP;
}

class SetTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'SetTypeParser';
  public readonly typeNames = ['Set'];
  public readonly argsCount = 1;
  public readonly kind = NewPropertyKind.SET;
}

class RecordTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'RecordTypeParser';
  public readonly typeNames = ['Record'];
  public readonly argsCount = 2;
  public readonly kind = NewPropertyKind.RECORD;
}

class CollectionsArrayTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'CollectionsArrayTypeParser';
  public readonly typeNames = ['collections.Array'];
  public readonly argsCount = 1;
  public readonly kind = NewPropertyKind.COLLECTIONS_ARRAY;
}

class CollectionsSetTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'CollectionsSetTypeParser';
  public readonly typeNames = ['collections.Set'];
  public readonly argsCount = 1;
  public readonly kind = NewPropertyKind.COLLECTIONS_SET;
}

class CollectionsMapTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'CollectionsMapTypeParser';
  public readonly typeNames = ['collections.Map'];
  public readonly argsCount = 2;
  public readonly kind = NewPropertyKind.COLLECTIONS_MAP;
}

class ArrayListTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'ArrayListTypeParser';
  public readonly typeNames = ['ArrayList'];
  public readonly argsCount = 1;
  public readonly kind = NewPropertyKind.ARRAY_LIST;
}

class HashMapTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'HashMapTypeParser';
  public readonly typeNames = ['HashMap'];
  public readonly argsCount = 2;
  public readonly kind = NewPropertyKind.HASH_MAP;
}

class HashSetTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'HashSetTypeParser';
  public readonly typeNames = ['HashSet'];
  public readonly argsCount = 1;
  public readonly kind = NewPropertyKind.HASH_SET;
}

class ListTypeParser extends BaseTypeReferenceGenericContainerTypeParser {
  public readonly name = 'ListTypeParser';
  public readonly typeNames = ['List'];
  public readonly argsCount = 1;
  public readonly kind = NewPropertyKind.LIST;
}

/**
 * 创建泛型容器类型解析器数组
 * @returns 泛型容器类型解析器数组
 */
export function createGenericContainerParsers(): ITypeParser[] {
  return [
    new ArrayTypeShorthandParser(),
    new ArrayTypeParser(),
    new SetTypeParser(),
    new MapTypeParser(),
    new RecordTypeParser(),
    new CollectionsArrayTypeParser(),
    new CollectionsSetTypeParser(),
    new CollectionsMapTypeParser(),
    new ArrayListTypeParser(),
    new HashMapTypeParser(),
    new HashSetTypeParser(),
    new ListTypeParser()
  ];
}