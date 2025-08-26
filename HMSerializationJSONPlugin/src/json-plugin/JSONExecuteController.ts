import { HvigorNode } from '@ohos/hvigor'
import { OhosHapContext, Target } from '@ohos/hvigor-ohos-plugin'
import { PathConstants, Logger } from '../core'
import { TargetContextImpl } from './TargetContext'
import { ModuleContextImpl } from './ModuleContext'
import { SerializationJsonGeneratorOptions } from './type'
import { AbstractExecuteController } from './base/AbstractExecuteController'
import { ITask } from './interfaces/ITask'
import { IModuleContext } from './interfaces/IModuleContext'
import { CodeAnalysisTask, CodeGenerationTask } from './tasks'
import fs from 'fs'
import path from 'path'

export class JSONExecuteController extends AbstractExecuteController {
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

    // 设置当前模块上下文，用于日志输出
    const moduleName = this.node.getNodeName()
    Logger.setModuleContext(moduleName)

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
    // 编译结束后清理生成目录：<module>/src/generated
    try {
      const moduleContext: OhosHapContext = this.node.getContext(this.node.getAllPluginIds()[0])
      const moduleRoot = moduleContext.getModulePath()
      const generatedRootAbs = path.normalize(path.resolve(moduleRoot, PathConstants.GENERATED_ROOT))

      if (fs.existsSync(generatedRootAbs) && !this.options.saveGeneratedFile) {
        Logger.info(`Cleaning generated directory: ${generatedRootAbs}`)
        // TODO: 暂定为不删除生成代码，使用hvigorw cleanGeneration命令进行删除
        // fs.rmSync(generatedRootAbs, { recursive: true, force: true })
      } else {
        Logger.info(`No generated directory to clean: ${generatedRootAbs}, saveGeneratedFile: ${this.options.saveGeneratedFile}`)
      }
    } catch (e: unknown) {
      const errorMessage = e instanceof Error ? e.message : String(e)
      Logger.warn(`Failed to clean generated directory: ${errorMessage}`)
    }
  }

  private initTasks() {
    this.tasks.add(new CodeAnalysisTask())
    this.tasks.add(new CodeGenerationTask())
  }

  private registerHvigorTasks(target: Target, context: IModuleContext) {
    const targetContext = new TargetContextImpl(target, context)
    this.tasks.forEach(task => {
      this.node.registerTask({
        name: `${target.getTargetName()}@${task.taskName}`,
        run: async () => {
          try {
            const result = task.run(targetContext)
            // 处理可能的Promise返回值
            if (result instanceof Promise) {
              await result
            }
          } catch (e: unknown) {
            const error = e instanceof Error ? e : new Error(String(e))
            task.onError?.(error, targetContext)
            throw error // 重新抛出错误以确保任务失败
          }
        },
        dependencies: task.dependencies.map(dep => `${target.getTargetName()}@${dep}`),
        postDependencies: task.postDependencies.map(dep => `${target.getTargetName()}@${dep}`)
      })
    })
  }
}
