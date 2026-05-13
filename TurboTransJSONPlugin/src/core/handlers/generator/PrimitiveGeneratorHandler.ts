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

import { PrimitiveTypeStructure, NewPropertyKind } from '../../Types';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { ITypeGenerator } from '../ITypeHandler';

abstract class BasePrimitiveTypeGenerator extends BaseTypeGenerator<PrimitiveTypeStructure> {
  public abstract readonly name: string;
  public abstract readonly kind: NewPropertyKind;

  getBuiltInSerializerImports(structure: PrimitiveTypeStructure): string[] {
    return [this.getSerializerName(structure)];
  }

  protected getSerializerName(structure: PrimitiveTypeStructure): string {
    return `${this.getCapitalizedTypeName(structure)}Serializer`;
  }

  protected getCapitalizedTypeName(structure: PrimitiveTypeStructure): string {
    const typeName = this.getTypeName(structure);
    return this.capitalize(typeName);
  }

  protected capitalize(value: string): string {
    switch (value.length) {
      case 0:
        return value;
      case 1:
        return value.toUpperCase();
      default:
        const firstChar = value.substring(0, 1);
        const remainChars = value.substring(1);
        return `${firstChar.toUpperCase()}${remainChars}`;
    }
  }

  generateTypeDeclaration(structure: PrimitiveTypeStructure): string {
    return this.getTypeName(structure);
  }

  protected getTypeName(structure: PrimitiveTypeStructure): string {
    return structure.kind;
  }

  generateInstantiation(structure: PrimitiveTypeStructure): string {
    const serializerName = this.getSerializerName(structure);
    return `${serializerName}.INSTANCE`;
  }

  getEncodeMethod(structure: PrimitiveTypeStructure): string {
    return `encode${this.getCapitalizedTypeName(structure)}Element`;
  }

  getDecodeMethod(structure: PrimitiveTypeStructure): string {
    return `decode${this.getCapitalizedTypeName(structure)}`;
  }

  generateComposableTypeDeclaration(structure: PrimitiveTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(_structure: PrimitiveTypeStructure): boolean {
    return false;
  }

  generateTypeKey(structure: PrimitiveTypeStructure): string {
    // 类型键为字符串形式, 如 string 类型 => 'string'
    return `'${this.getTypeName(structure)}'`;
  }

  generateSendableTypeDeclaration(structure: PrimitiveTypeStructure): string {
    // 基础类型在Sendable中不需要转换，直接返回原类型
    return this.generateTypeDeclaration(structure);
  }

  generatePropertyConversion(_structure: PrimitiveTypeStructure, sourceValue: string): string {
    // 基础类型在两个方向都直接传递，不需要转换
    return sourceValue;
  }
}

class UndefinedTypeGenerator extends BasePrimitiveTypeGenerator {
  public readonly name = 'UndefinedTypeGenerator';
  public readonly kind = NewPropertyKind.UNDEFINED;
}

class NullTypeGenerator extends BasePrimitiveTypeGenerator {
  public readonly name = 'NullTypeGenerator';
  public readonly kind = NewPropertyKind.NULL;
}

class BooleanTypeGenerator extends BasePrimitiveTypeGenerator {
  public readonly name = 'BooleanTypeGenerator';
  public readonly kind = NewPropertyKind.BOOLEAN;
}

class NumberTypeGenerator extends BasePrimitiveTypeGenerator {
  public readonly name = 'NumberTypeGenerator';
  public readonly kind = NewPropertyKind.NUMBER;
}

class StringTypeGenerator extends BasePrimitiveTypeGenerator {
  public readonly name = 'StringTypeGenerator';
  public readonly kind = NewPropertyKind.STRING;
}

class BigintTypeGenerator extends BasePrimitiveTypeGenerator {
  public readonly name = 'BigintTypeGenerator';
  public readonly kind = NewPropertyKind.BIGINT;
}

/**
 * 创建原始类型生成器数组
 * @returns 原始类型生成器数组
 */
export function createPrimitiveTypeGenerators(): ITypeGenerator<PrimitiveTypeStructure>[] {
  return [
    new UndefinedTypeGenerator(),
    new NullTypeGenerator(),
    new BooleanTypeGenerator(),
    new NumberTypeGenerator(),
    new StringTypeGenerator(),
    new BigintTypeGenerator()
  ];
}