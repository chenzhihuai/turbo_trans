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
import { DecimalTypeStructure } from '../../Types';
import { ITypeParser, NewTypeContext } from '../ITypeHandler';

/**
 * Decimal 类型解析器
 */
class DecimalTypeParser implements ITypeParser {
  public readonly name: string = 'DecimalTypeParser';

  parse(typeNode: TypeNode, _context: NewTypeContext): DecimalTypeStructure | undefined {
    if (!typeNode.isKind(SyntaxKind.TypeReference)) {
      return undefined;
    }
    const typeName = typeNode.getTypeName().getText();
    if (typeName !== 'Decimal') {
      return undefined;
    }
    return new DecimalTypeStructure([], typeNode.getText());
  }

}

/**
 * 创建 Decimal 类型解析器
 * @returns Decimal 类型解析器
 */
export function createDecimalTypeParser(): ITypeParser {
  return new DecimalTypeParser();
}