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

// 文件名常量
const PROTOC_FILENAME = `protoc${exeExtension}`;
const PLUGIN_FILENAME = `protoc-gen-ArkTS${exeExtension}`;
const ANY_PROTO_FILENAME = 'any.proto';

// 根据平台决定执行文件目录
let exeDir = path.resolve(__dirname, '../../../bin');
let srcDir = path.resolve(__dirname, '../../../include/google/protobuf');

if (platform === 'win32') {
  const cacheDir = path.join('.hvigor/cache/protoc-gen-ArkTS');
  const includeDir = path.join(cacheDir, 'include/google/protobuf');

  // 确保目标目录存在
  if (!fs.existsSync(cacheDir)) {
    fs.mkdirSync(cacheDir, { recursive: true });
  }
  if (!fs.existsSync(includeDir)) {
    fs.mkdirSync(includeDir, { recursive: true });
  }

  // 复制文件
  fs.copyFileSync(path.join(exeDir, PROTOC_FILENAME), path.join(cacheDir, PROTOC_FILENAME));
  fs.copyFileSync(path.join(exeDir, PLUGIN_FILENAME), path.join(cacheDir, PLUGIN_FILENAME));
  fs.copyFileSync(path.join(srcDir, ANY_PROTO_FILENAME), path.join(includeDir, ANY_PROTO_FILENAME));

  exeDir = cacheDir;
  srcDir = path.join(cacheDir, 'include');
}

export const PathConstants: Config = {
  exePath: path.join(exeDir, PROTOC_FILENAME),
  pluginPath: path.join(exeDir, PLUGIN_FILENAME),
  saveDir: 'src/generated/ArkTS',
  namePattern: 'DefaultPattern',
  sendable: false,
  debug: false,
  enableFunctions: [],
  scanDir: ['src/main'],
  srcDir: srcDir,
  ignoreModuleNames: [],
};