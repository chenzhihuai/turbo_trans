import { Logger } from '../../core'
import { AbstractTask } from '../base/AbstractTask'
import { ITargetContext } from '../interfaces/ITargetContext'
import { TaskConstants } from '../constants/TaskConstants'
import { EnhancedAnalysisResult } from '../type'
import { UnifiedCodeGenerationEngine } from '../../core/services/UnifiedCodeGenerationEngine'
import { HvigorPathMapper } from '../utils/HvigorPathMapper'

/**
 * 代码生成任务
 */
export class CodeGenerationTask extends AbstractTask {
  readonly taskName: string = TaskConstants.CODE_GENERATION_TASK
  readonly dependencies: string[] = [TaskConstants.CODE_ANALYSIS_TASK]
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]

  private readonly engine = new UnifiedCodeGenerationEngine()

  run(context: ITargetContext): void {
    try {
      Logger.info('开始执行代码生成任务')

      // 获取分析结果
      const analysisResults = context.getTaskData<Map<string, EnhancedAnalysisResult>>('analysisResults')
      if (!analysisResults || analysisResults.size === 0) {
        Logger.info('未发现分析结果，跳过代码生成')
        return
      }

      Logger.info(`从分析任务获取到 ${analysisResults.size} 个@Serializable类`)

      // 直接使用context
      const generationService = this.engine.getGenerationService()

      // 创建Hvigor环境的路径映射器
      const pathMapper = new HvigorPathMapper(context)

      const generationResult = generationService.generateCode(analysisResults, pathMapper)

      Logger.info(`代码生成完成，生成 ${generationResult.generatedFiles.length} 个文件`)

      // 保存生成结果到上下文（如果需要）
      context.setTaskData('generationResult', generationResult)
    } catch (error) {
      Logger.error(`代码生成任务执行失败: ${error}`)
      throw error
    }
  }
}
