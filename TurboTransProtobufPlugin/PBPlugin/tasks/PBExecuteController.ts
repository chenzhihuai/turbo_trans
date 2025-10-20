import { exec } from 'child_process'
import { hvigor, HvigorNode } from '@ohos/hvigor'
import { PBConfig } from './PBConfig'

class PBExecuteController {
    public execute(node: HvigorNode): void {
      node.registerTask({
        name: "PB",
        run(node: HvigorNode) {
          let config: PBConfig = new PBConfig();
          let paras: Record<string, string> = hvigor.getParameter().getExtParams();
          config.setParas(paras);
          config.parseParas(paras);
          let cmdStr = config.getExeParaStr(paras);
          if (cmdStr == "") {
            return;
          }
          console.log('cmdStr:' + cmdStr);
          exec(cmdStr, (error, stdout, stderr) => {
            if (error) {
              console.error('Application run failed:' + error.message);
              return;
            }

            console.error('Application run success.');
          });
        }
      });
    }
}

export default new PBExecuteController();