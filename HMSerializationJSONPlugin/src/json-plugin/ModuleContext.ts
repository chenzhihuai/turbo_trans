import { FileUtil, HvigorNode } from '@ohos/hvigor'
import { IModuleContext } from './interfaces/IModuleContext'
import fs from 'fs'

export class ModuleContextImpl implements IModuleContext {
  readonly node: HvigorNode
  readonly moduleContext: any
  readonly moduleJsonOpt: any
  readonly buildProfileOpt: any
  readonly scanFiles: string[] = []

  constructor(node: HvigorNode, moduleContext: any, moduleJsonOpt: any, buildProfileOpt: any) {
    this.node = node
    this.moduleContext = moduleContext
    this.moduleJsonOpt = moduleJsonOpt
    this.buildProfileOpt = buildProfileOpt
  }

  public initScanFiles(scanDir: string[]): void {
    scanDir.forEach(dir => {
      const scanPath = FileUtil.pathResolve(this.moduleContext.getModulePath(), dir)
      this.deepScan(scanPath, '', this.scanFiles)
    })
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
