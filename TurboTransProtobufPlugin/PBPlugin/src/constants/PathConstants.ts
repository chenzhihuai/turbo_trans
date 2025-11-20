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

import { Config } from './TypesConfig';
import path from 'path';
import os from 'os';
import fs from 'fs';

const platform = os.platform();
const exeExtension = platform === 'win32' ? '.exe' : '';

// 根据平台决定执行文件目录
let exeDir = path.resolve(__dirname, '../../../bin');
let srcDir = path.resolve(__dirname, '../../../include');
if (platform === 'win32') {
  const targetDir = '.hvigor/cache/include';
  const protocSource = path.join(exeDir, `protoc${exeExtension}`);
  const protocTarget = path.join(targetDir, `protoc${exeExtension}`);
  const pluginSource = path.join(exeDir, `protoc-gen-ArkTSPlugin${exeExtension}`);
  const pluginTarget = path.join(targetDir, `protoc-gen-ArkTSPlugin${exeExtension}`);

  const targetSrc = '.hvigor/cache/include/google/protobuf';
  const srcSource = path.join(srcDir, 'google/protobuf/any.proto');
  const srcTarget = path.join(targetSrc, 'any.proto');

  // 确保目标目录存在
  if (!fs.existsSync(targetDir)) {
    fs.mkdirSync(targetDir, { recursive: true });
  }
  if (!fs.existsSync(targetSrc)) {
    fs.mkdirSync(targetSrc, { recursive: true });
  }
  // 复制文件
  fs.copyFileSync(protocSource, protocTarget);
  fs.copyFileSync(pluginSource, pluginTarget);
  fs.copyFileSync(srcSource, srcTarget);

  exeDir = targetDir;
  srcDir = targetDir;
}

export const PathConstants: Config = {
  exePath: path.join(exeDir, `/protoc${exeExtension}`),
  pluginPath: path.join(exeDir, `/protoc-gen-ArkTSPlugin${exeExtension}`),
  saveDir: 'src/generated/ArkTS',
  optInfo: {
    namePattern: 'DefaultPattern',
    sendable: true,
    debug: false,
    generateFunctions:[]
  },
  scanDir: ['src/main'],
  srcDir: srcDir,
  ignoreModuleNames: [],
};