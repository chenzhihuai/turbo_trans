/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { exec } from 'child_process';
import { HvigorNode } from '@ohos/hvigor';
import { PBConfig } from './PBConfig';
import { Config } from '../constants/TypesConfig';
import { Target } from '@ohos/hvigor-ohos-plugin';
import { Logger } from '../core/logger/Logger';
import path from 'path';

let totalExecutionTime: number = 0;

class PBExecuteController {
  public execute(subnode: HvigorNode, options: Config): void {
    // 获取上下文信息
    const hapContext = subnode.getContext(subnode.getAllPluginIds()[0]);
    hapContext?.targets((target: Target) => {
      const targetName = target.getTargetName();
      subnode.registerTask({
        name: targetName,
        // 任务执行逻辑主体函数
        run: async () => {
          let config: PBConfig = new PBConfig();
          config.setParas(options);
          config.parseParas();
          let cmdStr = config.getExeParaStr(subnode);
          if (cmdStr == '') {
            return;
          }
          try {
            const startTime = Date.now();
            let message = '';
            await new Promise<void>((resolve, reject) => {
              exec(cmdStr, { encoding: 'utf8' }, (error, stdout, stderr) => {
                if (error) {
                  if (!/Error\s*600\d/.test(stderr)) {
                    stderr = 'Error Code 6020: ' + stderr;
                  }
                  const errorMsg = new Error(stderr);
                  return reject(errorMsg);
                }
                message = stderr;
                resolve();
              });
            });
            const endTime = Date.now();
            const executionTime = endTime - startTime;
            totalExecutionTime += executionTime;
            if(config.debug){
              Logger.info(message);
            }
            const protoFiles = config.protoFiles;
            for (let i = 0; i < protoFiles.length; i++) {
              Logger.info(`Generating file: ${protoFiles[i]}... done`);
            }
            Logger.info(`Output directory: ${path.join(subnode.getNodePath(), config.saveDir)}`);
            Logger.info(`Generated ${protoFiles.length} files successfully in ${executionTime}ms`);
          } catch (error) {
            throw error;
          }
        },
        postDependencies: [`${targetName}@PreBuild`],
      });
    });
  }
}

export default new PBExecuteController();