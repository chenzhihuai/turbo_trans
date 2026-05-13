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
import { EnumDetails, EnumTypeStructure, TypeKind } from '../../Types';
import { CustomTypeAnalyzer } from '../../analyzers/CustomTypeAnalyzer';
import { ITypeParser } from '../ITypeHandler';

/**
 * 枚举类型解析器
 */
class EnumTypeParser implements ITypeParser {
  public readonly name = 'EnumTypeParser';

  parse(typeNode: TypeNode): EnumTypeStructure | undefined {
    if (!typeNode.isKind(SyntaxKind.TypeReference)) {
      return undefined;
    }
    // 查找类型定义，判断是否为枚举
    const customTypeName = typeNode.getTypeName().getText();
    const typeDependency = CustomTypeAnalyzer.getInstance().findDefinition(customTypeName, typeNode.getSourceFile());
    if (typeDependency?.typeKind !== TypeKind.ENUM) {
      return undefined;
    }
    const enumDetails = typeDependency.details as EnumDetails;
    return new EnumTypeStructure(customTypeName, enumDetails, [typeDependency], typeNode.getText());
  }
}

/**
 * 创建枚举类型解析器
 * @returns 枚举类型解析器
 */
export function createEnumTypeParser(): ITypeParser {
  return new EnumTypeParser();
}