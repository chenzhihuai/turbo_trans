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

import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';
import {
  NewPropertyKind, NewSerializerMetadata, TypeAliasStructure
} from '../../Types';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import * as GeneratorUtil from './GeneratorUtil';

/**
 * 类型别名生成器
 */
class TypeAliasGenerator extends BaseTypeGenerator<TypeAliasStructure> {

  public readonly name = 'TypeAliasGenerator';
  public readonly kind = NewPropertyKind.TYPE_ALIAS;

  getBuiltInSerializerImports(structure: TypeAliasStructure): string[] {
    return GeneratorUtil.collectBuiltInSerializerImports(structure.sourceTypeStructure);
  }

  generateTypeDeclaration(structure: TypeAliasStructure): string {
    return structure.typeAlias;
  }

  generateInstantiation(structure: TypeAliasStructure): string {
    return NewTypeHandlerRegistry.getInstance().generateInstantiation(structure.sourceTypeStructure);
  }

  getEncodeMethod(structure: TypeAliasStructure): string {
    return NewTypeHandlerRegistry.getInstance().getEncodeMethod(structure);
  }

  getDecodeMethod(structure: TypeAliasStructure): string {
    return NewTypeHandlerRegistry.getInstance().getDecodeMethod(structure);
  }

  generateComposableTypeDeclaration(structure: TypeAliasStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(structure: TypeAliasStructure): boolean {
    return NewTypeHandlerRegistry.getInstance().getNeedsTypeAssertion(structure);
  }

  generateTypeKey(structure: TypeAliasStructure): string {
    return NewTypeHandlerRegistry.getInstance().generateTypeKey(structure.sourceTypeStructure);
  }

  generateSendableTypeDeclaration(structure: TypeAliasStructure): string {
    return NewTypeHandlerRegistry.getInstance().generateSendableTypeDeclaration(structure.sourceTypeStructure);
  }

  generatePropertyConversion(
    structure: TypeAliasStructure,
    sourceValue: string,
    direction: ConversionDirection
  ): string {
    return NewTypeHandlerRegistry.getInstance().generatePropertyConversion(
      structure.sourceTypeStructure, sourceValue, direction);
  }

}

/**
 * 工厂函数
 */
export function createTypeAliasGenerator(): ITypeGenerator<TypeAliasStructure> {
  return new TypeAliasGenerator();
}