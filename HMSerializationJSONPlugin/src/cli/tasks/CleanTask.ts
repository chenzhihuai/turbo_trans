import fs from 'fs'
import { AbstractTask, Logger } from '../../core'
import { ICLIContext } from '../interfaces/ICLIContext'
import { CLITaskConstants } from '../constants/CLITaskConstants'

/**
 * 清理任务
 * 删除所有生成的序列化代码文件
 */
export class CleanTask extends AbstractTask {
  readonly taskName: string = CLITaskConstants.CLEAN_TASK
  readonly dependencies: string[] = [] // CLI任务无依赖
  readonly postDependencies: string[] = [] // CLI任务无依赖

  run(context: ICLIContext): void {
    try {
      Logger.info('开始执行代码清理任务')

      const generatedRootDir = context.getGeneratedRootDir()
      
      if (fs.existsSync(generatedRootDir)) {
        Logger.info(`清理生成目录: ${generatedRootDir}`)
        fs.rmSync(generatedRootDir, { recursive: true, force: true })
        Logger.info('生成目录清理完成')
      } else {
        Logger.info(`生成目录不存在，无需清理: ${generatedRootDir}`)
      }
    } catch (error) {
      Logger.error(`代码清理任务执行失败: ${error}`)
      throw error
    }
  }

  onError(error: Error, context: ICLIContext): void {
    Logger.error(`清理任务执行出错: ${error.message}`)
    Logger.error(`模块: ${context.getModuleName()}`)
  }
}