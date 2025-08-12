import { AbstractTask, ITargetContext } from '../../framework'
import { TaskConstants } from '../constants/TaskConstants'

/**
 * 初始化任务
 * 负责内容：
 *  1. 初始化任务上下文
 *  2. 初始化任务依赖
 *  3. 初始化任务后依赖
 */
export class InitializeTask extends AbstractTask {
  readonly taskName: string = TaskConstants.INITIALIZE_TASK
  readonly dependencies: string[] = []
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]
  run(context: ITargetContext): void {}
}
