import { HvigorLogger } from '@ohos/hvigor'
import { AbstractTask, ITargetContext } from '../../framework'
import { TaskConstants } from '../constants/TaskConstants'

/**
 * 代码生成任务
 * 负责内容：
 *  1. 生成序列化代码
 *  2. 生成反序列化代码
 */
export class CodeGenerationTask extends AbstractTask {
  readonly taskName: string = TaskConstants.CODE_GENERATION_TASK
  readonly dependencies: string[] = [TaskConstants.CODE_ANALYSIS_TASK]
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]
  run(context: ITargetContext): void {
    HvigorLogger.getLogger().info(`${context.target.getTargetName()}=======>CodeGenerationTask run`)
  }
}
