import { IModuleContext, ITargetContext } from '../framework'
import { Target } from '@ohos/hvigor-ohos-plugin'

export class TargetContextImpl implements ITargetContext {
  readonly target: Target
  readonly context: IModuleContext

  constructor(target: Target, context: IModuleContext) {
    this.target = target
    this.context = context
  }

  /**
   * 获取当前目标的扫描文件
   * @returns 当前目标的扫描文件
   */
  getCurrentTargetScanFiles(): string[] {
    return []
  }
}
