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

import { ClassAnalysis, IGeneratedFile, IGenerationResult, Logger, ITaskContext, GeneratedFileInfo } from '..';
import { CodeAnalysisService } from './CodeAnalysisService';
import { CodeGenerationService } from './CodeGenerationService';

export class CodeGenerationEngine {
  private readonly analysisService: CodeAnalysisService
  private readonly generationService: CodeGenerationService

  // 保存分析结果供导入重写使用
  private allClassAnalysis: ClassAnalysis[] = []

  constructor() {
    this.analysisService = new CodeAnalysisService()
    this.generationService = new CodeGenerationService()
  }

  /**
   * @param scanFiles 待处理的源文件路径列表
   * @param context 任务上下文
   * @returns 生成结果详情
   */
  processFilesUnified(scanFiles: string[], context: ITaskContext): IGenerationResult {
    if (!scanFiles || scanFiles.length === 0) {
      Logger.info('没有待处理的源文件')
      return {
        generatedFiles: [],
        skippedFiles: []
      }
    }

    const generatedFiles: IGeneratedFile[] = []
    const skippedFiles: string[] = []

    // 重置分析结果
    this.allClassAnalysis = []

    Logger.info(`开始处理 ${scanFiles.length} 个源文件`)

    // 逐文件处理：分析 → 直接生成
    for (const filePath of scanFiles) {
      try {
        const generatedFile = this.processFileUnified(filePath, context)
        if (generatedFile) {
          generatedFiles.push(generatedFile)
          Logger.debug(`成功处理文件: ${filePath}`)
        } else {
          Logger.debug(`跳过文件（无@Serializable类）: ${filePath}`)
        }
      } catch (error: any) {
        Logger.error(`处理文件失败: ${filePath}, 错误: ${error.message}\n${error.stack}`)
        skippedFiles.push(filePath)
        throw error
      }
    }

    Logger.info(`处理完成，成功 ${generatedFiles.length} 个，跳过 ${skippedFiles.length} 个`)

    return { generatedFiles, skippedFiles }
  }

  /**
   * @param filePath 源文件路径
   * @param context 任务上下文
   * @returns 生成的文件信息，如果无需生成则返回null
   */
  processFileUnified(filePath: string, context: ITaskContext): IGeneratedFile | null {
    const classAnalysis = this.analysisService.analyzeFile(filePath)

    // 如果没有@Serializable类，跳过生成
    if (classAnalysis.length === 0) {
      Logger.debug(`源文件 ${filePath} 无@Serializable类，跳过生成`)
      return null
    }

    // 保存分析结果供导入重写使用
    this.allClassAnalysis.push(...classAnalysis)

    // 生成对应文件
    return this.generationService.generateForSourceFile(filePath, classAnalysis, context)
  }


  /**
   * 收集所有生成的文件信息
   * 供导入重写功能使用
   * @param context 任务上下文
   * @returns 生成文件信息列表
   */
  collectGeneratedFileInfos(context: ITaskContext): GeneratedFileInfo[] {
    // 按源文件路径分组收集类名
    const fileInfoMap = new Map<string, GeneratedFileInfo>();

    for (const analysisResult of this.allClassAnalysis) {
      const sourceFilePath = analysisResult.sourceFilePath;

      if (!fileInfoMap.has(sourceFilePath)) {
        // 为新文件创建 GeneratedFileInfo
        const generatedFilePath = context.mapToOutputPath(sourceFilePath);
        fileInfoMap.set(sourceFilePath, {
          sourceFilePath,
          generatedFilePath,
          classNames: new Set<string>()
        });
      }

      // 添加类名到对应文件的集合中
      const fileInfo = fileInfoMap.get(sourceFilePath)!;
      fileInfo.classNames.add(analysisResult.className);
    }

    return Array.from(fileInfoMap.values());
  }

  /**
   * 获取所有分析结果
   * 供外部使用（如调试）
   */
  getAllAnalysisResults(): ClassAnalysis[] {
    return [...this.allClassAnalysis]
  }

  /**
   * 清理资源
   * 注意：这个方法应该在整个流程（包括导入重写）完成后调用
   */
  cleanup(): void {
    this.analysisService.dispose()
    this.allClassAnalysis = []
  }
}
