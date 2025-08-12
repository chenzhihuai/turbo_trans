import { HvigorNode } from '@ohos/hvigor'
import { IModuleContext } from '../framework'

export class ModuleContextImpl implements IModuleContext {
  node: HvigorNode
  moduleContext: any
  
  constructor(node: HvigorNode, moduleContext: any) {
    this.node = node
    this.moduleContext = moduleContext
  }
}
