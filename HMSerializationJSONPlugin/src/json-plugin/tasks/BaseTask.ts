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

import { ITask, Logger, ImportRewriteServiceImpl, ImportRewriteConfigManager, CodeGenerationEngine } from '../../core';
import { ITargetContext } from '../interfaces/ITargetContext';

/**
 * 基础任务抽象类
 * 提供通用的任务执行框架和代码生成引擎
 */
export abstract class BaseTask implements ITask {
  abstract readonly taskName: string;
  abstract readonly dependencies: string[];
  abstract readonly postDependencies: string[];

  protected readonly engine = new CodeGenerationEngine();

  /**
   * 获取扫描文件列表并验证
   */
  protected getScanFiles(context: ITargetContext): string[] {
    const scanFiles = context.getCurrentTargetScanFiles();

    if (!scanFiles || scanFiles.length === 0) {
      Logger.debug('没有待处理的源文件');
      return [];
    }

    return scanFiles;
  }

  /**
   * 执行统一代码生成并记录结果
   */
  protected processWithLogging(scanFiles: string[], context: ITargetContext, taskName: string) {
    Logger.debug(`开始执行${taskName}，处理 ${scanFiles.length} 个文件`);

    const processingResult = this.engine.processFilesUnified(scanFiles, context);

    const totalGenerated = processingResult.generatedFiles.length;
    const totalSkipped = processingResult.skippedFiles.length;

    Logger.info(`${taskName}完成：生成 ${totalGenerated} 个文件，跳过 ${totalSkipped} 个文件`);

    // 执行导入重写功能
    this.executeImportRewrite(context, taskName);

    return processingResult;
  }

  /**
   * 执行导入重写功能
   */
  protected executeImportRewrite(context: ITargetContext, taskName: string): void {
    try {
      const configManager = ImportRewriteConfigManager.getInstance();

      if (!configManager.isImportRewriteEnabled()) {
        Logger.info('导入重写功能已禁用');
        return;
      }

      Logger.debug(`开始执行导入重写 - ${taskName}`);

      // 收集生成文件信息
      const generatedFileInfos = this.engine.collectGeneratedFileInfos(context);

      if (generatedFileInfos.length === 0) {
        Logger.debug('没有生成文件，跳过导入重写');
        return;
      }

      // 获取导入重写配置
      const importRewriteConfig = configManager.getImportRewriteConfig();

      // 执行导入重写
      const importRewriteService = new ImportRewriteServiceImpl();
      importRewriteService.rewriteImports(
        context,
        generatedFileInfos,
        importRewriteConfig
      );

      Logger.info(`导入重写完成 - ${taskName}`);
    } catch (error) {
      Logger.error(`导入重写执行出错: ${error}`);
      // 导入重写失败不应该影响主要的代码生成流程
    } finally {
      // 清理代码生成引擎资源
      this.engine.cleanup();
    }
  }

  /**
   * 默认错误处理
   */
  onError?(error: Error, context: ITargetContext): void {
    Logger.error(`${this.taskName}执行出错: ${error.message}\n${error.stack}`);
  }

  /**
   * 子类需要实现的运行方法
   */
  abstract run(context: ITargetContext): void | Promise<void>;
}