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

import { NewTypeStructure } from '../../Types';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';

/**
 * 收集需要导入的内置序列化器明数组
 * @param structures 类型结构数据
 * @return 需要导入的内置序列化器明数组
 * @see NewTypeHandlerRegistry.getBuiltInSerializerImports
 */
export function collectBuiltInSerializerImports(...structures: readonly NewTypeStructure[]): string[] {
    const registry = NewTypeHandlerRegistry.getInstance();
    return structures.flatMap(it => registry.getBuiltInSerializerImports(it));
}

/**
 * 生成类型声明数组
 * @param structures 类型结构数据
 * @return 类型声明数组
 * @see NewTypeHandlerRegistry.generateTypeDeclaration
 */
export function generateTypeDeclarations(structures: readonly NewTypeStructure[]): string[] {
    const registry = NewTypeHandlerRegistry.getInstance();
    return structures.map(it => registry.generateTypeDeclaration(it));
}

/**
 * 生成可用于组成复合类型的类型声明数组
 * @param structures 类型结构数据
 * @return 可用于组成复合类型的类型声明数组
 * @see NewTypeHandlerRegistry.generateComposableTypeDeclaration
 */
export function generateComposableTypeDeclarations(structures: readonly NewTypeStructure[]): string[] {
    const registry = NewTypeHandlerRegistry.getInstance();
    return structures.map(it => registry.generateComposableTypeDeclaration(it));
}

/**
 * 生成类型键数组
 * @param structures 类型结构数据
 * @return 类型键数组
 * @see NewTypeHandlerRegistry.generateTypeKey
 */
export function generateTypeKeys(structures: readonly NewTypeStructure[]): string[] {
    const registry = NewTypeHandlerRegistry.getInstance();
    return structures.map(it => registry.generateTypeKey(it));
}

/**
 * 生成Sendable类型声明数组
 * @param structures 类型结构数据
 * @returns Sendable类型声明数组
 *
 * @see NewTypeHandlerRegistry.generateSendableTypeDeclaration
 */
export function generateSendableTypeDeclarations(structures: readonly NewTypeStructure[]): string[] {
    const registry = NewTypeHandlerRegistry.getInstance();
    return structures.map(it => registry.generateSendableTypeDeclaration(it));
}