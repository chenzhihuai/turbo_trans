import { HvigorNode, HvigorPlugin } from '@ohos/hvigor'
import { Hvigor } from '@ohos/hvigor/src/base/external/core/hvigor'
import { IExecuteController } from './framework/interfaces/IExecuteController'
import { JSONExcuteController } from './json-generator/JSONExecuteController'
import { SerializationJsonGeneratorOptions } from './json-generator/type'

const PLUGIN_ID = 'serializationJsonGenerator'

export function serializationJsonGenerator(
  hvigor: Hvigor,
  options: SerializationJsonGeneratorOptions = { ignoreModuleNames: [], scanDir: ['src/main/ets'] }
): HvigorPlugin {
  return {
    pluginId: PLUGIN_ID,
    apply(node: HvigorNode) {
      SerializationPluginManager.getInstance(hvigor).initialization(node, options)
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
      const executeController = new JSONExcuteController(subNode, options)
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
