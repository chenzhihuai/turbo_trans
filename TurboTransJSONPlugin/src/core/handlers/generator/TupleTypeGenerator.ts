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

import { NewPropertyKind, TupleTypeStructure } from '../../Types';
import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';
import * as GeneratorUtil from './GeneratorUtil';

/**
 * 元组类型生成器
 */
class TupleTypeGenerator extends BaseTypeGenerator<TupleTypeStructure> {

  public readonly name = 'TupleHandler';
  public readonly kind = NewPropertyKind.TUPLE;

  getBuiltInSerializerImports(structure: TupleTypeStructure): string[] {
    return [
      this.getSerializerName(),
      ...GeneratorUtil.collectBuiltInSerializerImports(...structure.elements)
    ];
  }

  private getSerializerName(): string {
    return 'TupleSerializer';
  }

  generateTypeDeclaration(structure: TupleTypeStructure): string {
    const elementTypeDeclarations = GeneratorUtil.generateTypeDeclarations(structure.elements);
    return `[${elementTypeDeclarations.join(', ')}]`;
  }

  generateInstantiation(structure: TupleTypeStructure): string {
    const serializerName = this.getSerializerName();
    const elementSerializers = structure.elements.map(element => {
      return NewTypeHandlerRegistry.getInstance().generateInstantiation(element);
    });
    return `new ${serializerName}([${elementSerializers.join(', ')}])`;
  }

  getEncodeMethod(_structure: TupleTypeStructure): string {
    return 'encodeSerializableElement';
  }

  getDecodeMethod(_structure: TupleTypeStructure): string {
    return 'deserialize';
  }

  generateComposableTypeDeclaration(structure: TupleTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(_structure: TupleTypeStructure): boolean {
    return false;
  }

  generateTypeKey(structure: TupleTypeStructure): string {
    return `{ classKey: 'Tuple', ` +
      `genericTypes: [${GeneratorUtil.generateTypeKeys(structure.elements).join(', ')}] }`;
  }

  generateSendableTypeDeclaration(structure: TupleTypeStructure): string {
    const registry = NewTypeHandlerRegistry.getInstance();
    const elementSendableTypeDeclarations = structure.elements.map(element => {
      return registry.generateSendableTypeDeclaration(element);
    });
    return `[${elementSendableTypeDeclarations.join(', ')}]`;
  }

  generatePropertyConversion(
    _structure: TupleTypeStructure,
    sourceValue: string,
    _direction: ConversionDirection
  ): string {
    // 元组类型的转换无法在编译时确定具体类型，直接传递
    // 实际转换由运行时的具体类型决定
    return sourceValue;
  }
}

/**
 * 创建元组类型生成器
 * @return 元组类型生成器
 */
export function createTupleTypeGenerator(): ITypeGenerator<TupleTypeStructure> {
  return new TupleTypeGenerator();
}