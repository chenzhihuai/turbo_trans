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

import { abilityDelegatorRegistry } from '@kit.TestKit';
import util from '@ohos.util';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();
const context = delegator.getAppContext();

export function loadDataToString(filename: string): string {
  const rawFileData = context.resourceManager.getRawFileContentSync(filename);
  const decoder = util.TextDecoder.create('utf-8');
  return decoder.decodeToString(rawFileData);
}

export function loadDataToArrayBuffer(filename: string): ArrayBuffer {
  const rawFileData = context.resourceManager.getRawFileContentSync(filename);
  return rawFileData.buffer;
}