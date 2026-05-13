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

import { Node, TypeNode } from 'ts-morph';
import { TypeDependency, NewTypeStructure } from '../../Types';
import { CustomTypeAnalyzer } from '../../analyzers/CustomTypeAnalyzer';

/**
 * 收集类型依赖数组
 * @param typeNode 类型节点
 * @returns 类型依赖数组
 */
export function collectTypeDependencies(typeNode: TypeNode): TypeDependency[] {
    const allTypeNodesInclusive = [typeNode, ...typeNode.getDescendants().filter(it => Node.isThisTypeNode(it))];
    const customTypeAnalyzer = CustomTypeAnalyzer.getInstance();
    return allTypeNodesInclusive.flatMap(typeNode => {
        const typeName = typeNode.getType().getText();
        const dependency = customTypeAnalyzer.findDefinition(typeName, typeNode.getSourceFile());
        return dependency === null ? [] : [dependency];
    });
}