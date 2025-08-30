import path from 'path'
import fs from 'fs'
import { FileUtil, hvigor, HvigorNode } from '@ohos/hvigor'
import { ICLIContext } from './interfaces/ICLIContext'
import { SerializationJsonGeneratorOptions } from '../core/types/AnalysisTypes'
import { PathConstants } from '../core'

/**
 * CLI上下文实现
 * 类似TargetContextImpl，但简化了逻辑，不依赖Target和ModuleContext
 */
export class CLIContextImpl implements ICLIContext {
  readonly node: HvigorNode
  readonly options: SerializationJsonGeneratorOptions
  private readonly taskDataMap = new Map<string, unknown>()
  private readonly scanFiles: string[] = []

  constructor(node: HvigorNode, options: SerializationJsonGeneratorOptions) {
    this.node = node
    this.options = options
  }

  getModuleName(): string {
    return this.node.getNodeName()
  }

  getScanFiles(): string[] {
    return this.scanFiles
  }

  getModuleRoot(): string {
    return this.node.getNodePath()
  }

  initScanFiles(scanDir: string[]): void {
    const moduleRoot = this.getModuleRoot()
    scanDir.forEach(dir => {
      const scanPath = FileUtil.pathResolve(moduleRoot, dir)
      this.deepScan(scanPath, '', this.scanFiles)
    })
  }

  setTaskData(key: string, data: unknown): void {
    this.taskDataMap.set(key, data)
  }

  getTaskData<T>(key: string): T | undefined {
    return this.taskDataMap.get(key) as T | undefined
  }

  getGeneratedRootDir(): string {
    const moduleRoot = this.getModuleRoot()
    const absolutePath = path.resolve(moduleRoot, PathConstants.GENERATED_ROOT)
    return path.normalize(absolutePath)
  }

  mapToGeneratedPath(absSourceFile: string): string {
    const moduleRoot = this.getModuleRoot()
    const relativePath = path.relative(moduleRoot, absSourceFile)

    // 移除src前缀，如果存在的话
    const normalizedPath = relativePath.startsWith('src' + path.sep) ? relativePath.substring(4) : relativePath

    return path.resolve(this.getGeneratedRootDir(), normalizedPath)
  }

  private deepScan(scanPath: string, filePath: string, scanFiles: string[]) {
    let resolvePath = FileUtil.pathResolve(scanPath, filePath)
    if (!FileUtil.exist(resolvePath)) {
      return
    }
    if (FileUtil.isDictionary(resolvePath)) {
      const files: string[] = fs.readdirSync(resolvePath)
      files.forEach(file => {
        this.deepScan(resolvePath, file, scanFiles)
      })
    } else {
      // 只扫描.ets文件
      if (resolvePath.endsWith('.ets')) {
        scanFiles.push(resolvePath)
      }
    }
  }
}
