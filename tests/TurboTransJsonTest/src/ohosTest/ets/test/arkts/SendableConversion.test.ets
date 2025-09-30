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
import { HMJSON, IHMSerializable } from '@hadss/hmserialization-json';
import { describe, expect, it } from '@ohos/hypium';
import { collections } from '@kit.ArkTS';
import { SerializationErrorCodes } from '@hadss/hmserialization-core';
import { CannotOptimize1 } from 'turbotransjsontest/ets/model/sendable/OptimizeSendable';
import { SendableModel } from '../../../../main/ets/model/sendable/SendableModel';

export default function SendableConversionTest() {
  describe('SendableConversionTest', () => {
    const hmjson = HMJSON;

    it('convertCannotOptimize1ToAndFromSendable', 0, () => {
      const origin = new CannotOptimize1();
      const convertedSendable = (origin as IHMSerializable).convertToSendable();
      expect(convertedSendable).not().assertEqual(undefined);
      expect(convertedSendable === origin).assertEqual(false);

      const convertedOrigin = hmjson.toOrigin<CannotOptimize1>(convertedSendable!);
      expect(convertedOrigin === origin).assertEqual(false);
      expect(convertedOrigin === convertedSendable).assertEqual(false);
    });

    it('convertNonGeneratedSendableToOrigin_throwError', 0, () => {
      const nonGeneratedSendable1 = new SendableModel(
        undefined,
        null,
        true,
        666,
        'This is a normal non-generated sendable model',
        888n,
        new collections.Array<string>()
      );
      try {
        const origin1 = hmjson.toOrigin<undefined>(nonGeneratedSendable1);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.code)
          .assertEqual(SerializationErrorCodes.CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT);
        expect(e.message).assertContain('SendableModel');
      }
    });

    // todo by 叶宁 补充用例

  });
}