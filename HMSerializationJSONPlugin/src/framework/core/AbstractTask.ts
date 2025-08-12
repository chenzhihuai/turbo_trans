import { ITask } from '../interfaces/ITask'
import { ITargetContext } from '../interfaces/ITargetContext'

export abstract class AbstractTask implements ITask {
  abstract readonly taskName: string

  abstract readonly dependencies: string[]

  abstract readonly postDependencies: string[]

  abstract run(context: ITargetContext): void | Promise<void>

  onError?(error: Error, context: ITargetContext): void {}
}
