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
import { NewTypeStructure } from '../../Types';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';

/**
 * 小括号包裹的类型的解析器
 */
class ParenthesizedTypeParser implements ITypeParser {
  public readonly name = 'ParenthesizedTypeParser';

  parse(typeNode: TypeNode, context: NewTypeContext): NewTypeStructure | undefined {
    if (!typeNode.isKind(SyntaxKind.ParenthesizedType)) {
      return undefined;
    }
    // 处理括号类型, 如 `(string | number)`
    // 对于括号类型，我们解析其内部的类型
    const innerTypeNode = typeNode.getTypeNode();
    return NewTypeHandlerRegistry.getInstance().parseType(innerTypeNode, context);
  }
}

/**
 * 创建小括号包裹的类型的解析器
 * @returns 小括号包裹的类型的解析器
 */
export function createParenthesizedTypeParser(): ITypeParser {
  return new ParenthesizedTypeParser();
}