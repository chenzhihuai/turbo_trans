import { IExecuteController } from '../interfaces/IExecuteController'

export abstract class AbstractExecuteController implements IExecuteController {
  abstract execute(): void | Promise<void>
  abstract compile(): void | Promise<void>
}