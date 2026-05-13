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

import { GenericContainerPropertyKind, GenericContainerTypeStructure, NewPropertyKind } from '../../Types';
import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { CustomError, ErrorCodes } from '../../utils/CustomError';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';
import * as GeneratorUtil from './GeneratorUtil';

abstract class BaseGenericContainerTypeGenerator extends BaseTypeGenerator<GenericContainerTypeStructure> {
  abstract readonly name: string;
  abstract readonly kind: GenericContainerPropertyKind;
  abstract readonly argsCount: 1 | 2; // 泛型参数数量

  getBuiltInSerializerImports(structure: GenericContainerTypeStructure): string[] {
    const serializerName = this.getSerializerName(structure);
    return [
      serializerName,
      ...GeneratorUtil.collectBuiltInSerializerImports(...structure.typeArguments)
    ];
  }

  protected abstract getSerializerName(structure: GenericContainerTypeStructure): string;

  generateSerializerTypeDeclaration(structure: GenericContainerTypeStructure): string {
    this.checkGenericParameterCount(structure);
    return super.generateSerializerTypeDeclaration(structure);
  }

  private checkGenericParameterCount(structure: GenericContainerTypeStructure): void | never {
    if (structure.typeArguments.length !== this.argsCount) {
      throw new CustomError(
        `${this.name}: expected ${this.argsCount} type argument(s), got ${structure.typeArguments.length}`,
        ErrorCodes.GENERIC_NOT_MATCH
      );
    }
  }

  generateTypeDeclaration(structure: GenericContainerTypeStructure): string {
    const typeArgumentTypeDeclarations = GeneratorUtil.generateTypeDeclarations(structure.typeArguments);
    return `${this.getTypeName(structure)}<${typeArgumentTypeDeclarations.join(', ')}>`;
  }

  protected abstract getTypeName(structure: GenericContainerTypeStructure): string;

  generateInstantiation(structure: GenericContainerTypeStructure): string {
    this.checkGenericParameterCount(structure);
    const registry = NewTypeHandlerRegistry.getInstance();
    const serializerName = this.getSerializerName(structure);
    const serializerTypeArgument = GeneratorUtil.generateTypeDeclarations(structure.typeArguments).join(', ');
    const genericSerializers = structure.typeArguments.map(it => {
      return registry.generateInstantiation(it);
    }).join(', ');
    return `new ${serializerName}<${serializerTypeArgument}>(${genericSerializers})`;
  }

  getEncodeMethod(_structure: GenericContainerTypeStructure): string {
    return 'encodeSerializableElement';
  }

  getDecodeMethod(_structure: GenericContainerTypeStructure): string {
    return 'deserialize';
  }

  generateComposableTypeDeclaration(structure: GenericContainerTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(_structure: GenericContainerTypeStructure): boolean {
    return false;
  }

  generateTypeKey(structure: GenericContainerTypeStructure): string {
    this.checkGenericParameterCount(structure);
    return `{ classKey: ${this.getRawTypeKeyString()}, ` +
      `genericTypes: [${GeneratorUtil.generateTypeKeys(structure.typeArguments).join(', ')}] }`;
  }

  /**
   * 获得类型键字符串（如 'Array', 'Set', 'Map'）
   * 子类实现具体的类型键
   */
  protected abstract getRawTypeKeyString(): string;

  generateSendableTypeDeclaration(structure: GenericContainerTypeStructure): string {
    this.checkGenericParameterCount(structure);
    const genericSendableTypeDeclarations =
      GeneratorUtil.generateSendableTypeDeclarations(structure.typeArguments).join(', ');
    return `${this.getSendableContainerName()}<${genericSendableTypeDeclarations}>`;
  }

  /**
   * 获取Sendable容器名称（如 'collections.Array', 'collections.Map'）
   * 子类可覆盖自定义Sendable容器名称
   */
  protected abstract getSendableContainerName(): string;

  generatePropertyConversion(
    _structure: GenericContainerTypeStructure,
    sourceValue: string,
    direction: ConversionDirection
  ): string {
    if (direction === ConversionDirection.TO_SENDABLE) {
      // 普通容器 -> Sendable容器
      return this.generateToSendableConversion(sourceValue);
    } else {
      // Sendable容器 -> 普通容器
      return this.generateToOriginConversion(sourceValue);
    }
  }

  /**
   * 生成 TO_SENDABLE 转换代码
   * 子类可覆盖自定义转换逻辑
   */
  protected generateToSendableConversion(sourceValue: string): string {
    const sendableContainer = this.getSendableContainerName();
    if (this.argsCount === 1) {
      // Array/Set: new collections.Array(...this.items)
      return `new ${sendableContainer}(...${sourceValue})`;
    } else {
      // Map: new collections.Map(this.data.entries())
      return `new ${sendableContainer}(${sourceValue}.entries())`;
    }
  }

  /**
   * 生成 TO_ORIGIN 转换代码
   * 子类可覆盖自定义转换逻辑
   */
  protected generateToOriginConversion(sourceValue: string): string {
    const originContainer = this.getOriginContainerName();
    if (this.argsCount === 1) {
      // collections.Array/Set -> Array/Set: new Array(...this.items)
      return `new ${originContainer}(...${sourceValue})`;
    } else {
      // collections.Map -> Map: new Map(this.data.entries())
      return `new ${originContainer}(${sourceValue}.entries())`;
    }
  }

  /**
   * 获取原始容器名称（如 'Array', 'Map', 'Set'）
   * 子类可覆盖自定义原始容器名称
   */
  protected abstract getOriginContainerName(): string;
}

class ArrayTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'ArrayTypeGenerator';
  public readonly kind = NewPropertyKind.ARRAY;
  public readonly argsCount = 1;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'ArraySerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'Array\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'Array';
  }

  protected getSendableContainerName(): string {
    return 'collections.Array';
  }

  protected getOriginContainerName(): string {
    return 'Array';
  }
}

class MapTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'MapTypeGenerator';
  public readonly kind = NewPropertyKind.MAP;
  public readonly argsCount = 2;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'MapSerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'Map\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'Map';
  }

  protected getSendableContainerName(): string {
    return 'collections.Map';
  }

  protected getOriginContainerName(): string {
    return 'Map';
  }
}

class SetTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'SetTypeGenerator';
  public readonly kind = NewPropertyKind.SET;
  public readonly argsCount = 1;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'SetSerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'Set\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'Set';
  }

  protected getSendableContainerName(): string {
    return 'collections.Set';
  }

  protected getOriginContainerName(): string {
    return 'Set';
  }
}

class RecordTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'RecordTypeGenerator';
  public readonly kind = NewPropertyKind.RECORD;
  public readonly argsCount = 2;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'RecordSerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'Record\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'Record';
  }

  protected getSendableContainerName(): string {
    return 'collections.Map';
  }

  protected getOriginContainerName(): string {
    return 'Map';
  }
}

class CollectionsArrayTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'CollectionsArrayTypeGenerator';
  public readonly kind = NewPropertyKind.COLLECTIONS_ARRAY;
  public readonly argsCount = 1;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'CollectionsArraySerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'collections.Array\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'collections.Array';
  }

  protected getSendableContainerName(): string {
    return 'collections.Array';
  }

  protected getOriginContainerName(): string {
    return 'collections.Array';
  }
}

class CollectionsSetTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'CollectionsSetTypeGenerator';
  public readonly kind = NewPropertyKind.COLLECTIONS_SET;
  public readonly argsCount = 1;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'CollectionsSetSerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'collections.Set\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'collections.Set';
  }

  protected getSendableContainerName(): string {
    return 'collections.Set';
  }

  protected getOriginContainerName(): string {
    return 'collections.Set';
  }
}

class CollectionsMapTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'CollectionsMapTypeGenerator';
  public readonly kind = NewPropertyKind.COLLECTIONS_MAP;
  public readonly argsCount = 2;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'CollectionsMapSerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'collections.Map\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'collections.Map';
  }

  protected getSendableContainerName(): string {
    return 'collections.Map';
  }

  protected getOriginContainerName(): string {
    return 'collections.Map';
  }
}

class ArrayListTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'ArrayListTypeGenerator';
  public readonly kind = NewPropertyKind.ARRAY_LIST;
  public readonly argsCount = 1;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'ArrayListSerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'ArrayList\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'ArrayList';
  }

  protected getSendableContainerName(): string {
    throw new CustomError('toSendable ArrayList type is not supported.', ErrorCodes.TYPE_NOT_SUPPORT);
  }

  protected getOriginContainerName(): string {
    throw new CustomError('toOrigin ArrayList type is not supported.', ErrorCodes.TYPE_NOT_SUPPORT);
  }
}

class HashMapTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'HashMapTypeGenerator';
  public readonly kind = NewPropertyKind.HASH_MAP;
  public readonly argsCount = 2;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'HashMapSerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'HashMap\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'HashMap';
  }

  protected getSendableContainerName(): string {
    throw new CustomError('toSendable HashMap type is not supported.', ErrorCodes.TYPE_NOT_SUPPORT);
  }

  protected getOriginContainerName(): string {
    throw new CustomError('toOrgin HashMap type is not supported.', ErrorCodes.TYPE_NOT_SUPPORT);
  }
}

class HashSetTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'HashSetTypeGenerator';
  public readonly kind = NewPropertyKind.HASH_SET;
  public readonly argsCount = 1;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'HashSetSerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'HashSet\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'HashSet';
  }

  protected getSendableContainerName(): string {
    throw new CustomError('toSendable HashSet type is not supported.', ErrorCodes.TYPE_NOT_SUPPORT);
  }

  protected getOriginContainerName(): string {
    throw new CustomError('toOrigin HashSet type is not supported.', ErrorCodes.TYPE_NOT_SUPPORT);
  }
}

class ListTypeGenerator extends BaseGenericContainerTypeGenerator {
  public readonly name = 'ListTypeGenerator';
  public readonly kind = NewPropertyKind.LIST;
  public readonly argsCount = 1;

  protected getSerializerName(_structure: GenericContainerTypeStructure): string {
    return 'ListSerializer';
  }

  protected getRawTypeKeyString(): string {
    return '\'List\'';
  }

  protected getTypeName(_structure: GenericContainerTypeStructure): string {
    return 'List';
  }

  protected getSendableContainerName(): string {
    throw new CustomError('toSendable List type is not supported.', ErrorCodes.TYPE_NOT_SUPPORT);
  }

  protected getOriginContainerName(): string {
    throw new CustomError('toOrigin List type is not supported.', ErrorCodes.TYPE_NOT_SUPPORT);
  }
}

/**
 * 创建所有泛型容器生成器数组
 * @returns 所有泛型容器生成器数组
 */
export function createGenericContainerGenerators(): ITypeGenerator<GenericContainerTypeStructure>[] {
  return [
    new ArrayTypeGenerator(),
    new SetTypeGenerator(),
    new MapTypeGenerator(),
    new RecordTypeGenerator(),
    new CollectionsArrayTypeGenerator(),
    new CollectionsSetTypeGenerator(),
    new CollectionsMapTypeGenerator(),
    new ArrayListTypeGenerator(),
    new HashMapTypeGenerator(),
    new HashSetTypeGenerator(),
    new ListTypeGenerator()
  ];
}