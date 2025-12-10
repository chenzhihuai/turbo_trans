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

import util from '@ohos.util';
import { common } from '@kit.AbilityKit';
import { collections } from '@kit.ArkTS';

export function Uint8ArrayToString(uint8Array: Uint8Array): string {
  let textDecoderOptions: util.TextDecoderOptions = {
    fatal: false,
    ignoreBOM: true
  };
  let decodeToStringOptions: util.DecodeToStringOptions = {
    stream: false
  };
  let textDecoder = util.TextDecoder.create('utf-8', textDecoderOptions);
  return textDecoder.decodeToString(uint8Array, decodeToStringOptions);
}

export function loadData(context: common.UIAbilityContext, fileName: string): ArrayBuffer {
  return context.resourceManager.getRawFileContentSync(fileName).buffer;
}

export function collectionsArraybufferToArraybuffer(sendableArraybuffer: collections.ArrayBuffer): ArrayBuffer {
  const collectionsUint8Array = new collections.Uint8Array(sendableArraybuffer);
  const uint8Array = new Uint8Array(sendableArraybuffer.byteLength);
  for (let index = 0; index < sendableArraybuffer.byteLength; index++) {
    uint8Array[index] = collectionsUint8Array[index];
  }
  return uint8Array.buffer;
}


export function arraybufferToCollectionsArraybuffer(arrayBuffer: ArrayBuffer): collections.ArrayBuffer {
  const uint8Array = new Uint8Array(arrayBuffer);
  const collectionsUint8Array = new collections.Uint8Array(arrayBuffer.byteLength);
  for (let index = 0; index < arrayBuffer.byteLength; index++) {
    collectionsUint8Array[index] = uint8Array[index];
  }
  return collectionsUint8Array.buffer;
}