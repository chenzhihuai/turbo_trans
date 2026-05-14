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
import { TupleTypeStructure, NewTypeStructure } from '../../Types';
import { ITypeParser, NewTypeContext } from '../ITypeHandler';
import { Logger } from '../../logger/Logger';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';

/**
 * 元组类型解析器
 */
class TupleTypeParser implements ITypeParser {
  public readonly name = 'TupleTypeParser';

  parse(typeNode: TypeNode, context: NewTypeContext): TupleTypeStructure | undefined {
    if (!typeNode.isKind(SyntaxKind.TupleType)) {
      return undefined;
    }
    const elementNodes = typeNode.getElements();
    const registry = NewTypeHandlerRegistry.getInstance();
    const elementStructures: readonly NewTypeStructure[] = elementNodes.map(elementNode => {
      const elementStructure = registry.parseType(elementNode, context);
      Logger.info(`${this.name} tuple element type: ${elementNode.getText()}, kind: ${elementStructure.kind}`);
      return elementStructure;
    });
    return new TupleTypeStructure(elementStructures, typeNode.getText());
  }

}

/**
 * 创建元组类型解析器
 * @returns 元组类型解析器
 */
export function createTupleTypeParser(): ITypeParser {
  return new TupleTypeParser();
}