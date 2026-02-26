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

import { SourceFile } from 'ts-morph';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';
import { ClassAnalysis, InterfaceAnalysis } from '../../../Types';

/**
 * 文件名后缀
 */
export const FILE_NAME_SUFFIX = ".SendableSerialNames";

/**
 * 获得文件名
 * @param originalSourceFile 源文件
 */ 
export function getFileName(originalSourceFile: SourceFile): string {
  const baseNameWithoutExtension = originalSourceFile.getBaseNameWithoutExtension();
  const extensionName = originalSourceFile.getExtension();
  return `${baseNameWithoutExtension}${FILE_NAME_SUFFIX}${extensionName}`;
}

/**
 * 获得文件路径
 * @param originalSourceFile 源文件
 * @returns 文件路径
 */
export function getFilePath(originalSourceFile: SourceFile): string {
  const dirPath = originalSourceFile.getDirectoryPath();
  const fileName = getFileName(originalSourceFile);
  return SerializationPathUtil.join(dirPath, fileName);
}

/**
 * 获得模块路径
 * @param originalFileName 源文件名
 * @returns 模块路径
 */
export function getRelativeModulePath(originalFileName: string): string {
  const originFileNameWithoutExtension = SerializationPathUtil.removeFileExtension(originalFileName);
  const standaloneFileNameWithoutExtension = `${originFileNameWithoutExtension}${FILE_NAME_SUFFIX}`;
  return `./${standaloneFileNameWithoutExtension}`;
}

/**
 * 是否应该在单独文件中声明序列化名称
 * @param analysis 类或者接口的定义
 * @returns 是否应该在单独文件中声明序列化名称
 */
export function useStandaloneSerialNameDeclaration(analysis: ClassAnalysis | InterfaceAnalysis): boolean {
  if (onlyGenerateTempSerializer(analysis)) {
    // 只需要生成临时序列化器入口的话, 是不需要在生成类中定义序列化名称的
    return false;
  }
  if (analysis.type === 'interface') {
    return false;
  }
  return analysis.isSendable;
}

function onlyGenerateTempSerializer(analysis: ClassAnalysis | InterfaceAnalysis): boolean {
  if (analysis.type === 'interface') {
    return true;
  }
  return !analysis?.decorators?.serializable && !analysis?.implementsITSendableDirectly;
}