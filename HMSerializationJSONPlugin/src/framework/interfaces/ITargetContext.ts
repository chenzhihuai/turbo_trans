import { Target } from '@ohos/hvigor-ohos-plugin'
import { IModuleContext } from './IModuleContext'

export interface ITargetContext {
  readonly target: Target
  readonly context: IModuleContext

  /**
   * 获取当前目标的扫描文件
   * @returns 当前目标的扫描文件
   */
  getCurrentTargetScanFiles(): string[]

  /**
   * 为任务设置数据（用于任务间数据传递）
   * @param key 任务标识或数据键
   * @param data 任意数据
   */
  setTaskData(key: string, data: unknown): void

  /**
   * 获取任务数据（用于任务间数据传递）
   * @param key 任务标识或数据键
   */
  getTaskData<T = unknown>(key: string): T | undefined

  /**
   * 获取当前目标的生成根目录的绝对路径（默认: <module>/src/generated）
   */
  getGeneratedRootDir(): string

  /**
   * 将一个源文件的绝对路径映射到生成目录中的对应绝对路径（保持相对目录结构不变）
   * 例如：<module>/src/main/ets/models/a.ets -> <module>/src/generated/ets/models/a.ets
   */
  mapToGeneratedPath(absSourceFile: string): string
}
