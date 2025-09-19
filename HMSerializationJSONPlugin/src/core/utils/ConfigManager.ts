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

import { DeserializationMode, SerializationJsonGeneratorOptions } from '../Types';
import { PathConstants } from '../constants';

export class ConfigManager {
  private static instance: ConfigManager;
  private config: SerializationJsonGeneratorOptions | null = null;

  private constructor() {}

  public static getInstance(): ConfigManager {
    if (!ConfigManager.instance) {
      ConfigManager.instance = new ConfigManager();
    }
    return ConfigManager.instance;
  }

  public setConfig(config: SerializationJsonGeneratorOptions): void {
    this.config = config;
  }

  public getConfig(): SerializationJsonGeneratorOptions {
    return this.config || {
      ignoreModuleNames: [],
      scanDir: PathConstants.DEFAULT_SCAN_DIRS,
      saveGeneratedFile: false,
      deserializationMode: DeserializationMode.COARSE,
    };
  }

  public getImportRewriteConfig() {
    return this.config?.importRewrite || {
      enableImportRewrite: true,
      scanPaths: ['src/main/ets'],
      preserveOriginalImports: false
    };
  }

  public isImportRewriteEnabled(): boolean {
    return this.getImportRewriteConfig().enableImportRewrite;
  }
}