import { Logger } from '../../core'
import { AbstractTask } from '../base/AbstractTask'
import { ITargetContext } from '../interfaces/ITargetContext'
import { TaskConstants } from '../constants/TaskConstants'
import { UnifiedCodeGenerationEngine } from '../../core/services/UnifiedCodeGenerationEngine'

/**
 * 代码分析任务
 */
export class CodeAnalysisTask extends AbstractTask {
  readonly taskName: string = TaskConstants.CODE_ANALYSIS_TASK
  readonly dependencies: string[] = []
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]

  private readonly engine = new UnifiedCodeGenerationEngine()

  run(context: ITargetContext): void {
    try {
      Logger.info('开始执行代码分析任务')

      // 直接从context获取当前target需要扫描的文件
      const scanFiles = context.getCurrentTargetScanFiles()

      // 只执行分析阶段
      const analysisService = this.engine.getAnalysisService()

      Logger.info(`扫描文件: ${scanFiles.length} 个`)

      const analysisResult = analysisService.analyzeFiles(scanFiles)

      Logger.info(`代码分析完成，发现 ${analysisResult.size} 个@Serializable类`)

      // 将分析结果写入上下文，供后续任务使用
      context.setTaskData('analysisResults', analysisResult)

      // 额外保存完整的分析结果（包含统计信息）
      context.setTaskData('fullAnalysisResult', analysisResult)
    } catch (error) {
      Logger.error(`代码分析任务执行失败: ${error}`)
      throw error
    }
  }
}
