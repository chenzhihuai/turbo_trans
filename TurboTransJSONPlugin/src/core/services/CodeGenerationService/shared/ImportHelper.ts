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

import { DefinitionInfo, Identifier, ImportDeclaration, SourceFile } from 'ts-morph';
import { ImportManager } from './ImportManager';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';
import { NamedImport } from '../../../Types';

/**
 * 注册单条导入声明
 * @param importDeclaration 导入声明
 * @param sourceFilePath 源文件路径
 * @param importManager 导入管理器
 */
export function registerSingleImportDeclaration(
    importDeclaration: ImportDeclaration,
    sourceFilePath: string,
    importManager: ImportManager
): void {
    const specifier = importDeclaration.getModuleSpecifierValue();
    const namedImports = importDeclaration.getNamedImports().map(importSpecifier => {
        return { name: importSpecifier.getName(), alias: importSpecifier.getAliasNode()?.getText() };
    });
    const defaultImport = importDeclaration.getDefaultImport();
    const originalDir = SerializationPathUtil.dirname(sourceFilePath);
    const importOriginAbs = SerializationPathUtil.pathResolve(originalDir, specifier);
    const absPath = importOriginAbs + '.ets';
    if (SerializationPathUtil.exist(absPath)) {
        // 路径存在，使用模块化路径计算
        registerModuleImports(absPath, namedImports, importManager);
        registerDefaultImports(absPath, defaultImport, importManager);
    } else {
        // 不存在该路径，说明可能为包名，暂时不动
        registerPackageImports(specifier, namedImports, importManager);
        registerDefaultImports(specifier, defaultImport, importManager);
    }
}

function registerModuleImports(
    absPath: string,
    namedImports: readonly NamedImport[],
    importManager: ImportManager
): void {
    namedImports.forEach((namedImport) => {
        importManager.registerCustomTypeImport(absPath, namedImport.name, namedImport.alias);
    });
}

function registerPackageImports(
    specifier: string,
    namedImports: readonly NamedImport[],
    importManager: ImportManager
): void {
    namedImports.forEach((namedImport) => {
        importManager.registerCustomImport(specifier, namedImport.name, namedImport.alias);
    });
}

function registerDefaultImports(
    specifier: string,
    defaultImport: Identifier | undefined,
    importManager: ImportManager
): void {
    if (defaultImport) {
        importManager.registerDefaultImport(specifier, defaultImport.getText());
    }
}

/**
 * 应用已注册的导入声明
 * @param importManager 导入管理器
 * @param outputSourceFile 输出文件
 */
export function applyImportDeclarations(importManager: ImportManager, outputSourceFile: SourceFile): void {
    importManager.getImportDeclarations().forEach((importDeclaration) => {
        outputSourceFile.addImportDeclaration({
            moduleSpecifier: importDeclaration.specifier,
            namedImports: importDeclaration.names
        });
    });
    importManager.getDefaultImport().forEach((defaultImport) => {
        outputSourceFile.addImportDeclaration({
            moduleSpecifier: defaultImport.specifier,
            defaultImport: defaultImport.name
        });
    });
}