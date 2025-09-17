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

import { Project, ImportDeclaration, SourceFile } from 'ts-morph';
import { ITaskContext, Logger } from '../..';
import { GeneratedFileInfo, ImportTransformService } from '../types/ImportRewriteTypes';
import { ImportScanStrategyImpl } from '../strategies/ImportScanStrategy';
import SerializationPathUtil from '../../utils/SerializationPathUtil';

/**
 * 导入转换服务实现
 * 基于 ts-morph 的导入语句重写服务
 */
export class ImportTransformServiceImpl implements ImportTransformService {
  private readonly project: Project;
  private readonly scanStrategy: ImportScanStrategyImpl;

  constructor() {
    this.project = new Project();
    this.scanStrategy = new ImportScanStrategyImpl();
  }

  rewriteFileImports(
    filePath: string,
    context: ITaskContext,
    generatedFileInfos: GeneratedFileInfo[],
    preserveOriginalImports: boolean = false
  ): void {
    try {
      const sourceFile = this.project.addSourceFileAtPath(filePath);
      Logger.debug(`开始重写文件导入: ${filePath}`);

      const rewriteCount = this.processImportDeclarations(
        sourceFile,
        context,
        generatedFileInfos,
        preserveOriginalImports
      );

      this.handleRewriteResult(sourceFile, filePath, rewriteCount);
    } catch (error) {
      this.handleRewriteError(error, filePath);
      throw error;
    }
  }

  private processImportDeclarations(
    sourceFile: SourceFile,
    context: ITaskContext,
    generatedFileInfos: GeneratedFileInfo[],
    preserveOriginalImports: boolean
  ): number {
    const importDeclarations = sourceFile.getImportDeclarations();
    let rewriteCount = 0;

    for (const importDecl of importDeclarations) {
      const matchedInfo = this.scanStrategy.shouldRewriteImport(
        importDecl, sourceFile.getFilePath(), generatedFileInfos
      );

      if (matchedInfo) {
        this.rewriteSingleImport(importDecl, context, matchedInfo, preserveOriginalImports);
        rewriteCount++;
      }
    }

    return rewriteCount;
  }

  private rewriteSingleImport(
    importDecl: ImportDeclaration,
    context: ITaskContext,
    matchedInfo: GeneratedFileInfo,
    preserveOriginalImports: boolean
  ): void {
    const originalModuleSpecifier = importDecl.getModuleSpecifierValue();
    const newModuleSpecifier = SerializationPathUtil.calculateModularImportPath(
      matchedInfo.generatedFilePath,
      context
    );

    Logger.debug(`重写导入: ${originalModuleSpecifier} -> ${newModuleSpecifier}`);

    if (preserveOriginalImports) {
      this.replaceWithCommentedOriginal(importDecl, originalModuleSpecifier, newModuleSpecifier);
    } else {
      importDecl.setModuleSpecifier(newModuleSpecifier);
    }
  }

  private replaceWithCommentedOriginal(
    importDecl: any,
    originalModuleSpecifier: string,
    newModuleSpecifier: string
  ): void {
    const originalImportText = importDecl.getFullText().trim();
    const commentedOriginal = `// ${originalImportText}`;

    const newImportText = importDecl.getFullText().replace(
      new RegExp(`(['"]?)${this.escapeRegExp(originalModuleSpecifier)}\\1`, 'g'),
      `'${newModuleSpecifier}'`
    );

    importDecl.replaceWithText(`${commentedOriginal}\n${newImportText.trim()}`);
  }

  private handleRewriteResult(sourceFile: any, filePath: string, rewriteCount: number): void {
    if (rewriteCount > 0) {
      sourceFile.saveSync();
      Logger.info(`文件 ${filePath} 重写了 ${rewriteCount} 个导入语句`);
    } else {
      Logger.debug(`文件 ${filePath} 无需重写导入语句`);
    }
    sourceFile.forget();
  }

  private handleRewriteError(error: unknown, filePath: string): void {
    if (error instanceof Error) {
      Logger.error(`重写文件导入失败: ${filePath}`);
      Logger.error(`错误类型: ${error.constructor.name}`);
      Logger.error(`错误信息: ${error.message}`);
      if (error.stack) {
        Logger.debug(`错误堆栈: ${error.stack}`);
      }
    } else {
      Logger.error(`重写文件导入失败: ${filePath}, 未知错误: ${error}`);
    }
  }

  private escapeRegExp(string: string): string {
    return string.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  }
}