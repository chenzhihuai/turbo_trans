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
import { SerializableWithLenientFallbackTypeStructure, NewTypeStructure } from '../../Types';
import * as ParserUtil from './ParserUtil';

/**
 * `@Serializable.with` 选项宽容模式回降解析器
 * 该解析器应该尽量位于解析链路的下游, 在类型即将要陷入无法解析的境地之前, 使用该解析器对宽容模式进行判断
 */
class SerializableWithLenientFallbackParser implements ITypeParser {
  public readonly name = 'SerializableWithLenientFallbackParser';

  parse(typeNode: TypeNode, context: NewTypeContext): NewTypeStructure | undefined {
    if (!context.isSerializableWithLenientMode) {
      // 非宽容模式, 不处理
      return undefined;
    }
    return new SerializableWithLenientFallbackTypeStructure(
      typeNode.isKind(SyntaxKind.FunctionType),
      ParserUtil.collectTypeDependencies(typeNode),
      typeNode.getText(),
    );
  }
}

/**
 * 创建 `@Serializable.with` 选项宽容模式回降解析器
 */
export function createSerializableWithLenientFallbackParser(): ITypeParser {
  return new SerializableWithLenientFallbackParser();
}