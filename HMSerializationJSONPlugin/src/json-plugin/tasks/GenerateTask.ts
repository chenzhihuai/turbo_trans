import { TaskConstants } from '../constants/TaskConstants';
import { ITargetContext } from '../interfaces/ITargetContext';
import { BaseTask } from './BaseTask';

/**
 * 生成任务
 * 单次扫描和生成序列化代码
 */
export class GenerateTask extends BaseTask {
  readonly taskName: string = TaskConstants.GENERATE_TASK;
  readonly dependencies: string[] = []; // CLI任务无依赖
  readonly postDependencies: string[] = []; // CLI任务无依赖

  run(context: ITargetContext): void {
    try {
      const scanFiles = this.getScanFiles(context);
      if (scanFiles.length === 0) {
        return;
      }

      this.processWithLogging(scanFiles, context, '代码生成任务');
    } catch (error) {
      throw error;
    }
  }
}