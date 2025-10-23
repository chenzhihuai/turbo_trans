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

import { SerializationError, SerializationErrorCodes } from '@hadss/turbo-trans-core';
import { json } from '@hadss/turbo-trans-json';
import { describe, expect, it } from '@ohos/hypium';
import { Champion } from 'turbotransjsontest/ets/model/Champion';
import { StrictModeChampion } from 'turbotransjsontest/ets/model/StrictModeChampion';

export default function RequiredDecoratorTest() {
  describe('RequiredDecoratorTest', () => {
    const tjson = json({ verifyDecodingType: true });
    const toDecode1 = '{"winner":{"gender":true,"age":30,"name":"Super Man","money":88888888}}';
    const toDecode2 = '{"winner":{"gender":true,"age":30,"name":"Super Man","money":88888888},"cashPrize":0}';
    const toDecode3 = '{"winner":{"gender":true,"age":30,"name":"Super Man","money":88888888},"cashPrize":5000000}';

    it('decodeInPreciseMode_withoutCashPrizeInStrictMode_throwMissingRequiredPropertyError', 0, () => {
      try {
        tjson.decodeFromString<StrictModeChampion>(toDecode1, StrictModeChampion);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
        expect(e.message).assertContain('cashPrize');
      }
    });

    it('decode_withDefaultCashPrize_success', 0, () => {
      const decoded = tjson.decodeFromString<Champion>(toDecode2, Champion);
      expect(decoded.cashPrize).assertEqual(0n);
    });

    it('decode_withNonDefaultCashPrize_success', 0, () => {
      const decoded = tjson.decodeFromString<Champion>(toDecode3, Champion);
      expect(decoded.cashPrize).assertEqual(5_000_000n);
    });
  });
}