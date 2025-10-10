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

import fs from 'fs'
import { ITask, Logger } from '../../core';
import { TaskConstants } from '../constants/TaskConstants';
import { ITargetContext } from '../interfaces/ITargetContext';

/**
 * 清理任务
 * 删除所有生成的序列化代码文件
 */
export class CleanTask implements ITask {
  readonly taskName: string = TaskConstants.CLEAN_TASK
  readonly dependencies: string[] = [] // CLI任务无依赖
  readonly postDependencies: string[] = [] // CLI任务无依赖

  run(context: ITargetContext): void {
    try {
      Logger.info('开始执行代码清理任务')

      const generatedRootDir = context.getOutputRoot()
      
      if (fs.existsSync(generatedRootDir)) {
        Logger.info(`清理生成目录: ${generatedRootDir}`)
        fs.rmSync(generatedRootDir, { recursive: true, force: true })
        Logger.info('生成目录清理完成')
      } else {
        Logger.info(`生成目录不存在，无需清理: ${generatedRootDir}`)
      }
    } catch (error) {
      Logger.error(`代码清理任务执行失败: ${error}`)
      throw error
    }
  }

  onError(error: Error, context: ITargetContext): void {
    Logger.error(`清理任务执行出错: ${error.message}\n${error.stack}`)
  }
}