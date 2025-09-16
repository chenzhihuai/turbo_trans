import { Logger } from '../../core';
import { ITargetContext } from '../interfaces/ITargetContext';
import { TaskConstants } from '../constants/TaskConstants';
import { BaseTask } from './BaseTask';

/**
 * 代码处理任务
 * 1. 获取待扫描源文件列表
 * 2. 逐个文件进行分析
 * 3. 针对该文件分析结果直接生成代码
 */
export class CodeProcessingTask extends BaseTask {
  readonly taskName: string = TaskConstants.CODE_PROCESSING_TASK;
  readonly dependencies: string[] = [];
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK];

  run(context: ITargetContext): void {
    try {
      const scanFiles = this.getScanFiles(context);
      if (scanFiles.length === 0) {
        return;
      }

      const processingResult = this.processWithLogging(scanFiles, context, '代码处理任务');

      // 计算包含@Serializable类的文件统计
      const serializableClassCount = processingResult.generatedFiles.reduce((sum, file) => {
        return sum + (file.serializerCount || 0);
      }, 0);

      Logger.info(`发现@Serializable类: ${serializableClassCount} 个`);
    } catch (error: any) {
      Logger.error(`代码处理任务执行失败: ${error.message}\n${error.stack}`);
      throw error;
    }
  }
}