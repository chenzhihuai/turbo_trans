/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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

const SRC_MAIN_PATH_SEGMENT = 'src/main/';
const SRC_GENERATED_PATH_SEGMENT = 'src/generated/';

/**
 * 标准化文件路径
 * @param sourceFilePath 源文件路径
 * @returns 标准化文件路径
 */
export function normalizePath(sourceFilePath: string): string {
  // 统一路径分隔符为正斜杠
  return sourceFilePath.replace(/\\/g, '/');
}

/**
 * 从源文件路径中提取 src/main 或 src/generated 后的相对路径
 * @param normalizedPath 源文件的标准路径
 * @returns src/main 或 src/generated 后的相对路径, 无法提取时返回 undefined
 */
export function calcRelativePath(normalizedPath: string): string | undefined {
  // 尝试从 src/main/ 或 src/generated/ 中提取相对路径
  // 第一次编译时 ArkAnalyzer 找到 src/main/，后续编译可能找到 src/generated/
  const srcMainIndex = normalizedPath.indexOf(SRC_MAIN_PATH_SEGMENT);
  if (srcMainIndex !== -1) {
    return normalizedPath.substring(srcMainIndex + SRC_MAIN_PATH_SEGMENT.length);
  }
  const srcGeneratedIndex = normalizedPath.indexOf(SRC_GENERATED_PATH_SEGMENT);
  if (srcGeneratedIndex !== -1) {
    return normalizedPath.substring(srcGeneratedIndex + SRC_GENERATED_PATH_SEGMENT.length);
  }
  return undefined;
}