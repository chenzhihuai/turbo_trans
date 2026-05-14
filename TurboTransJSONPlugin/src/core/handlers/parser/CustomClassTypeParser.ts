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
import {
  ClassDetails,
  InterfaceDetails,
  ObjectTypeStructure,
  TypeAliasDetails,
  TypeAliasStructure,
  TypeDependency,
  TypeKind,
  NewTypeStructure,
  UnknownTypeStructure
} from '../../Types';
import { CustomTypeAnalyzer } from '../../analyzers/CustomTypeAnalyzer';
import { Logger } from '../../logger/Logger';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';

/**
 * 自定义类类型解析器
 */
class CustomClassTypeParser implements ITypeParser {
  public readonly name = 'CustomClassTypeParser';

  parse(typeNode: TypeNode, context: NewTypeContext): NewTypeStructure | undefined {
    if (!typeNode.isKind(SyntaxKind.TypeReference)) {
      return undefined;
    }
    const customTypeName = typeNode.getTypeName().getText();
    const typeDependency = CustomTypeAnalyzer.getInstance().findDefinition(customTypeName, typeNode.getSourceFile());
    if (typeDependency === null) {
      return undefined;
    }
    const typeKind = typeDependency.typeKind;
    const typeArgs = typeNode.getTypeArguments();
    const typeArgumentStructures = this.parseTypeArgs(typeArgs, context);
    switch (typeKind) {
      case TypeKind.CLASS:
        return new ObjectTypeStructure(
          customTypeName,
          [typeDependency],
          { type: 'class', details: typeDependency.details as ClassDetails },
          typeArgumentStructures,
          typeNode.getText()
        );
      case TypeKind.INTERFACE:
        return new ObjectTypeStructure(
          customTypeName,
          [typeDependency],
          { type: 'interface', details: typeDependency.details as InterfaceDetails },
          typeArgumentStructures,
          typeNode.getText()
        );
      case TypeKind.TYPE:
        // type 类型别名: 直接使用已解析的类型结构
        return this.handleTypeAlias(typeDependency, typeNode);
      default:
        return undefined;
    }
  }

  private parseTypeArgs(typeArgNodes: readonly TypeNode[], context: NewTypeContext): NewTypeStructure[] {
    const registry = NewTypeHandlerRegistry.getInstance();
    const typeArgStructures = typeArgNodes.map(typeArgNode => registry.parseType(typeArgNode, context));
    return typeArgStructures;
  }

  private handleTypeAlias(typeDependency: TypeDependency, typeNode: TypeNode): TypeAliasStructure {
    const typeAliasDetails = typeDependency.details as TypeAliasDetails;
    return new TypeAliasStructure(
      typeNode.getText(), // 保留类型别名名称用于生成代码
      [typeDependency],
      new UnknownTypeStructure([], ''),
      typeNode.getText()
    );
  }
}

/**
 * 创建自定义类类型解析器
 * @returns 自定义类类型解析器
 */
export function createCustomClassTypeParser(): ITypeParser {
  return new CustomClassTypeParser();
}