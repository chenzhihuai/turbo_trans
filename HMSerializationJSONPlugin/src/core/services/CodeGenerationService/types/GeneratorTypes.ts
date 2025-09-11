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

import { SourceFile } from 'ts-morph';
import { AnalysisResult, ITaskContext } from '../../..';

/**
 * 代码生成器通用接口
 */
export interface ICodeGenerator {
  /**
   * 判断是否能处理指定的分析结果
   */
  canHandle(result: AnalysisResult): boolean;

  /**
   * 生成代码到源文件
   */
  generate(sourceFile: SourceFile, result: AnalysisResult | AnalysisResult[], context?: ITaskContext): void;

  /**
   * 清理资源（可选）
   */
  dispose?(): void;
}

export interface IGenerationResult {
  generatedFiles: IGeneratedFile[];
  skippedFiles: string[];
}

export interface IGeneratedFile {
  sourcePath: string;
  outputPath: string;
  contentLength: number;
  serializerCount: number;
  generatedAt: number;
  contentHash?: string;
}
