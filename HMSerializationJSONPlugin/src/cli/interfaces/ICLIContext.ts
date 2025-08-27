import { HvigorNode } from '@ohos/hvigor'
import { ITaskContext } from '../../core/interfaces/ITaskContext'
import { SerializationJsonGeneratorOptions } from '../../core/types/AnalysisTypes'

/**
 * CLI上下文接口
 * 类似ITargetContext，但不依赖Target和ModuleContext
 */
export interface ICLIContext extends ITaskContext {
  /**
   * 获取Hvigor节点
   */
  readonly node: HvigorNode

  /**
   * 获取配置选项
   */
  readonly options: SerializationJsonGeneratorOptions

  /**
   * 获取模块名称
   */
  getModuleName(): string

  /**
   * 获取扫描文件列表（类似getCurrentTargetScanFiles）
   */
  getScanFiles(): string[]

  /**
   * 获取模块根目录
   */
  getModuleRoot(): string

  /**
   * 初始化扫描文件
   */
  initScanFiles(scanDir: string[]): void
}