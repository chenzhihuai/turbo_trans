/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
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

import { ImportDeclaration } from 'ts-morph';
import { GeneratedFileInfo, ImportScanStrategy } from '../types/ImportRewriteTypes';
import { Logger } from '../../logger/Logger';
import SerializationPathUtil from '../../utils/SerializationPathUtil';
import {PathConstants} from '../../constants';

export class ImportScanStrategyImpl implements ImportScanStrategy {
  shouldRewriteImport(
    importDeclaration: ImportDeclaration,
    currentFilePath: string,
    generatedFileInfos: GeneratedFileInfo[]
  ): GeneratedFileInfo | null {
    const moduleSpecifier = importDeclaration.getModuleSpecifierValue();
    const importedTypes = this.extractImportedTypes(importDeclaration);

    Logger.debug(`检查导入: ${moduleSpecifier}, 类型: [${importedTypes.join(', ')}], 文件: ${currentFilePath}`);

    // 跳过类型定义文件的导入重写
    if (this.isTypeDefinitionFile(currentFilePath, generatedFileInfos)) {
      Logger.debug(`跳过类型定义文件的导入重写: ${currentFilePath}`);
      return null;
    }

    // 只处理相对路径导入
    if (!this.isRelativeImport(moduleSpecifier)) {
      Logger.debug(`跳过非相对路径导入: ${moduleSpecifier}`);
      return null;
    }

    // 将相对导入路径解析为绝对路径
    const resolvedSourcePath = this.resolveImportPath(moduleSpecifier, currentFilePath);

    // 在生成信息中查找匹配的源文件
    for (const generatedInfo of generatedFileInfos) {
      // 条件1: 导入路径指向的源文件与生成信息中的源文件匹配
      if (this.pathMatches(resolvedSourcePath, generatedInfo.sourceFilePath)) {
        // 条件2: 导入的类型中至少有一个在生成的类列表中
        const matchedTypes = importedTypes.filter(typeName =>
          generatedInfo.classNames.has(typeName)
        );

        if (matchedTypes.length > 0) {
          Logger.debug(`匹配成功: 路径=${resolvedSourcePath}, 匹配类型=[${matchedTypes.join(', ')}]`);
          return generatedInfo; // 返回匹配的生成信息
        } else {
          Logger.debug(`路径匹配但类型不匹配: 导入类型=[${importedTypes.join(', ')}], 生成类型=[${Array.from(generatedInfo.classNames).join(', ')}]`);
        }
      }
    }

    Logger.debug(`无匹配: ${moduleSpecifier} -> ${resolvedSourcePath}`);
    return null; // 不需要重写
  }

  /**
   * 检查文件是否为类型定义文件
   * 类型定义文件是指包含 @Serializable 类且生成了序列化代码的源文件
   */
  private isTypeDefinitionFile(filePath: string, generatedFileInfos: GeneratedFileInfo[]): boolean {
    return generatedFileInfos.some(info => info.sourceFilePath === filePath);
  }

  /**
   * 检查是否为相对路径导入
   */
  private isRelativeImport(moduleSpecifier: string): boolean {
    return moduleSpecifier.startsWith('./') || moduleSpecifier.startsWith('../');
  }

  /**
   * 解析导入路径为绝对路径
   * '../model/Person' + '/project/src/main/ets/features/EntityClass.ets'
   * -> '/project/src/main/ets/model/Person.ets'
   */
  private resolveImportPath(moduleSpecifier: string, currentFilePath: string): string {
    if (this.isRelativeImport(moduleSpecifier)) {
      const currentDir = SerializationPathUtil.dirname(currentFilePath);
      const resolvedPath = SerializationPathUtil.pathResolve(currentDir, moduleSpecifier);

      // 如果没有扩展名，添加 .ets
      if (!SerializationPathUtil.extname(resolvedPath)) {
        return resolvedPath + PathConstants.ETS_EXTENSIONS;
      }
      return resolvedPath;
    }
    return moduleSpecifier;
  }

  /**
   * 路径匹配检查（处理路径标准化）
   */
  private pathMatches(resolvedPath: string, sourcePath: string): boolean {
    const normalizedResolved = SerializationPathUtil.pathResolve(resolvedPath);
    const normalizedSource = SerializationPathUtil.pathResolve(sourcePath);
    const matches = normalizedResolved === normalizedSource;

    if (!matches) {
      Logger.debug(`路径不匹配: ${normalizedResolved} !== ${normalizedSource}`);
    }

    return matches;
  }

  /**
   * 从导入声明中提取导入的类型名
   */
  private extractImportedTypes(importDeclaration: ImportDeclaration): string[] {
    const importedTypes: string[] = [];

    // 处理命名导入: import { Person, User } from './model'
    const namedImports = importDeclaration.getNamedImports();
    for (const namedImport of namedImports) {
      importedTypes.push(namedImport.getName());
    }

    // 处理默认导入: import Person from './Person'
    const defaultImport = importDeclaration.getDefaultImport();
    if (defaultImport) {
      importedTypes.push(defaultImport.getText());
    }

    // 处理命名空间导入: import * as Models from './models'
    const namespaceImport = importDeclaration.getNamespaceImport();
    if (namespaceImport) {
      // 对于命名空间导入，我们暂时不处理，因为这种情况比较复杂
      Logger.debug(`跳过命名空间导入: ${namespaceImport.getText()}`);
    }

    return importedTypes;
  }
}