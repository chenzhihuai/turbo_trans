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

import { NewPropertyKind, DateTypeStructure } from '../../Types';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';

/**
 * 日期类型生成器
 */
class DateTypeGenerator extends BaseTypeGenerator<DateTypeStructure> {
  public readonly name = 'DateTypeGenerator';
  public readonly kind = NewPropertyKind.Date;

  getBuiltInSerializerImports(_structure: DateTypeStructure): string[] {
    return ['DateSerializer'];
  }

  generateTypeDeclaration(_structure: DateTypeStructure): string {
    return 'Date';
  }

  generateInstantiation(_structure: DateTypeStructure): string {
    return 'DateSerializer.INSTANCE';
  }

  getEncodeMethod(_structure: DateTypeStructure): string {
    return 'encodeSerializableElement';
  }

  getDecodeMethod(_structure: DateTypeStructure): string {
    return 'deserialize';
  }

  generateComposableTypeDeclaration(structure: DateTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(_structure: DateTypeStructure): boolean {
    return false;
  }

  generateTypeKey(_structure: DateTypeStructure): string {
    return '\'Date\'';
  }

  generateSendableTypeDeclaration(structure: DateTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  generatePropertyConversion(
    _structure: DateTypeStructure,
    sourceValue: string,
    _direction: ConversionDirection
  ): string {
    return sourceValue;
  }
}

/**
 * 创建日期类型生成器
 * @return 日期类型生成器
 */
export function createDateTypeGenerator(): ITypeGenerator<DateTypeStructure> {
  return new DateTypeGenerator();
}