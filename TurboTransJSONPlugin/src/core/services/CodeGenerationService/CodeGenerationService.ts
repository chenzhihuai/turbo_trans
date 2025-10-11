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

import { IndentationText, Project, QuoteKind } from 'ts-morph';
import { OriginalClassGenerator } from './generators/OriginalClassGenerator';
import { SendableClassGenerator } from './generators/SendableClassGenerator';
import { SerializerGenerator } from './generators/SerializerGenerator';
import { ImportManager } from './shared/ImportManager';
import { ClassAnalysis, IGeneratedFile, Logger, ITaskContext } from '../..';
import SerializationPathUtil from '../../utils/SerializationPathUtil';

/**
 * CodeGenerationService-代码生成服务
 *
 * 职责：
 * 1. 协调所有代码生成器的执行
 * 2. 管理生成上下文和配置
 * 3. 控制生成器执行顺序
 * 4. 支持双文件生成：model/ + sendableModel/
 * 5. 提供统一的代码生成接口
 */
export class CodeGenerationService {
  private readonly project: Project;
  private readonly importManger: ImportManager;
  private readonly originalClassGenerator: OriginalClassGenerator
  private readonly serializerGenerator: SerializerGenerator;
  private readonly sendableGenerator: SendableClassGenerator

  constructor() {
    // 初始化TypeScript项目，用于代码生成
    this.project = new Project();
    this.project.manipulationSettings.set({
      quoteKind: QuoteKind.Single,
      indentationText: IndentationText.TwoSpaces
    });

    this.importManger = new ImportManager();

    this.originalClassGenerator = new OriginalClassGenerator(this.importManger)
    this.serializerGenerator = new SerializerGenerator(this.importManger)
    this.sendableGenerator = new SendableClassGenerator()
  }

  generateForSourceFile(sourcePath: string, results: ClassAnalysis[], context: ITaskContext): IGeneratedFile | null {
    try {
      Logger.debug(`开始为 ${sourcePath} 文件生成代码: ${results.length} 个类`)
      this.importManger.setContext(context);
      // 1. 生成Sendable文件（sendableModel目录）- 包含Sendable类
      this.generateSendableModelFiles(results, context);
      // 2. 生成主文件（model目录）- 包含原始类、序列化器、convertToSendable方法
      return this.generateMainModelFile(sourcePath, results, context);
    } catch (error: any) {
      Logger.error(`${sourcePath} 代码生成失败: ${error.message}\n${error.stack}`)
      throw error
    } finally {
      // 清理当前生成的资源
      this.cleanup()
    }
  }

  private generateMainModelFile(sourceFileAbs: string, results: ClassAnalysis[], context: ITaskContext): IGeneratedFile | null {
    const originalSourceFile = this.project.addSourceFileAtPath(sourceFileAbs);
    // 计算输出路径
    const outputPath = context.mapToOutputPath(sourceFileAbs);
    // 确保输出目录存在
    context.ensureOutputDirectory(outputPath)
    // 验证输出路径有效性
    if (!context.isValidOutputPath(outputPath)) {
      Logger.error(`输出路径无效: ${outputPath}`);
      return null;
    }
    // 创建输出文件
    const outputSourceFile = this.project.createSourceFile(outputPath, '', { overwrite: true });
    // 生成原始类结构
    this.originalClassGenerator.generate(outputSourceFile, originalSourceFile, results)
    for (const classAnalysis of results) {
      this.serializerGenerator.generate(outputSourceFile, classAnalysis, context)
    }
    // 添加导入语句
    this.importManger.getImportDeclarations().forEach(importDeclaration => {
      outputSourceFile.addImportDeclaration({
        moduleSpecifier: importDeclaration.specifier,
        namedImports: [...new Set(importDeclaration.names)]
      })
    })
    // 格式化代码
    outputSourceFile.formatText();
    // 保存文件
    outputSourceFile.saveSync();
    // 返回生成结果
    return {
      sourcePath: sourceFileAbs,
      outputPath,
      contentLength: outputSourceFile.getFullText().length,
      serializerCount: results.length,
      generatedAt: Date.now()
    };
  }

  private generateSendableModelFiles(results: ClassAnalysis[], context: ITaskContext): void {
    for (const classAnalysis of results) {
      if (this.sendableGenerator.canHandle(classAnalysis)) {
        this.generateSendableFile(classAnalysis, context)
      }
    }
  }

  private generateSendableFile(result: ClassAnalysis, context: ITaskContext): void {
    const sendableOutputPath = SerializationPathUtil.mapToSendableOutputPath(result.className, context);
    context.ensureOutputDirectory(sendableOutputPath);
    const sendableImportManager = new ImportManager();
    sendableImportManager.setContext(context);
    sendableImportManager.registerArkTSImports(['lang']);
    const sendableSourceFile = this.project.createSourceFile(sendableOutputPath, '', { overwrite: true });
    this.sendableGenerator.generate(sendableSourceFile, result, sendableImportManager);
    if (this.sendableGenerator.needsCollectionsImport(result)) {
      this.importManger.registerArkTSImports(['collections']);
    }
    this.importManger.registerCustomTypeImport(sendableOutputPath, `Sendable${result.className}`)
    sendableImportManager.getImportDeclarations().forEach(importDeclaration => {
      sendableSourceFile.addImportDeclaration({
        moduleSpecifier: importDeclaration.specifier,
        namedImports: [...new Set(importDeclaration.names)]
      })
    })
    sendableSourceFile.formatText();
    sendableSourceFile.saveSync();
  }

  // ============= 验证和清理 =============

  private cleanup(): void {
    // 注意import是共享的，所以每个文件生成结束以后需要清空
    this.importManger.clear()

    // 清理项目缓存
    // 注意：不要完全dispose project，因为它可能被重复使用
  }
}
