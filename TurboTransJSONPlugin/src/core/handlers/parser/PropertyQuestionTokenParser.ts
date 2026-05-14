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
import { PrimitiveTypeStructure, NewPropertyKind, NewTypeStructure, UnionTypeStructure } from '../../Types';
import { ITypeParser, NewTypeContext } from '../ITypeHandler';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';

/**
 * 属性问号解析器
 */
class PropertyQuestionTokenParser implements ITypeParser {
  public readonly name = 'PropertyQuestionTokenParser';

  parse(typeNode: TypeNode, context: NewTypeContext): NewTypeStructure | undefined {
    if (!context.propertyHasQuestionToken) {
      return undefined;
    }
    const propertyDeclaredTypeStructure = NewTypeHandlerRegistry.getInstance().parseType(typeNode, {
      ...context,
      propertyHasQuestionToken: false
    });
    return this.appendUndefinedMemberIfNeeded(propertyDeclaredTypeStructure);
  }

  private appendUndefinedMemberIfNeeded(structure: NewTypeStructure): NewTypeStructure {
    if (this.hasUndefinedMember(structure)) {
      return structure;
    }
    return new UnionTypeStructure([structure, this.createUndefinedStructure()], structure.sourceText);
  }

  private createUndefinedStructure(): PrimitiveTypeStructure {
    return new PrimitiveTypeStructure(NewPropertyKind.UNDEFINED, 'undefined');
  }

  private hasUndefinedMember(structure: NewTypeStructure): boolean {
    return structure.flattenUnionMembers().some(it => it.kind === NewPropertyKind.UNDEFINED);
  }

}

/**
 * 创建属性问号解析器
 * @returns 属性问号解析器
 */
export function createPropertyQuestionTokenParser(): ITypeParser {
  return new PropertyQuestionTokenParser();
}