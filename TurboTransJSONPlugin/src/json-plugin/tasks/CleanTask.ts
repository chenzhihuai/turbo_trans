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

import { ITask, Logger } from '../../core';
import { TaskConstants } from '../constants/TaskConstants';
import { ITargetContext } from '../interfaces/ITargetContext';
import SerializationPathUtil from '../../core/utils/SerializationPathUtil';

export class CleanTask implements ITask {
  readonly taskName: string = TaskConstants.CLEAN_TASK;
  readonly dependencies: string[] = []; // CLI任务无依赖
  readonly postDependencies: string[] = []; // CLI任务无依赖

  run(context: ITargetContext): void {
    Logger.info('Start the code cleaning task');

    const generatedRootDir: string = context.getOutputRoot();

    if (SerializationPathUtil.exist(generatedRootDir)) {
      Logger.info(`Clean up the generated directory: ${generatedRootDir}`);
      SerializationPathUtil.rmSync(generatedRootDir, { recursive: true, force: true });
    }
  }
}