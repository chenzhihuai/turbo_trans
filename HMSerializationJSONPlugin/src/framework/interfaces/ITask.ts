import { ITargetContext } from './ITargetContext'

export interface ITask {
  readonly taskName: string

  readonly dependencies: string[]

  readonly postDependencies: string[]

  run(context: ITargetContext): void | Promise<void>

  onError?(error: Error, context: ITargetContext): void
}
