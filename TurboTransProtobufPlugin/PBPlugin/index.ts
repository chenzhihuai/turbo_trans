import { HvigorNode, HvigorPlugin} from '@ohos/hvigor'
import PBExecuteController from './tasks/PBExecuteController'

const PLUGIN_ID = "PBPlugin";
export function PBPluginGenerator(): HvigorPlugin {
    return {
      pluginId: PLUGIN_ID,
      apply(node: HvigorNode) {
        PBExecuteController.execute(node);
      }
    };
}