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

import { SyntaxKind, TypeNode } from 'ts-morph';
import { PrimitivePropertyKind, PrimitiveTypeStructure, NewPropertyKind } from '../../Types';
import { ITypeParser, NewTypeContext } from '../ITypeHandler';

abstract class BasePrimitiveTypeParser implements ITypeParser {
  public abstract readonly name: string;
  public abstract readonly kind: PrimitivePropertyKind;

  parse(typeNode: TypeNode, context: NewTypeContext): PrimitiveTypeStructure | undefined {
    if (!this.matches(typeNode, context)) {
      return undefined;
    }
    return new PrimitiveTypeStructure(this.kind, typeNode.getText());
  }

  protected abstract matches(typeNode: TypeNode, context: NewTypeContext): boolean;
}

class UndefinedTypeParser extends BasePrimitiveTypeParser {
  public readonly name = 'UndefinedTypeParser';
  public readonly kind = NewPropertyKind.UNDEFINED;

  protected matches(typeNode: TypeNode, _context: NewTypeContext): boolean {
    const syntaxKind = SyntaxKind.UndefinedKeyword;
    return typeNode.isKind(syntaxKind) || isLiteralTypeKind(typeNode, syntaxKind);
  }
}

class NullTypeParser extends BasePrimitiveTypeParser {
  public readonly name = 'NullTypeParser';
  public readonly kind = NewPropertyKind.NULL;

  protected matches(typeNode: TypeNode, _context: NewTypeContext): boolean {
    const syntaxKind = SyntaxKind.NullKeyword;
    return typeNode.isKind(syntaxKind) || isLiteralTypeKind(typeNode, syntaxKind);
  }
}

class BooleanTypeParser extends BasePrimitiveTypeParser {
  public readonly name = 'BooleanTypeParser';
  public readonly kind = NewPropertyKind.BOOLEAN;

  protected matches(typeNode: TypeNode, _context: NewTypeContext): boolean {
    return typeNode.isKind(SyntaxKind.BooleanKeyword);
  }
}

class NumberTypeParser extends BasePrimitiveTypeParser {
  public readonly name = 'NumberTypeParser';
  public readonly kind = NewPropertyKind.NUMBER;

  protected matches(typeNode: TypeNode, _context: NewTypeContext): boolean {
    return typeNode.isKind(SyntaxKind.NumberKeyword);
  }
}

class StringTypeParser extends BasePrimitiveTypeParser {
  public readonly name = 'StringTypeParser';
  public readonly kind = NewPropertyKind.STRING;

  protected matches(typeNode: TypeNode, _context: NewTypeContext): boolean {
    return typeNode.isKind(SyntaxKind.StringKeyword);
  }
}

class BigintTypeParser extends BasePrimitiveTypeParser {
  public readonly name = 'BigintTypeParser';
  public readonly kind = NewPropertyKind.BIGINT;

  protected matches(typeNode: TypeNode, _context: NewTypeContext): boolean {
    return typeNode.isKind(SyntaxKind.BigIntKeyword);
  }
}

function isLiteralTypeKind(typeNode: TypeNode, literalKind: SyntaxKind): boolean {
  if (!typeNode.isKind(SyntaxKind.LiteralType)) {
    return false;
  }
  const literal = typeNode.getLiteral();
  return literal.isKind(literalKind);
}

/**
 * 创建原始类型解析器数组
 * @returns 原始类型解析器数组
 */
export function createPrimitiveTypeParsers(): ITypeParser[] {
  return [
    new UndefinedTypeParser(),
    new NullTypeParser(),
    new BooleanTypeParser(),
    new NumberTypeParser(),
    new StringTypeParser(),
    new BigintTypeParser()
  ];
}