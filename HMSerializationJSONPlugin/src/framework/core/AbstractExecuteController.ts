import { HvigorNode } from '@ohos/hvigor'
import { IExecuteController } from '../interfaces/IExecuteController'

export abstract class AbstractExecuteController implements IExecuteController {
  abstract execute(): void

  abstract compile(): void
}
