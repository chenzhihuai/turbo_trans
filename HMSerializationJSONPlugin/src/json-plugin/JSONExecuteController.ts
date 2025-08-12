import { HvigorNode, HvigorLogger } from '@ohos/hvigor'
import { OhosHapContext, Target } from '@ohos/hvigor-ohos-plugin'
import { TargetContextImpl } from './TargetContext'
import { AbstractExecuteController, IModuleContext, ITask } from '../framework'
import { SerializationJsonGeneratorOptions } from './type'
import { CodeAnalysisTask, CodeGenerationTask, ConfigUpdateTask } from './tasks'
import { ModuleContextImpl } from './ModuleContext'
import fs from 'fs'
import path from 'path'

export class JSONExcuteController extends AbstractExecuteController {
  private node: HvigorNode
  private options: SerializationJsonGeneratorOptions
  tasks: Set<ITask> = new Set()
  constructor(node: HvigorNode, options: SerializationJsonGeneratorOptions) {
    super()
    this.node = node
    this.options = options
  }

  execute(): void {
    // 在nodesEvaluated之后才能拿到moduleContext
    const moduleContext: OhosHapContext = this.node.getContext(this.node.getAllPluginIds()[0])
    const moduleJsonOpt = moduleContext.getModuleJsonOpt()
    const buildProfileOpt = moduleContext.getBuildProfileOpt()

    const context = new ModuleContextImpl(this.node, moduleContext, moduleJsonOpt, buildProfileOpt)

    context.initScanFiles(this.options.scanDir)

    // 1. 初始化任务
    this.initTasks()

    // 2. 按照target注册任务
    moduleContext.targets((target: Target) => {
      this.registerHvigorTasks(target, context)
    })
  }

  compile(): void {
    // 编译结束后清理生成目录：<module>/src/genetated
    try {
      const moduleContext: OhosHapContext = this.node.getContext(this.node.getAllPluginIds()[0])
      const moduleRoot = moduleContext.getModulePath()
      const generatedRootAbs = path.normalize(path.resolve(moduleRoot, './src/genetated'))

      if (fs.existsSync(generatedRootAbs)) {
        HvigorLogger.getLogger().info(`Cleaning generated directory: ${generatedRootAbs}`)
        fs.rmSync(generatedRootAbs, { recursive: true, force: true })
      } else {
        HvigorLogger.getLogger().info(`No generated directory to clean: ${generatedRootAbs}`)
      }
    } catch (e: any) {
      HvigorLogger.getLogger().warn(`Failed to clean generated directory: ${e?.message ?? e}`)
    }
  }

  private initTasks() {
    this.tasks.add(new CodeAnalysisTask())
    this.tasks.add(new CodeGenerationTask())
    this.tasks.add(new ConfigUpdateTask())
  }

  private registerHvigorTasks(target: Target, context: IModuleContext) {
    const targetContext = new TargetContextImpl(target, context)
    this.tasks.forEach(task => {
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
