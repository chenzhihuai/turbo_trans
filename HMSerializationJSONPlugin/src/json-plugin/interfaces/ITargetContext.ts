import { Target } from '@ohos/hvigor-ohos-plugin'
import { IModuleContext } from './IModuleContext'
import { ITaskContext } from '../../core/interfaces/ITaskContext'

export interface ITargetContext extends ITaskContext {
  readonly target: Target
  readonly context: IModuleContext

  /**
   * 获取当前目标的扫描文件
   * @returns 当前目标的扫描文件
   */
  getCurrentTargetScanFiles(): string[]
}