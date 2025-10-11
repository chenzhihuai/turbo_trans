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

/**
 * 路径相关常量定义
 */
export class PathConstants {
  /** 默认源代码根目录 */
  static readonly DEFAULT_SOURCE_ROOT = './src/main'
  
  /** 生成代码根目录 */
  static readonly GENERATED_ROOT = './src/generated'
  
  /** 支持的文件扩展名 */
  static readonly ETS_EXTENSIONS = '.ets'
  
  /** 默认扫描目录 */
  static readonly DEFAULT_SCAN_DIRS = ['src/main/ets']
}