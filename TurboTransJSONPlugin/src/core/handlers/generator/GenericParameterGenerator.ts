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

import { GenericParameterTypeStructure, NewPropertyKind } from '../../Types';
import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';
import { BaseTypeGenerator } from '../BaseTypeHandler';

export class GenericParameterGenerator extends BaseTypeGenerator<GenericParameterTypeStructure> {

  public readonly name = 'GenericHandler';
  public readonly kind = NewPropertyKind.GENERIC_PARAMETER;

  getBuiltInSerializerImports(_structure: GenericParameterTypeStructure): string[] {
    return [];
  }

  generateTypeDeclaration(structure: GenericParameterTypeStructure): string {
    return structure.genericParameterName;
  }

  generateInstantiation(structure: GenericParameterTypeStructure): string {
    const typeName = structure.genericParameterName;
    return `${typeName.toLowerCase()}Serializer`; // 如 T => tSerializer
  }

  getEncodeMethod(_structure: GenericParameterTypeStructure): string {
    return 'encodeSerializableElement';
  }

  getDecodeMethod(_structure: GenericParameterTypeStructure): string {
    return 'deserialize';
  }

  generateComposableTypeDeclaration(structure: GenericParameterTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(_structure: GenericParameterTypeStructure): boolean {
    return false;
  }

  generateTypeKey(structure: GenericParameterTypeStructure): string {
    return structure.genericParameterName; // 泛型参数的TypeKey就是参数名
  }

  generateSendableTypeDeclaration(structure: GenericParameterTypeStructure): string {
    // 泛型参数类型保持不变(泛型参数本身没有Sendable/非Sendable之分)
    return structure.genericParameterName;
  }

  generatePropertyConversion(
    structure: GenericParameterTypeStructure,
    sourceValue: string,
    direction: ConversionDirection
  ): string {
    if (direction === ConversionDirection.TO_SENDABLE) {
      return `((): ${structure.genericParameterName} => {
                const origin: ESObject = ${sourceValue};
                if (origin.toSendable) {
                  return origin.toSendable();
                } else {
                  return ${sourceValue}!;
                }
              })()`;
    } else {
      return `((): ${structure.genericParameterName} => {
                const sendable: ESObject = ${sourceValue};
                if (sendable.toOrigin) {
                  return sendable.toOrigin();
                } else {
                  return ${sourceValue}!;
                }
              })()`;
    }
  }
}

/**
 * 创建泛型参数生成器
 */
export function createGenericParameterGenerator(): ITypeGenerator<GenericParameterTypeStructure> {
  return new GenericParameterGenerator();
}