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

import { DecimalTypeStructure, NewPropertyKind } from '../../Types';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';

/**
 * Decimal 类型生成器
 */
class DecimalTypeGenerator extends BaseTypeGenerator<DecimalTypeStructure> {
  public readonly name = 'DecimalTypeGenerator';
  public readonly kind = NewPropertyKind.Decimal;

  getBuiltInSerializerImports(_structure: DecimalTypeStructure): string[] {
    return ['DecimalSerializer'];
  }

  generateTypeDeclaration(_structure: DecimalTypeStructure): string {
    return 'Decimal';
  }

  generateInstantiation(_structure: DecimalTypeStructure): string {
    return 'DecimalSerializer.INSTANCE';
  }

  getEncodeMethod(_structure: DecimalTypeStructure): string {
    return 'encodeSerializableElement';
  }

  getDecodeMethod(structure: DecimalTypeStructure): string {
    return 'deserialize';
  }

  generateComposableTypeDeclaration(structure: DecimalTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(_structure: DecimalTypeStructure): boolean {
    return false;
  }

  generateTypeKey(_structure: DecimalTypeStructure): string {
    return '\'Decimal\'';
  }

  generateSendableTypeDeclaration(structure: DecimalTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  generatePropertyConversion(
    _structure: DecimalTypeStructure,
    sourceValue: string,
    _direction: ConversionDirection
  ): string {
    return sourceValue;
  }
}

/**
 * 创建 Decimal 类型生成器
 * @return Decimal 类型生成器
 */
export function createDecimalTypeGenerator(): ITypeGenerator<DecimalTypeStructure> {
  return new DecimalTypeGenerator();
}