import { HvigorLogger } from '@ohos/hvigor'
import { AbstractTask, ITargetContext } from '../../framework'
import { TaskConstants } from '../constants/TaskConstants'

/**
 * 配置更新任务
 * 负责内容：
 *  1. 更新配置文件
 *  2. 处理混淆配置
 */
export class ConfigUpdateTask extends AbstractTask {
  readonly taskName: string = TaskConstants.CONFIG_UPDATE_TASK
  readonly dependencies: string[] = [TaskConstants.CODE_GENERATION_TASK]
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]
  run(context: ITargetContext): void {
    HvigorLogger.getLogger().info(`${context.target.getTargetName()}=======>ConfigUpdateTask run`)
  }
}
