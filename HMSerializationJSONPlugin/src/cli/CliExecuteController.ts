import { HvigorNode } from '@ohos/hvigor'
import { AbstractExecuteController, ITask, Logger } from '../core'
import { SerializationJsonGeneratorOptions } from '../core/types/AnalysisTypes'
import { CLIContextImpl } from './CLIContext'
import { GenerateTask, CleanTask, WatchTask } from './tasks'

export class CliExecuteController extends AbstractExecuteController {
  private node: HvigorNode
  private options: SerializationJsonGeneratorOptions
  private tasks: Set<ITask> = new Set()

  constructor(node: HvigorNode, options: SerializationJsonGeneratorOptions) {
    super()
    this.node = node
    this.options = options
  }

  execute(): void {
    // 设置当前模块上下文，用于日志输出
    const moduleName = this.node.getNodeName()
    Logger.setModuleContext(moduleName)

    // 1. 初始化任务
    this.initTasks()

    // 2. 注册CLI任务到Hvigor
    this.registerHvigorTasks()
  }

  compile(): void {
    // CLI环境下编译完成后的清理逻辑可以在这里实现
    // 暂时留空，根据需要后续补充
  }

  private initTasks(): void {
    this.tasks.add(new GenerateTask())
    this.tasks.add(new CleanTask())
    this.tasks.add(new WatchTask())
  }

  private registerHvigorTasks(): void {
    // 创建CLI上下文
    const cliContext = new CLIContextImpl(this.node, this.options)
    
    // 初始化扫描文件
    if (this.options.scanDir && this.options.scanDir.length > 0) {
      cliContext.initScanFiles(this.options.scanDir)
    }

    this.tasks.forEach(task => {
      this.node.registerTask({
        name: task.taskName,
        run: async () => {
          try {
            const result = task.run(cliContext)
            if(result instanceof Promise) {
              await result
            }
          } catch (e: unknown) {
            const error = e instanceof Error ? e : new Error(String(e))
            task.onError?.(error, cliContext)
            throw error // 重新抛出错误以确保任务失败
          }
        },
        // CLI任务通常没有依赖关系，但保留这个机制以防需要
        dependencies: task.dependencies,
        postDependencies: task.postDependencies
      })
    })
  }
}