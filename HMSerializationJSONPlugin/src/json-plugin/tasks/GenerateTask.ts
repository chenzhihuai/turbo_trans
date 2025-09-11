import { ITask, Logger } from '../../core';
import { UnifiedCodeGenerationEngine } from '../../core/services/UnifiedCodeGenerationEngine'
import { TaskConstants } from '../constants/TaskConstants';
import { ITargetContext } from '../interfaces/ITargetContext';

/**
 * 生成任务
 * 单次扫描和生成序列化代码
 */
export class GenerateTask implements ITask {
  readonly taskName: string = TaskConstants.GENERATE_TASK
  readonly dependencies: string[] = [] // CLI任务无依赖
  readonly postDependencies: string[] = [] // CLI任务无依赖

  private readonly engine = new UnifiedCodeGenerationEngine()

  run(context: ITargetContext): void {
    try {
      Logger.info('开始执行代码生成任务')

      // 获取扫描文件列表
      const scanFiles = context.getCurrentTargetScanFiles()
      if (scanFiles.length === 0) {
        Logger.info('未找到需要扫描的文件，跳过生成')
        return
      }

      Logger.info(`扫描文件: ${scanFiles.length} 个`)

      // 统一处理：逐文件分析 → 直接生成
      const processingResult = this.engine.processFilesUnified(scanFiles, context)

      Logger.info(`代码生成完成，生成 ${processingResult.generatedFiles.length} 个文件`)
    } catch (error) {
      Logger.error(`代码生成任务执行失败: ${error}`)
      throw error
    }
  }

  onError(error: Error, context: ITargetContext): void {
    Logger.error(`生成任务执行出错: ${error.message}\n${error.stack}`)
  }
}