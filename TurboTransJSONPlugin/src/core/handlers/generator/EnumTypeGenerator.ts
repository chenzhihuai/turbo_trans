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

import { EnumTypeStructure, NewPropertyKind } from '../../Types';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { ITypeGenerator } from '../ITypeHandler';

/**
 * 枚举类型生成器
 */
export class EnumTypeGenerator extends BaseTypeGenerator<EnumTypeStructure> {
  public readonly name = 'EnumTypeGenerator';
  public readonly kind = NewPropertyKind.ENUM;

  getBuiltInSerializerImports(_structure: EnumTypeStructure): string[] {
    return ['EnumSerializer'];
  }

  generateTypeDeclaration(structure: EnumTypeStructure): string {
    return structure.enumName;
  }

  generateInstantiation(structure: EnumTypeStructure): string {
    const enumType = structure.enumDetails.valueType;
    const enumMembers = structure.enumDetails.members.map(member =>
      `['${member.name}', ${member.literalValue}]`
    ).join(', ');
    return `new EnumSerializer<${enumType}>('${structure.enumName}', [${enumMembers}])`;
  }

  getEncodeMethod(_structure: EnumTypeStructure): string {
    return 'encodeSerializableElement';
  }

  getDecodeMethod(_structure: EnumTypeStructure): string {
    return 'deserialize';
  }

  generateComposableTypeDeclaration(structure: EnumTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(structure: EnumTypeStructure): boolean {
    const valueType = structure.enumDetails.valueType;
    return valueType === 'string';
  }

  generateTypeKey(structure: EnumTypeStructure): string {
    // 枚举类型的TypeKey就是枚举名称本身
    return structure.enumName;
  }

  generateSerializerParameter(structure: EnumTypeStructure): string {
    // 以 enum Sport { Running, Walking } 为例, 序列化器类型应该声明为 `Serializer<number>` 而不是 `Serializer<Sport>`
    // 后者无法接受 EnumSerializer 的实例
    return structure.enumDetails.valueType;
  }

  generateSendableTypeDeclaration(structure: EnumTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  generatePropertyConversion(_structure: EnumTypeStructure, sourceValue: string): string {
    // 枚举值在两个方向都直接传递，不需要转换
    return sourceValue;
  }
}

/**
 * 创建枚举类型生成器
 * @return 枚举类型生成器
 */
export function createEnumTypeGenerator(): ITypeGenerator<EnumTypeStructure> {
  return new EnumTypeGenerator();
}