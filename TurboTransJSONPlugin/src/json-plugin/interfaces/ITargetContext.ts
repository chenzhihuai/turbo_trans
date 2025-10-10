import { Target } from '@ohos/hvigor-ohos-plugin'
import { IModuleContext } from './IModuleContext'
import { ITaskContext } from '../../core'

export interface ITargetContext extends ITaskContext {
  readonly target: Target
  readonly context: IModuleContext

  getCurrentTargetScanFiles(): string[]
}