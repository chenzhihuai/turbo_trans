import { HvigorNode } from '@ohos/hvigor'
import { Target } from '@ohos/hvigor-ohos-plugin'
import { TargetContextImpl } from './TargetContext'
import { AbstractExecuteController, IModuleContext, ITask } from '../framework'
import { SerializationJsonGeneratorOptions } from './type'
import { CodeAnalysisTask, CodeGenerationTask, ConfigUpdateTask, InitializeTask } from './tasks'
import { ModuleContextImpl } from './ModuleContext'

export class JSONExcuteController extends AbstractExecuteController {
  tasks: Set<ITask> = new Set()
  constructor(node: HvigorNode, options: SerializationJsonGeneratorOptions) {
    super(node)
  }

  execute(): void {
    // 在nodesEvaluated之后才能拿到moduleContext
    this.moduleContext = this.node.getContext(this.node.getAllPluginIds()[0])

    const context = new ModuleContextImpl(this.node, this.moduleContext)

    // 1. 初始化任务
    this.initTasks()

    // 2. 按照target注册任务
    this.moduleContext.targets((target: Target) => {
      this.registerHvigorTasks(target, context)
    })
  }

  compile(): void {}

  private initTasks() {
    this.tasks.add(new InitializeTask())
    this.tasks.add(new CodeAnalysisTask())
    this.tasks.add(new CodeGenerationTask())
    this.tasks.add(new ConfigUpdateTask())
  }

  private registerHvigorTasks(target: Target, context: IModuleContext) {
    this.tasks.forEach(task => {
      const targetContext = new TargetContextImpl(target, context)
      this.node.registerTask({
        name: `${target.getTargetName()}@${task.taskName}`,
        run: () => {
          try {
            task.run(targetContext)
          } catch (e: any) {
            task.onError?.(e, targetContext)
          }
        },
        dependencies: task.dependencies.map(dep => `${target.getTargetName()}@${dep}`),
        postDependencies: task.postDependencies.map(dep => `${target.getTargetName()}@${dep}`)
      })
    })
  }
}
