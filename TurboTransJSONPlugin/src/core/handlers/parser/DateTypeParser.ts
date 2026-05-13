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
import { DateTypeStructure } from '../../Types';
import { ITypeParser, NewTypeContext } from '../ITypeHandler';

/**
 * 日期类型解析器
 */
class DateTypeParser implements ITypeParser {
  public readonly name = 'DateTypeParser';

  parse(typeNode: TypeNode, _context: NewTypeContext): DateTypeStructure | undefined {
    if (!typeNode.isKind(SyntaxKind.TypeReference)) {
      return undefined;
    };
    const typeName = typeNode.getTypeName().getText();
    if (typeName !== 'Date') {
      return undefined;
    }
    return new DateTypeStructure([], typeNode.getText());
  }
}

/**
 * 创建日期类型解析器
 * @returns 日期类型解析器
 */
export function createDateTypeParser(): ITypeParser {
  return new DateTypeParser();
}