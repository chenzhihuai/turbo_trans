import { ITask } from "../interfaces"
import { ITaskContext } from "../interfaces/ITaskContext"

export abstract class AbstractTask implements ITask {
  abstract readonly taskName: string

  abstract readonly dependencies: string[]

  abstract readonly postDependencies: string[]

  abstract run(context: ITaskContext): void | Promise<void>

  onError?(error: Error, context: ITaskContext): void {}
}