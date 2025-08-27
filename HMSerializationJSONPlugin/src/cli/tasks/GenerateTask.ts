import { AbstractTask, Logger } from '../../core'
import { ICLIContext } from '../interfaces/ICLIContext'
import { CLITaskConstants } from '../constants/CLITaskConstants'
import { UnifiedCodeGenerationEngine } from '../../core/services/UnifiedCodeGenerationEngine'
import { CLIPathMapper } from '../utils/CLIPathMapper'

/**
 * 生成任务
 * 单次扫描和生成序列化代码
 */
export class GenerateTask extends AbstractTask {
  readonly taskName: string = CLITaskConstants.GENERATE_TASK
  readonly dependencies: string[] = [] // CLI任务无依赖
  readonly postDependencies: string[] = [] // CLI任务无依赖

  private readonly engine = new UnifiedCodeGenerationEngine()

  run(context: ICLIContext): void {
    try {
      Logger.info('开始执行代码生成任务')

      // 获取扫描文件列表
      const scanFiles = context.getScanFiles()
      if (scanFiles.length === 0) {
        Logger.info('未找到需要扫描的文件，跳过生成')
        return
      }

      Logger.info(`扫描文件: ${scanFiles.length} 个`)

      // 执行代码分析
      const analysisService = this.engine.getAnalysisService()
      const analysisResult = analysisService.analyzeFiles(scanFiles)

      if (analysisResult.size === 0) {
        Logger.info('未发现@Serializable类，跳过代码生成')
        return
      }

      Logger.info(`代码分析完成，发现 ${analysisResult.size} 个@Serializable类`)

      // 执行代码生成
      const generationService = this.engine.getGenerationService()
      const pathMapper = new CLIPathMapper(context)
      
      const generationResult = generationService.generateCode(analysisResult, pathMapper)

      Logger.info(`代码生成完成，生成 ${generationResult.generatedFiles.length} 个文件`)
    } catch (error) {
      Logger.error(`代码生成任务执行失败: ${error}`)
      throw error
    }
  }

  onError(error: Error, context: ICLIContext): void {
    Logger.error(`生成任务执行出错: ${error.message}`)
    Logger.error(`模块: ${context.getModuleName()}`)
  }
}