import { HvigorNode, HvigorPlugin} from '@ohos/hvigor';
import PBExecuteController from './src/tasks/PBExecuteController';
import { Config } from './src/constants/TypesConfig';

const PLUGIN_ID = "PBPlugin";

export function PBPluginGenerator(options: Config): HvigorPlugin {
  return {
    pluginId: PLUGIN_ID,
    apply(node: HvigorNode) {
      PBExecuteController.execute(node, options);
    }
  };
}