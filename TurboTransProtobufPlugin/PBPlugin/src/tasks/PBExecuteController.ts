import { exec } from 'child_process';
import { HvigorNode } from '@ohos/hvigor';
import { PBConfig } from './PBConfig';
import { Config } from '../constants/TypesConfig';

class PBExecuteController {
  public execute(node: HvigorNode, options: Config): void {
    node.registerTask({
      name: "PB",
      async run() {
        let config: PBConfig = new PBConfig();
        config.setParas(options);
        config.parseParas();
        let cmdStr = config.getExeParaStr();
        if (cmdStr.length == 0) {
          return;
        }
        try {
          for (const cmd of cmdStr) {
            await new Promise<void>((resolve, reject) => {
              exec(cmd, (error, stdout, stderr) => {
                if (error) {
                  if (!/Error\s*600\d/.test(stderr)) {
                    stderr = 'Error Code 6020: ' + stderr;
                  }
                  const errorMsg = new Error(stderr);
                  return reject(errorMsg);
                }
                console.log(stderr);
                resolve();
              });
            });
          }
        } catch (error) {
          // 捕获并重新抛出错误，让 hvigor 能够处理
          throw error;
        }
      }
    });
  }
}

export default new PBExecuteController();