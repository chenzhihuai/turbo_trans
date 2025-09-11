import { ITask, Logger } from '../../core';
import { ITargetContext } from '../interfaces/ITargetContext'
import { TaskConstants } from '../constants/TaskConstants'
import { UnifiedCodeGenerationEngine } from '../../core/services/UnifiedCodeGenerationEngine'

/**
 * 1. 获取待扫描源文件列表
 * 2. 逐个文件进行分析
 * 3. 针对该文件分析结果只接生成代码
 */
export class CodeProcessingTask implements ITask {
  readonly taskName: string = TaskConstants.CODE_PROCESSING_TASK
  readonly dependencies: string[] = []
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]

  run(context: ITargetContext): void {
    try {
      Logger.debug('开始执行代码处理任务')

      // 获取当前target需要扫描的文件
      const scanFiles = context.getCurrentTargetScanFiles()

      if (!scanFiles || scanFiles.length === 0) {
        Logger.debug('没有待处理的源文件，跳过代码处理')
        return
      }

      Logger.debug(`待处理源文件: ${scanFiles.length} 个`)

      const engine = new UnifiedCodeGenerationEngine()

      // 统一处理：逐文件分析 → 直接生成
      const processingResult = engine.processFilesUnified(scanFiles, context)

      // 统计结果
      const totalGenerated = processingResult.generatedFiles.length
      const totalSkipped = processingResult.skippedFiles.length
      const totalProcessed = totalGenerated + totalSkipped

      Logger.debug(`代码处理完成:`)
      Logger.debug(`  - 处理文件: ${totalProcessed}/${scanFiles.length}`)
      Logger.debug(`  - 成功生成: ${totalGenerated} 个文件`)
      Logger.debug(`  - 跳过文件: ${totalSkipped} 个文件`)

      // 计算包含@Serializable类的文件统计
      const serializableClassCount = processingResult.generatedFiles.reduce((sum, file) => {
        return sum + (file.serializerCount || 0)
      }, 0)

      Logger.info(`  - 发现@Serializable类: ${serializableClassCount} 个`)
    } catch (error: any) {
      Logger.error(`代码处理任务执行失败: ${error.message}\n${error.stack}`)
      throw error
    }
  }
}