import { ITaskContext } from './ITaskContext'

export interface ITask {
  readonly taskName: string

  readonly dependencies: string[]

  readonly postDependencies: string[]

  run(context: ITaskContext): void | Promise<void>

  onError?(error: Error, context: ITaskContext): void
}