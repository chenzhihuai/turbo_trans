import { HvigorNode, HvigorPlugin } from '@ohos/hvigor'
import { Hvigor } from '@ohos/hvigor/src/base/external/core/hvigor'
import { IExecuteController } from './json-plugin/interfaces/IExecuteController'
import { JSONExecuteController } from './json-plugin/JSONExecuteController'
import { SerializationJsonGeneratorOptions } from './json-plugin/type'
import { PathConstants, StringConstants } from './core'

const PLUGIN_ID = StringConstants.PLUGIN_ID
const DEFAULT_OPTIONS: SerializationJsonGeneratorOptions = {
  ignoreModuleNames: [],
  scanDir: PathConstants.DEFAULT_SCAN_DIRS,
  saveGeneratedFile: false
}

export function serializationJsonGenerator(hvigor: Hvigor, options: SerializationJsonGeneratorOptions = DEFAULT_OPTIONS): HvigorPlugin {
  return {
    pluginId: PLUGIN_ID,
    apply(node: HvigorNode) {
      SerializationPluginManager.getInstance(hvigor).initialization(node, options)
      CLIPluginManager.getInstance(hvigor).initialization(node, options)
    }
  }
}

class SerializationPluginManager {
  private static instance: SerializationPluginManager | null
  private moduleExecuteControllers: Set<IExecuteController> = new Set()

  private constructor(hvigor: Hvigor) {
    this.setupHvigorHooks(hvigor)
  }

  static getInstance(hvigor: Hvigor): SerializationPluginManager {
    if (!SerializationPluginManager.instance) {
      SerializationPluginManager.instance = new SerializationPluginManager(hvigor)
    }
    return SerializationPluginManager.instance
  }

  public initialization(node: HvigorNode, options: SerializationJsonGeneratorOptions) {
    node.subNodes(subNode => {
      const subNodeName = subNode.getNodeName()
      if (options.ignoreModuleNames.includes(subNodeName)) {
        return
      }
      const executeController = new JSONExecuteController(subNode, options)
      this.moduleExecuteControllers.add(executeController)
    })
  }

  private setupHvigorHooks(hvigor: Hvigor) {
    hvigor.nodesEvaluated(() => {
      this.handleNodesEvaluated()
    })

    hvigor.buildFinished(() => {
      this.handleBuildFinished()
    })
  }

  private handleNodesEvaluated() {
    this.moduleExecuteControllers.forEach(controller => {
      controller.execute()
    })
  }

  private handleBuildFinished() {
    this.moduleExecuteControllers.forEach(controller => {
      controller.compile()
    })
    this.moduleExecuteControllers.clear()
    SerializationPluginManager.instance = null
  }
}

class CLIPluginManager {
  private static instance: CLIPluginManager | null

  private constructor(hvigor: Hvigor) {
    // CLI插件不需要Hvigor生命周期钩子，它是独立运行的
  }

  static getInstance(hvigor: Hvigor): CLIPluginManager {
    if (!CLIPluginManager.instance) {
      CLIPluginManager.instance = new CLIPluginManager(hvigor)
    }
    return CLIPluginManager.instance
  }

  public initialization(node: HvigorNode, options: SerializationJsonGeneratorOptions) {
    node.subNodes(subNode => {
      const subNodeName = subNode.getNodeName()
      if (options.ignoreModuleNames.includes(subNodeName)) {
        return
      }
      // 为每个子模块创建简化CLI插件实例
      // TODO: cli环境待实现
      // const cliPlugin = new SimpleCLICodeGenerationPlugin()
      // 注册任务但不需要apply到node，因为CLI是独立运行的
      // cliPlugin.registerTasks()
    })
  }
}
