import { exec } from 'child_process';
import { HvigorNode } from '@ohos/hvigor';
import { PBConfig } from './PBConfig';
import { Config } from '../constants/TypesConfig';
import { OhosHapContext, OhosPluginId, Target } from '@ohos/hvigor-ohos-plugin';

class PBExecuteController {
  public execute(subnode: HvigorNode, options: Config): void {
    // 获取hap模块上下文信息
    const hapContext = subnode.getContext(subnode.getAllPluginIds()[0]);
    hapContext?.targets((target: Target) => {
      const targetName = target.getTargetName();
      subnode.registerTask({
        // 任务名称
        name: targetName,
        // 任务执行逻辑主体函数
        async run() {
          let config: PBConfig = new PBConfig();
          config.setParas(options);
          config.parseParas();
          let cmdStr = config.getExeParaStr(subnode);
          if (cmdStr == '') {
            return;
          }
          try {
            await new Promise<void>((resolve, reject) => {
              exec(cmdStr, (error, stdout, stderr) => {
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
          } catch (error) {
            // 捕获并重新抛出错误，让 hvigor 能够处理
            throw error;
          }
        },
        // 配置前置任务依赖
        dependencies: [`${targetName}@PreBuild`],
      });
    });
  }
}

export default new PBExecuteController();