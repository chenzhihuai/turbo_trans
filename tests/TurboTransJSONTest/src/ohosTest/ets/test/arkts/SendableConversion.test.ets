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
import { collections } from '@kit.ArkTS';
import { SendableModel } from '../../../../main/ets/model/sendable/SendableModel';
import { Person } from 'turbotransjsontest/ets/model/Person';
import { ITSerializable, TJSON } from '@hadss/turbo-trans-json';
import { SerializationErrorCodes } from '@hadss/turbo-trans-core';

export default function SendableConversionTest() {
  describe('SendableConversionTest', () => {
    const hmjson = TJSON;

    it('convertNonGenerateSendableSerializableClassObjectToSendable_returnUndefined', 0, () => {
      const origin = new Person(false, 16, 'Hu tao', 5_000_000n);
      try {
        const convertedSendable = (origin as ITSerializable).convertToSendable();
        expect(convertedSendable).assertEqual(undefined);
      } catch (e) {
        expect().assertFail();
      }
    });

    // todo by 叶宁 取消注释该用例, 依赖于@钟宇飞
    // const cannotOptimizeTestCases = [
    //   new CannotOptimize1(),
    //   new CannotOptimize2<SendableModel>(),
    //   new CannotOptimize3('p0 value'),
    //   new CannotOptimize4(),
    //   new CannotOptimize5(new Date()),
    //   new CannotOptimize6(['abc', 'def', 'so cool', 'so happy']),
    //   new CannotOptimize7(new Person(false, 16, 'Hu Tao', 5_000_000n)),
    //   new CannotOptimize8(['very good string', 'very happy string'], 'very wonderful string')
    // ];

    // todo by 叶宁 取消注释该用例, 依赖于@钟宇飞
    // cannotOptimizeTestCases.forEach(testCase => {
    //   const cannotOptimizeInstance = testCase;
    //   const classSimpleName = cannotOptimizeInstance.constructor.name;
    //   it(`convert${classSimpleName}ToAndFromSendable`, 0, () => {
    //     const origin = cannotOptimizeInstance;
    //     const convertedSendable = (origin as IHMSerializable).convertToSendable();
    //     expect(convertedSendable).not().assertEqual(undefined);
    //     expect(convertedSendable).not().assertEqual(origin);
    //
    //     const convertedOrigin: ESObject = hmjson.toOrigin(convertedSendable!);
    //     expect(convertedOrigin).not().assertEqual(convertedSendable);
    //   });
    // });

    // todo by 叶宁 取消注释该用例, 依赖于@钟宇飞
    // it('convertCanOptimizeToAndFromSendable', 0, () => {
    //   const origin = new CanOptimize(undefined, null, true, 666.666, 'good string', 888n,
    //     new SendableModel(undefined, null, false, 123.456, 'bad string', 613n, new collections.Array('abc', 'def')));
    //   const convertedSendable = (origin as IHMSerializable).convertToSendable();
    //   expect(convertedSendable).not().assertEqual(undefined);
    //   expect(convertedSendable).assertEqual(origin);
    //
    //   const convertedOrigin = hmjson.toOrigin<CanOptimize>(convertedSendable!);
    //   expect(convertedOrigin).assertEqual(convertedSendable);
    // });

    // todo by 叶宁 取消注释该用例, 依赖于@钟宇飞
    // it('convertAnotherCanOptimizeToAndFromSendable', 0, () => {
    //   const sendableModel =
    //     new SendableModel(undefined, null, false, 123.456, 'bad string', 613n, new collections.Array('abc', 'def'));
    //   const originCanOptimize = new CanOptimize(undefined, null, true, 666.666, 'good string', 888n, sendableModel);
    //   const originAnotherCanOptimize = new AnotherCanOptimize(undefined, null, false, 888.888,
    //     'happy string', 613n, sendableModel, originCanOptimize);
    //   const convertedSendableAnotherCanOptimize = (originAnotherCanOptimize as IHMSerializable).convertToSendable();
    //   expect(convertedSendableAnotherCanOptimize).not().assertEqual(undefined);
    //   expect(convertedSendableAnotherCanOptimize).assertEqual(originAnotherCanOptimize);
    //   expect((convertedSendableAnotherCanOptimize as object)['p100']).assertEqual(originCanOptimize);
    //
    //   const convertedOriginAnotherCanOptimize =
    //     hmjson.toOrigin<AnotherCanOptimize>(convertedSendableAnotherCanOptimize!);
    //   expect(convertedOriginAnotherCanOptimize).assertEqual(convertedSendableAnotherCanOptimize);
    //   expect(convertedOriginAnotherCanOptimize.p100).assertEqual(originCanOptimize);
    // });

    it('convertNonGeneratedSendableToOrigin_throwError', 0, () => {
      const nonGeneratedSendable = new SendableModel(
        undefined,
        null,
        true,
        666,
        'This is a non-generated sendable object',
        888n,
        new collections.Array<string>('abc', 'def')
      );
      try {
        const origin: ESObject = hmjson.toOrigin(nonGeneratedSendable); // In fact, there is no such an origin class.
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.code)
          .assertEqual(SerializationErrorCodes.CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT);
        expect(e.message).assertContain('SendableModel');
      }
    });

  });
}