import { HvigorNode, HvigorPlugin, hvigor } from '@ohos/hvigor';
import PBExecuteController from './src/tasks/PBExecuteController';
import { Config } from './src/constants/TypesConfig';

const PLUGIN_ID = "PBPlugin";

export function PBPluginGenerator(options: Config): HvigorPlugin {
  return {
    pluginId: PLUGIN_ID,
    async apply(node: HvigorNode) {
      node.subNodes(subNode => {
        const subNodeName = subNode.getNodeName();
        if (options.ignoreModuleNames.includes(subNodeName)) {
          return;
        }
        hvigor.nodesEvaluated(async () => {
          // 注册模块级任务
          PBExecuteController.execute(subNode, options);
        });
      });

    }
  };
}