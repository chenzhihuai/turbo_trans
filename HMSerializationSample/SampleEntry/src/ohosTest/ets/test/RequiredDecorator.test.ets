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

import { SerializationError, SerializationErrorCodes } from '@hadss/hmserialization-core';
import { HMJSON } from '@hadss/hmserialization-json';
import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it } from '@ohos/hypium';
import { Champion } from 'sampleentry/ets/model/Champion';

export default function RequiredDecorator() {
  describe('RequiredDecorator', () => {
    const hmjson = HMJSON;
    const toDecode1 = '{"winner":{"gender":true,"age":30,"name":"Super Man","money":88888888}}';
    const toDecode2 = '{"winner":{"gender":true,"age":30,"name":"Super Man","money":88888888},"cashPrize":0}';
    const toDecode3 = '{"winner":{"gender":true,"age":30,"name":"Super Man","money":88888888},"cashPrize":5000000}';
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    });
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    });
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    });
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    });

    it('decodeInPreciseMode_withoutCashPrize_throwError', 0, () => {
      try {
        hmjson.decodeFromString<Champion>(toDecode1, Champion);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
        expect(e.message).assertContain('cashPrize');
      }
    });

    it('decode_withDefaultCashPrize_success', 0, () => {
      const decoded = hmjson.decodeFromString<Champion>(toDecode2, Champion);
      expect(decoded.cashPrize).assertEqual(0n);
    });

    it('decode_withNonDefaultCashPrize_success', 0, () => {
      const decoded = hmjson.decodeFromString<Champion>(toDecode3, Champion);
      expect(decoded.cashPrize).assertEqual(5_000_000n);
    });
  });
}