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

import { SyntaxKind, TypeNode, UnionTypeNode } from 'ts-morph';
import { NewTypeStructure, UnionTypeStructure } from '../../Types';
import { ITypeParser, NewTypeContext } from '../ITypeHandler';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';

/**
 * 联合类型解析器
 */
class UnionTypeParser implements ITypeParser {
  public readonly name = 'UnionTypeParser';

  parse(typeNode: TypeNode, context: NewTypeContext): NewTypeStructure | undefined {
    if (!typeNode.isKind(SyntaxKind.UnionType)) {
      return undefined;
    }
    const memberStructures = this.parseMembers(typeNode, context);
    return new UnionTypeStructure(memberStructures, typeNode.getText());
  }

  private parseMembers(typeNode: UnionTypeNode, context: NewTypeContext): NewTypeStructure[] {
    const memberTypeNodes = typeNode.getTypeNodes();
    const registry = NewTypeHandlerRegistry.getInstance();
    return memberTypeNodes.map(memberTypeNode => registry.parseType(memberTypeNode, context));
  }
}

/**
 * 创建联合类型解析器
 * @returns 联合类型解析器
 */
export function createUnionTypeParser(): ITypeParser {
  return new UnionTypeParser();
}