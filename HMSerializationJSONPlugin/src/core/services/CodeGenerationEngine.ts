import { CodeAnalysisService } from './CodeAnalysisService';
import { CodeGenerationService, IGeneratedFile, IGenerationResult } from './CodeGenerationService';
import { Logger } from '../logger/Logger';
import { ITaskContext } from '../interfaces';
import { AnalysisResult } from '../Types';
import { GeneratedFileInfo } from '../import-rewrite/types/ImportRewriteTypes';

export class CodeGenerationEngine {
  private readonly analysisService: CodeAnalysisService
  private readonly generationService: CodeGenerationService

  // 保存分析结果供导入重写使用
  private allAnalysisResults: AnalysisResult[] = []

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
    this.allAnalysisResults = []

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
      } catch (error) {
        Logger.error(`处理文件失败: ${filePath}, 错误: ${error}`)
        skippedFiles.push(filePath)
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
    const analysisResults = this.analysisService.analyzeFile(filePath)

    // 如果没有@Serializable类，跳过生成
    if (analysisResults.length === 0) {
      Logger.debug(`源文件 ${filePath} 无@Serializable类，跳过生成`)
      return null
    }

    // 保存分析结果供导入重写使用
    this.allAnalysisResults.push(...analysisResults)

    // 生成对应文件
    return this.generationService.generateForSingleSourceFile(filePath, analysisResults, context)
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

    for (const analysisResult of this.allAnalysisResults) {
      const sourceFilePath = analysisResult.sourceFilePathAbs;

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
  getAllAnalysisResults(): AnalysisResult[] {
    return [...this.allAnalysisResults]
  }

  /**
   * 清理资源
   * 注意：这个方法应该在整个流程（包括导入重写）完成后调用
   */
  cleanup(): void {
    this.analysisService.dispose()
    this.allAnalysisResults = []
  }
}
