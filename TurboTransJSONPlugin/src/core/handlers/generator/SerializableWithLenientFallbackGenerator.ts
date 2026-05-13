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

import { NewPropertyKind, SerializableWithLenientFallbackTypeStructure } from '../../Types';
import { CustomError, ErrorCodes } from '../../utils/CustomError';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';

/**
 * `@Serializable.with` 选项宽容模式回降生成器
 */
class SerializableWithLenientFallbackGenerator extends BaseTypeGenerator<SerializableWithLenientFallbackTypeStructure> {
  public readonly name = 'SerializableWithLenientFallbackGenerator';
  public readonly kind = NewPropertyKind.SERIALIZABLE_WITH_LENIENT_FALLBACK;

  getBuiltInSerializerImports(_structure: SerializableWithLenientFallbackTypeStructure): string[] {
    return [];
  }

  generateTypeDeclaration(structure: SerializableWithLenientFallbackTypeStructure): string {
    return structure.sourceText;
  }

  generateInstantiation(structure: SerializableWithLenientFallbackTypeStructure): string {
    return this.throwTypeCannotBeUsedWithCustomSerializerFactoryError(structure);
  }

  private throwTypeCannotBeUsedWithCustomSerializerFactoryError(
    structure: SerializableWithLenientFallbackTypeStructure
  ): never {
    throw new CustomError(
      `Unrecognized type \`${structure.sourceText}\` cannot be used with a custom serializer factory, ` +
      `please use a custom serializer instead.`,
      ErrorCodes.TYPE_NOT_SUPPORT
    );
  }

  getEncodeMethod(structure: SerializableWithLenientFallbackTypeStructure): string {
    return this.throwTypeCannotBeUsedWithCustomSerializerFactoryError(structure);
  }

  getDecodeMethod(structure: SerializableWithLenientFallbackTypeStructure): string {
    return this.throwTypeCannotBeUsedWithCustomSerializerFactoryError(structure);
  }

  generateComposableTypeDeclaration(structure: SerializableWithLenientFallbackTypeStructure): string {
    const typeDeclaration = this.generateTypeDeclaration(structure);
    if (structure.isFunctionType) {
      return `(${typeDeclaration})`;
    }
    return typeDeclaration;
  }

  getNeedsTypeAssertion(_structure: SerializableWithLenientFallbackTypeStructure): boolean {
    return false;
  }

  generateTypeKey(structure: SerializableWithLenientFallbackTypeStructure): string {
    return this.throwTypeCannotBeUsedWithCustomSerializerFactoryError(structure);
  }

  generateSendableTypeDeclaration(structure: SerializableWithLenientFallbackTypeStructure): string {
    return this.throwTypeCannotBeUsedWithCustomSerializerFactoryError(structure);
  }

  generatePropertyConversion(
    structure: SerializableWithLenientFallbackTypeStructure,
    _sourceValue: string,
    _direction: ConversionDirection
  ): string {
    return this.throwTypeCannotBeUsedWithCustomSerializerFactoryError(structure);
  }
}

/**
 * 创建 `@Serializable.with` 选项宽容模式回降生成器
 * @return `@Serializable.with` 选项宽容模式回降生成器
 */
export function createSerializableWithLenientFallbackGenerator(

): ITypeGenerator<SerializableWithLenientFallbackTypeStructure> {
  return new SerializableWithLenientFallbackGenerator();
}