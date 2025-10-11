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

import { PropertyKind, TypeStructure, Logger } from '..';
import { ClassAnalyzer } from '../analyzers/ClassAnalyzer';

export class ConvertToSendableTypeUtil {
  static convertToSendableType(structure: TypeStructure): string {
    switch (structure.kind) {
      case PropertyKind.ARRAY:
        return this.convertArrayTypeFromStructure(structure);
      case PropertyKind.MAP:
        return this.convertMapTypeFromStructure(structure);
      case PropertyKind.SET:
        return this.convertSetTypeFromStructure(structure);
      case PropertyKind.OBJECT:
        return this.convertObjectTypeFromStructure(structure);
      case PropertyKind.UNION:
        return this.convertUnionTypeFromStructure(structure);
      case PropertyKind.OPTIONAL:
        return this.convertOptionalTypeFromStructure(structure);
      case PropertyKind.NULLABLE:
        return this.convertNullableTypeFromStructure(structure);
      case PropertyKind.ENUM:
      case PropertyKind.GENERIC:
      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
      case PropertyKind.NULL:
      case PropertyKind.UNDEFINED:
        return structure.sourceText;

      default:
        Logger.warn(`未知类型: ${structure.kind}, 使用原始类型`);
        return structure.sourceText;
    }
  }

  private static convertArrayTypeFromStructure(structure: TypeStructure): string {
    const elementType = this.convertToSendableType(structure.args![0]);

    return `collections.Array<${elementType}>`;
  }

  private static convertSetTypeFromStructure(structure: TypeStructure): string {
    const elementType = this.convertToSendableType(structure.args![0]);

    return `collections.Set<${elementType}>`;
  }

  private static convertMapTypeFromStructure(structure: TypeStructure): string {
    const keyType = this.convertToSendableType(structure.args![0]);
    const valueType = this.convertToSendableType(structure.args![1]);

    return `collections.Map<${keyType}, ${valueType}>`;
  }

  private static convertObjectTypeFromStructure(structure: TypeStructure): string {
    const classAnalysis = ClassAnalyzer.analyzeClass(structure.classDetails!.classDecl)
    if (classAnalysis.decorators.serializable?.generateSendable) {
      return `Sendable${structure.sourceText}`
    } else {
      return structure.sourceText;
    }
  }

  private static convertUnionTypeFromStructure(structure: TypeStructure): string {
    return structure.unionDetails!.map(member => this.convertToSendableType(member)).join(' | ')
  }

  private static convertOptionalTypeFromStructure(structure: TypeStructure): string {
    const innerType = this.convertToSendableType(structure.innerDetails!);

    // Optional类型保持联合形式: T | undefined
    return `${innerType} | undefined`;
  }

  private static convertNullableTypeFromStructure(structure: TypeStructure): string {
    const innerType = this.convertToSendableType(structure.innerDetails!);

    // Nullable类型保持联合形式: T | null
    return `${innerType} | null`;
  }
}