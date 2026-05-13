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
import { GenericParameterTypeStructure } from '../../Types';
import { ITypeParser, NewTypeContext } from '../ITypeHandler';

/**
 * 泛型参数解析器
 * 处理如 `class Foo<T>` 中的 `T` 类型
 */
class GenericParameterParser implements ITypeParser {
  public readonly name = 'GenericParameterParser';

  parse(typeNode: TypeNode, context: NewTypeContext): GenericParameterTypeStructure | undefined {
    // 必须是TypeReference且不能有泛型参数
    if (!typeNode.isKind(SyntaxKind.TypeReference)) {
      return undefined;
    }
    // 没有泛型参数（如果有泛型参数说明是泛型类，不是泛型参数）
    if (typeNode.getTypeArguments().length > 0) {
      return undefined;
    }
    const nodeTypeName = typeNode.getTypeName().getText();
    if (!context.genericParams.includes(nodeTypeName)) {
      return undefined;
    }
    return new GenericParameterTypeStructure(nodeTypeName, typeNode.getText());
  }
}

/**
 * 创建泛型参数解析器
 */
export function createGenericParameterParser(): ITypeParser {
  return new GenericParameterParser();
}