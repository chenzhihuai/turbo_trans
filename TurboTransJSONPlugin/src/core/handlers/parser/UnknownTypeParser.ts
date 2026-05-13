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

import { TypeNode } from 'ts-morph';
import { UnknownTypeStructure } from '../../Types';
import { ITypeParser, NewTypeContext } from '../ITypeHandler';

/**
 * 未知类型解析器
 */
class UnknownTypeParser implements ITypeParser {
  public readonly name = 'UnknownTypeParser';

  parse(typeNode: TypeNode, _context: NewTypeContext): UnknownTypeStructure {
    return new UnknownTypeStructure(
      [],
      typeNode.getType().getText()
    );
  }
}

/**
 * 创建未知类型解析器
 * @returns 未知类型解析器
 */
export function createUnknownTypeParser(): ITypeParser {
  return new UnknownTypeParser();
}