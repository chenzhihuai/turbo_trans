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
import { ITypeParser, NewTypeContext } from '../ITypeHandler';
import { CustomSerializerEntryStructure, NewTypeStructure } from '../../Types';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';

/**
 * `@Serializable.with` 选项解析器
 */
export class SerializableWithParser implements ITypeParser {
  public readonly name = 'SerializableWithHandler';

  parse(typeNode: TypeNode, context: NewTypeContext): NewTypeStructure | undefined {
    if (!context.withParam) {
      return undefined;
    }
    const typeStructureWithoutWithParam = NewTypeHandlerRegistry.getInstance().parseType(typeNode, {
      ...context,
      withParam: undefined,
      isSerializableWithLenientMode: true
    });
    return new CustomSerializerEntryStructure(context.withParam, typeStructureWithoutWithParam, typeNode.getText());
  }
}

/**
 * 创建 `@Serializable.with` 选项解析器
 */
export function createSerializableWithParser(): ITypeParser {
  return new SerializableWithParser();
}