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

import { IndentationText, Project, QuoteKind, SourceFile } from 'ts-morph';
import { SourceFileCopyWithInterfaceGenerator } from './generators/SourceFileCopyWithInterfaceGenerator';
import { GenericFactoryGenerator } from './generators/GenericFactoryGenerator';
import { SendableClassGenerator } from './generators/SendableClassGenerator';
import { SerializerGenerator } from './generators/SerializerGenerator';
import { IGeneratedFile } from './types/GeneratorTypes';
import { ImportManager } from './shared/ImportManager';
import { ITaskContext } from '../../interfaces';
import { AnalysisResult } from '../../Types';
import { Logger } from '../../logger/Logger';

/**
 * CodeGenerationService-代码生成服务
 *
 * 职责：
 * 1. 协调所有代码生成器的执行
 * 2. 管理生成上下文和配置
 * 3. 控制生成器执行顺序
 * 4. 提供统一的代码生成接口
 */
export class CodeGenerationService {
  private readonly project: Project;
  private readonly importManger: ImportManager;
  private readonly sourceFileGenerator: SourceFileCopyWithInterfaceGenerator
  private readonly serializerGenerator: SerializerGenerator;
  private readonly genericGenerator: GenericFactoryGenerator
  private readonly sendableGenerator: SendableClassGenerator

  constructor() {
    // 初始化TypeScript项目，用于代码生成
    this.project = new Project();
    this.project.manipulationSettings.set({
      quoteKind: QuoteKind.Single,
      indentationText: IndentationText.TwoSpaces
    });

    this.importManger = new ImportManager();

    this.sourceFileGenerator = new SourceFileCopyWithInterfaceGenerator(this.importManger)
    this.serializerGenerator = new SerializerGenerator(this.importManger)
    this.genericGenerator = new GenericFactoryGenerator(this.importManger)
    this.sendableGenerator = new SendableClassGenerator()
  }

  generateForSingleSourceFile(sourcePath: string, results: AnalysisResult[], context: ITaskContext): IGeneratedFile | null {
    try {
      Logger.debug(`开始为 ${sourcePath} 文件生成代码: ${results.length} 个类`)
      // 调用现有的生成逻辑
      return this.generateForSourceFile(sourcePath, results, context)
    } catch (error: any) {
      Logger.error(`${sourcePath} 代码生成失败: ${error.message}\n${error.stack}`)
      throw error
    } finally {
      // 清理当前生成的资源
      this.cleanup()
    }
  }

  private generateForSourceFile(sourceFileAbs: string, results: AnalysisResult[], context: ITaskContext): IGeneratedFile | null {
    // 设置ImportManager的路径映射器
    this.importManger.setContext(context);
    // 计算输出路径
    const outputPath = context.mapToOutputPath(sourceFileAbs);
    // 确保输出目录存在
    context.ensureOutputDirectory(outputPath)
    // 验证输出路径有效性
    if (!context.isValidOutputPath(outputPath)) {
      // TODO: 补充错误日志
    }
    // 创建输出文件
    const sourceFile = this.project.createSourceFile(outputPath, '', { overwrite: true });

    this.sourceFileGenerator.generate(sourceFile, results)

    for (const analysisResult of results) {
      this.sendableGenerator.canHandle(analysisResult) && this.sendableGenerator.generate(sourceFile, analysisResult)
      this.serializerGenerator.canHandle(analysisResult) && this.serializerGenerator.generate(sourceFile, analysisResult, context)
      this.genericGenerator.canHandle(analysisResult) && this.genericGenerator.generate(sourceFile, analysisResult)
    }
    
    // 添加导入语句
    this.importManger.getImportDeclarations().forEach(importDeclaration => {
      sourceFile.addImportDeclaration({
        moduleSpecifier: importDeclaration.specifier,
        namedImports: [...new Set(importDeclaration.names)]
      })
    })
    // 格式化代码
    sourceFile.formatText();
    // 保存文件
    sourceFile.saveSync();
    // 返回生成结果
    return {
      sourcePath: sourceFileAbs,
      outputPath,
      contentLength: sourceFile.getFullText().length,
      serializerCount: results.length,
      generatedAt: Date.now()
    };
  }

  // ============= 验证和清理 =============

  private cleanup(): void {
    // 注意import是共享的，所以每个文件生成结束以后需要清空
    this.importManger.clear()

    // 清理项目缓存
    // 注意：不要完全dispose project，因为它可能被重复使用
  }
}
