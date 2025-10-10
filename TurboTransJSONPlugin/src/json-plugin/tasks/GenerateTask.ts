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

import { TaskConstants } from '../constants/TaskConstants';
import { ITargetContext } from '../interfaces/ITargetContext';
import { BaseTask } from './BaseTask';

/**
 * 生成任务
 * 单次扫描和生成序列化代码
 */
export class GenerateTask extends BaseTask {
  readonly taskName: string = TaskConstants.GENERATE_TASK;
  readonly dependencies: string[] = []; // CLI任务无依赖
  readonly postDependencies: string[] = []; // CLI任务无依赖

  run(context: ITargetContext): void {
    try {
      const scanFiles = this.getScanFiles(context);
      if (scanFiles.length === 0) {
        return;
      }

      this.processWithLogging(scanFiles, context, '代码生成任务');
    } catch (error) {
      throw error;
    }
  }
}