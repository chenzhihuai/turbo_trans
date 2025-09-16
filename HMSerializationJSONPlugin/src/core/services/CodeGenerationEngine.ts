import { CodeAnalysisService } from './CodeAnalysisService';
import { CodeGenerationService, IGeneratedFile, IGenerationResult } from './CodeGenerationService';
import { Logger } from '../logger/Logger';
import { ITaskContext } from '../interfaces';

export class CodeGenerationEngine {
  private readonly analysisService: CodeAnalysisService
  private readonly generationService: CodeGenerationService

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

    Logger.info(`开始处理 ${scanFiles.length} 个源文件`)

    try {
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

      return {
        generatedFiles,
        skippedFiles
      }
    } finally {
      // 清理资源
      this.cleanup()
    }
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

    Logger.debug(`文件 ${filePath} 发现 ${analysisResults.length} 个@Serializable类`)

    // 生成对应文件
    return this.generationService.generateForSingleSourceFile(filePath, analysisResults, context)
  }


  /**
   * 清理资源
   */
  private cleanup(): void {
    this.analysisService.dispose()
  }
}
