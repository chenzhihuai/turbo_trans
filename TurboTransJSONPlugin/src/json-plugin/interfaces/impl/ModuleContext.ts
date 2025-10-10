import { HvigorNode } from '@ohos/hvigor'
import { IModuleContext } from '../IModuleContext'
import SerializationPathUtil from '../../../core/utils/SerializationPathUtil';

export class ModuleContextImpl implements IModuleContext {
  readonly node: HvigorNode
  readonly moduleContext: any
  readonly buildProfileOpt: any
  readonly scanFiles: string[] = []

  constructor(node: HvigorNode, moduleContext: any, buildProfileOpt: any) {
    this.node = node
    this.moduleContext = moduleContext
    this.buildProfileOpt = buildProfileOpt
  }

  initScanFiles(scanDir: string[]): void {
    scanDir.forEach(dir => {
      const scanPath = SerializationPathUtil.pathResolve(this.moduleContext.getModulePath(), dir)
      this.scanFiles.push(...SerializationPathUtil.scanEtsFiles(scanPath))
    })
  }
}
