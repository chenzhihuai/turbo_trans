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

import { NewPropertyKind, NewSerializerMetadata, CustomSerializerEntryStructure } from '../../Types';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';
import * as GeneratorUtil from './GeneratorUtil';

/**
 * 自定义序列化器入口生成器
 */
class CustomSerializerEntryGenerator extends BaseTypeGenerator<CustomSerializerEntryStructure> {

  public readonly name = 'CustomSerializerEntryGenerator';
  public readonly kind = NewPropertyKind.CUSTOM_SERIALIZER_ENTRY;

  getBuiltInSerializerImports(structure: CustomSerializerEntryStructure): string[] {
    return [
      this.getSerializerName(structure),
      ...GeneratorUtil.collectBuiltInSerializerImports(structure.typeStructureWithoutWithParam)
    ];
  }

  private getSerializerName(structure: CustomSerializerEntryStructure): string {
    if (structure.usesClassGenericParameters()) {
      return `WithEntrySerializer`;
    } else {
      return `WithEntryContextualSerializer`;
    }
  }

  generateTypeDeclaration(structure: CustomSerializerEntryStructure): string {
    return NewTypeHandlerRegistry.getInstance().generateTypeDeclaration(structure.typeStructureWithoutWithParam);
  }

  generateInstantiation(structure: CustomSerializerEntryStructure): string {
    const typeArgumentStructures = structure.getTypeArgumentStructures();
    const registry = NewTypeHandlerRegistry.getInstance();
    if (structure.usesClassGenericParameters()) {
      const typeArgumentSerializerInstantiationsString =
        typeArgumentStructures.map(it => registry.generateInstantiation(it)).join(',\n');
      return `new WithEntrySerializer(${structure.withParam}, [${typeArgumentSerializerInstantiationsString}])`;
    } else {
      const typeArgumentTypeKeysString = GeneratorUtil.generateTypeKeys(typeArgumentStructures).join(', ');
      return `new WithEntryContextualSerializer(${structure.withParam}, [${typeArgumentTypeKeysString}])`;
    }
  }

  getEncodeMethod(_structure: CustomSerializerEntryStructure): string {
    return 'encodeSerializableElement';
  }

  getDecodeMethod(_structure: CustomSerializerEntryStructure): string {
    return 'deserialize';
  }

  generateComposableTypeDeclaration(structure: CustomSerializerEntryStructure): string {
    return NewTypeHandlerRegistry.getInstance().generateComposableTypeDeclaration(structure.typeStructureWithoutWithParam);
  }

  getNeedsTypeAssertion(_structure: CustomSerializerEntryStructure): boolean {
    return false;
  }

  generateTypeKey(structure: CustomSerializerEntryStructure): string {
    return NewTypeHandlerRegistry.getInstance().generateTypeKey(structure.typeStructureWithoutWithParam);
  }

  generateSendableTypeDeclaration(structure: CustomSerializerEntryStructure): string {
    return NewTypeHandlerRegistry.getInstance().generateSendableTypeDeclaration(structure.typeStructureWithoutWithParam);
  }

  generatePropertyConversion(
    structure: CustomSerializerEntryStructure,
    sourceValue: string,
    direction: ConversionDirection
  ): string {
    return NewTypeHandlerRegistry.getInstance().generatePropertyConversion(
      structure.typeStructureWithoutWithParam, sourceValue, direction);
  }
}

/**
 * 创建自定义序列化器入口生成器
 * @returns 自定义序列化器入口生成器
 */
export function createCustomSerializerEntryGenerator(): ITypeGenerator<CustomSerializerEntryStructure> {
  return new CustomSerializerEntryGenerator();
}