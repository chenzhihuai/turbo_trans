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
import { ITypeParser, NewTypeContext } from '../ITypeHandler';
import { NewTypeStructure, UnknownTypeStructure } from '../../Types';
import { CustomError, ErrorCodes } from '../../utils/CustomError';

/**
 * 原始类型字面量类型解析器
 */
class PrimitiveLiteralTypeParser implements ITypeParser {
  public readonly name = 'PrimitiveLiteralTypeParser';

  parse(typeNode: TypeNode, _context: NewTypeContext): NewTypeStructure | undefined {
    // 除了 `undefined` 和 `null`，其他字面量类型都不支持
    if (!typeNode.isKind(SyntaxKind.LiteralType)) {
      return undefined;
    }
    const literal = typeNode.getLiteral();
    const literalKind = literal.getKind();
    if (literalKind === SyntaxKind.UndefinedKeyword || literalKind === SyntaxKind.NullKeyword) {
      // 允许 `undefined` 和 `null` 类型通过
      return undefined;
    }
    return new UnknownTypeStructure(
      [],
      typeNode.getText(),
      new CustomError(
        `不支持字面量类型 '${typeNode.getText()}'（无论出现在何处）。\n` +
        `不支持的字面量类型包括：字符串字面量（如 'admin'）、数字字面量（如 123）、布尔字面量（如 true）。\n` +
        `即使在联合类型、Type 别名、泛型参数中使用字面量也不支持。\n` +
        `请使用基础类型：string、number、boolean 替代字面量类型。`,
        ErrorCodes.LITERAL_NOT_SOPPORT
      )
    );
  }
}

/**
 * 创建原始类型字面量类型解析器
 * @returns 原始类型字面量类型解析器
 */
export function createPrimitiveLiteralTypeParser(): ITypeParser {
  return new PrimitiveLiteralTypeParser();
}