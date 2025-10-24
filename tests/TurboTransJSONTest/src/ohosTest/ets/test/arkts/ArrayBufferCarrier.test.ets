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
import { describe, expect, it } from '@ohos/hypium';
import { util } from '@kit.ArkTS';
import { json } from '@hadss/turbo-trans-json';
import { Person } from 'turbotransjsontest/ets/model/Person';

export default function ArrayBufferCarrierTest() {
  describe('ArrayBufferCarrierTest', () => {
    const tjson = json({ verifyDecodingType: true });

    it('codec', 0, () => {
      const toEncode = new Person(true, 66, 'My Name', 1_000n);
      const encodedBuffer = tjson.encodeToBuffer(toEncode);
      const encodedString = '{"gender":true,"age":66,"name":"My Name","money":1000}';
      const encodedBufferContent = bufferToUint8Array(encodedBuffer);
      const encodedStringContent = stringToUint8Array(encodedString);
      expect(encodedBufferContent.length === encodedStringContent.length).assertEqual(true);
      expect(encodedBufferContent.length).assertLarger(0);
      for (let i = 0; i < encodedBufferContent.length; i++) {
        expect(encodedBufferContent[i] === encodedStringContent[i]).assertEqual(true);
      }

      const decoded = tjson.decodeFromBuffer<Person>(encodedBuffer, Person);
      expect(decoded.gender).assertEqual(true);
      expect(decoded.age).assertEqual(66);
      expect(decoded.name).assertEqual('My Name');
      expect(decoded.money).assertEqual(1_000n);
    });

  });
}

function stringToUint8Array(str: string): Uint8Array {
  const encoder = util.TextEncoder.create('utf-8');
  return encoder.encodeInto(str);
}

function bufferToUint8Array(buffer: ArrayBuffer): Uint8Array {
  return new Uint8Array(buffer);
}