import { HvigorNode } from '@ohos/hvigor'
import { IExecuteController } from '../interfaces/IExecuteController'

export abstract class AbstractExecuteController implements IExecuteController {
  protected node: HvigorNode
  protected moduleContext?: any

  constructor(node: HvigorNode) {
    this.node = node
  }

  abstract execute(): void

  abstract compile(): void
}
