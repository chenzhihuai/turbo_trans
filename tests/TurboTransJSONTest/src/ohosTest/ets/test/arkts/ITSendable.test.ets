/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
import { json } from '@hadss/turbo-trans-json';
import { describe, expect, it } from '@ohos/hypium';
import {
  PureSendableClass1,
  PureSendableClass2,
  PureSendableInterface1,
  PureSendableInterface1Impl,
  PureSendableInterface2,
  PureSendableInterface2Impl,
  PureSendableInterface3,
  PureSendableInterface3Impl,
  PureSendableInterface4,
  PureSendableInterface4Impl,
  PureSendableInterface5,
  PureSendableInterface5Impl
} from '../../../../main/ets/model/sendable/enforcement/ExternalSendableModels';
import { collections } from '@kit.ArkTS';
import {
  ValidITSendableModel1,
  ValidITSendableModel2,
  ValidITSendableModel3,
  ValidITSendableModel4,
  ValidITSendableModel5,
  ValidITSendableSubClassModel1,
  ValidITSendableSubClassModel2
} from 'turbotransjsontest/ets/model/sendable/enforcement/ValidITSendableModels';
import { SerializationError, SerializationErrorCodes, TypeKey } from '@hadss/turbo-trans-core';
import { ValidITSendableModel6 } from 'turbotransjsontest/ets/model/sendable/enforcement/ValidITSendableModels';

export default function ITSendableTest() {
  describe('ITSendableTest', () => {
    const tjson = json({
      verifyEncodingType: true,
      verifyDecodingType: true
    });
    const externalPureSendableClass1Model = new PureSendableClass1(
      '柠檬', 1, true, new collections.Array('酸', '甜')
    );
    const externalPureSendableClass2Model_Boolean = new PureSendableClass2<boolean>(
      '骆驼', 3, false, new collections.Array(true, false)
    );
    const externalPureSendableClass2Model_Bigint = new PureSendableClass2<bigint>(
      '骆驼', 3, false, new collections.Array(33n, 34n)
    );
    const externalPureSendableInterface1Model = new PureSendableInterface1Impl(
      '西瓜', 0.8, true, new collections.Array('肥料', '太阳?')
    );
    const externalPureSendableInterface2Model = new PureSendableInterface2Impl(
      '瓜子', 0.5, false, new collections.Array('干燥?'), new collections.Array('灾害')
    );
    const externalPureSendableInterface3Model_Number = new PureSendableInterface3Impl<number>(
      '车厘子', 0.2, true, new collections.Array(666, 888)
    );
    const externalPureSendableInterface3Model_StringOrNumber = new PureSendableInterface3Impl<string | number>(
      '车厘子', 0.2, true, new collections.Array<string | number>(666, 888, '嘤嘤嘤')
    );
    const externalPureSendableInterface4Model_String_Bigint = new PureSendableInterface4Impl<string, bigint>(
      '火龙果', 1, false, new collections.Array('火龙?', '果?'), new collections.Array(10n, 20n)
    );
    const externalPureSendableInterface4Model_Bigint_StringOrNumber =
      new PureSendableInterface4Impl<bigint, string | number>(
        '火龙果', 1, false, new collections.Array(1n, 99n, 100n), new collections.Array<string | number>('火龙?', 666)
      );
    const externalPureSendableInterface5Model_Undefined_Null = new PureSendableInterface5Impl<undefined, null>(
      '榴莲',
      1.2,
      true,
      new collections.Array('硬壳', '香味'),
      new collections.Array(undefined, undefined, undefined),
      new collections.Array(null, null)
    );
    const externalPureSendableInterface5Model_StringOrNumber_Bigint =
      new PureSendableInterface5Impl<string | number, bigint>(
        '榴莲',
        1.2,
        true,
        new collections.Array('硬壳', '香味'),
        new collections.Array<string | number>('什么?', 666),
        new collections.Array(88n, 99n, 111n)
      );

    it('testValidITSendableModel1', 0, () => {
      const toEncode = new ValidITSendableModel1('Hello World', 22, true);
      const encoded = tjson.toString(toEncode);
      expect(encoded).assertContain('"name":"Hello World"');
      expect(encoded).assertContain('"age":22');
      expect(encoded).assertContain('"gender":true');

      const decoded = tjson.fromString<ValidITSendableModel1>(encoded, ValidITSendableModel1);
      expect(decoded.name).assertEqual('Hello World');
      expect(decoded.age).assertEqual(22);
      expect(decoded.gender).assertEqual(true);
    });

    it('testValidITSendableSubClassModel1', 0, () => {
      // 关注点: 因为 `ValidITSendableSubClassModel1` 类未直接实现 `ITSendable` 接口, 所以插件未为其执行代码生成
      try {
        const toEncode = new ValidITSendableSubClassModel1('Hello World', 22, true, 888n);
        const encoded = tjson.toString(toEncode);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.SERIALIZER_ENTRY_NOT_REGISTERED);
      }
    });

    it('testValidITSendableSubClassModel2', 0, () => {
      // 关注点: `ValidITSendableSubClassModel2`类直接实现了 `ITSendable` 接口, 插件会其执行代码生成
      const toEncode = new ValidITSendableSubClassModel2('Hello World', 22, true, 888n);
      const encoded = tjson.toString(toEncode);
      expect(encoded).assertContain('"name":"Hello World"');
      expect(encoded).assertContain('"age":22');
      expect(encoded).assertContain('"gender":true');
      expect(encoded).assertContain('"money":888');

      const decoded = tjson.fromString<ValidITSendableSubClassModel2>(encoded, ValidITSendableSubClassModel2);
      expect(decoded.name).assertEqual('Hello World');
      expect(decoded.age).assertEqual(22);
      expect(decoded.gender).assertEqual(true);
      expect(decoded.money).assertEqual(888n);
    });

    it('testValidITSendableModel2', 0, () => {
      const toEncode = new ValidITSendableModel2('Hello World', true);

      // 验证类的 serial name 生效
      const encodedViaUnionType = tjson.toString(toEncode, [ValidITSendableModel2, 'string']);
      expect(encodedViaUnionType).assertContain('"union_type":"Hello World 2"');

      // 验证类的 deserialization mode 生效 (顺便验证了 age 属性的 @Required 生效)
      const missingAllPropertiesJson = '{}';
      try {
        const decodedMissingAllProperties =
          tjson.fromString<ValidITSendableModel2>(missingAllPropertiesJson, ValidITSendableModel2);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
        expect(e.message).assertContain('[`prop_name`, `prop_age`, `gender`]');
      }

      // 验证属性的 serial name 生效
      const encoded = tjson.toString(toEncode);
      expect(encoded).assertContain('"prop_name":"Hello World"');
      expect(encoded).assertContain('"prop_age":22.5');
      expect(encoded).assertContain('"gender":true');

      // 验证age的 @PlainValue 生效
      try {
        const abnormalAgeJson = '{"prop_name":"xxx","prop_age":"18","gender":true}';
        const decodedAbnormalAgeObj = tjson.fromString<ValidITSendableModel2>(abnormalAgeJson, ValidITSendableModel2);
        expect().assertFail();
      } catch (e) {
        // 该异常从侧面说明了, age 参数为 `"18"` 而不是经过处理的 `18`
        expect(e.message).assertEqual('Cannot set sendable property with mismatched type');
      }

    });

    it('testValidITSendableModel3', 0, () => {
      const toEncode = new ValidITSendableModel3('Hello World', true);

      // 验证类的 serial name 生效
      const encodedViaUnionType = tjson.toString(toEncode, [ValidITSendableModel3, 'string']);
      expect(encodedViaUnionType).assertContain('"union_type":"Hello World 3"');

      // 验证类的 deserialization mode 生效 (顺便验证了 age 属性的 @Required 生效)
      const missingAllPropertiesJson = '{}';
      try {
        const decodedMissingAllProperties =
          tjson.fromString<ValidITSendableModel3>(missingAllPropertiesJson, ValidITSendableModel3);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
        expect(e.message).assertContain('[`prop_name`, `prop_age`, `gender`]');
      }

      // 验证属性的 serial name 生效
      const encoded = tjson.toString(toEncode);
      expect(encoded).assertContain('"prop_name":"Hello World"');
      expect(encoded).assertContain('"prop_age":22.5');
      expect(encoded).assertContain('"gender":true');

      // 验证 age 的 @PlainValue 生效
      try {
        const abnormalAgeJson = '{"prop_name":"xxx","prop_age":"18","gender":true}';
        const decodedAbnormalAgeObj = tjson.fromString<ValidITSendableModel3>(abnormalAgeJson, ValidITSendableModel3);
        expect().assertFail();
      } catch (e) {
        // 该异常从侧面说明了, age 参数为 `"18"` 而不是经过处理的 `18`
        expect(e.message).assertEqual('Cannot set sendable property with mismatched type');
      }

    });

    it('testValidITSendableModel4', 0, () => {
      const toEncode = new ValidITSendableModel4('Hello World', 22, true);

      // 验证类的 serial name 未生效
      const encodedViaUnionType = tjson.toString(toEncode, [ValidITSendableModel4, 'string']);
      expect(encodedViaUnionType).assertContain('"union_type":');
      expect(encodedViaUnionType).not().assertContain('"union_type":"Good"');
    });

    it('testValidITSendableModel5', 0, async () => {
      const innerModel = new ValidITSendableModel5(
        'inner',
        20,
        false,
        undefined,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Boolean,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_Number,
        externalPureSendableInterface4Model_String_Bigint,
        externalPureSendableInterface5Model_Undefined_Null,
      );

      const toEncode = new ValidITSendableModel5(
        'Hello World',
        22,
        true,
        innerModel,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Boolean,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_Number,
        externalPureSendableInterface4Model_String_Bigint,
        externalPureSendableInterface5Model_Undefined_Null,
      );

      const encoded = tjson.toString(toEncode);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为配置中 isTransient: true

      const decoded = tjson.fromString<ValidITSendableModel5>(encoded, ValidITSendableModel5);
      expect(decoded.name).assertEqual('Hello World');
      expect(await decoded.getAge()).assertEqual(22);
      expect(decoded.gender).assertEqual(true);
      expect(decoded.ofSelfClass).not().assertUndefined();
      expect(decoded.ofSelfClass!.name).assertEqual('inner');
      expect(await decoded.ofSelfClass!.getAge()).assertEqual(20);
      expect(decoded.ofSelfClass!.gender).assertEqual(false);
      expect(decoded.ofSelfClass!.ofSelfClass).assertUndefined();
      checkExternalPureSendableClass1(decoded.ofSelfClass!.ofExternalPureSendableClass1);
      checkExternalPureSendableClass2_Boolean(decoded.ofSelfClass!.ofExternalPureSendableClass2);
      checkExternalPureSendableInterface1(decoded.ofSelfClass!.ofExternalPureSendableInterface1);
      checkExternalPureSendableInterface2(decoded.ofSelfClass!.ofExternalPureSendableInterface2);
      checkExternalPureSendableInterface3_Number(decoded.ofSelfClass!.ofExternalPureSendableInterface3);
      checkExternalPureSendableInterface4_String_Bigint(decoded.ofSelfClass!.ofExternalPureSendableInterface4);
      checkExternalPureSendableInterface5_Undefined_Null(decoded.ofSelfClass!.ofExternalPureSendableInterface5);
      checkExternalPureSendableClass1(decoded.ofExternalPureSendableClass1);
      checkExternalPureSendableClass2_Boolean(decoded.ofExternalPureSendableClass2);
      checkExternalPureSendableInterface1(decoded.ofExternalPureSendableInterface1);
      checkExternalPureSendableInterface2(decoded.ofExternalPureSendableInterface2);
      checkExternalPureSendableInterface3_Number(decoded.ofExternalPureSendableInterface3);
      checkExternalPureSendableInterface4_String_Bigint(decoded.ofExternalPureSendableInterface4);
      checkExternalPureSendableInterface5_Undefined_Null(decoded.ofExternalPureSendableInterface5);
    });

    it('testValidITSendableModel6', 0, async () => {
      const innerModel6 = new ValidITSendableModel6<bigint, string | number>(
        'inner',
        20,
        false,
        undefined,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Bigint,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_StringOrNumber,
        externalPureSendableInterface4Model_Bigint_StringOrNumber,
        externalPureSendableInterface5Model_StringOrNumber_Bigint,
      );

      const toEncode = new ValidITSendableModel6<bigint, string | number>(
        'Hello World',
        22,
        true,
        innerModel6,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Bigint,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_StringOrNumber,
        externalPureSendableInterface4Model_Bigint_StringOrNumber,
        externalPureSendableInterface5Model_StringOrNumber_Bigint,
      );

      const typeKey: TypeKey = { classKey: ValidITSendableModel6, genericTypes: ['bigint', ['string', 'number']] };

      const encoded = tjson.toString(toEncode, typeKey);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为被@Transient装饰了

      const decoded = tjson.fromString<ValidITSendableModel6<bigint, string | number>>(encoded, typeKey);
      expect(decoded.name).assertEqual('Hello World');
      expect(await decoded.getAge()).assertEqual(22);
      expect(decoded.gender).assertEqual(true);
      expect(decoded.ofSelfClass).not().assertUndefined();
      expect(decoded.ofSelfClass!.name).assertEqual('inner');
      expect(await decoded.ofSelfClass!.getAge()).assertEqual(20);
      expect(decoded.ofSelfClass!.gender).assertEqual(false);
      expect(decoded.ofSelfClass!.ofSelfClass).assertUndefined();
      checkExternalPureSendableClass1(decoded.ofSelfClass!.ofExternalPureSendableClass1);
      checkExternalPureSendableClass2_Bigint(decoded.ofSelfClass!.ofExternalPureSendableClass2);
      checkExternalPureSendableInterface1(decoded.ofSelfClass!.ofExternalPureSendableInterface1);
      checkExternalPureSendableInterface2(decoded.ofSelfClass!.ofExternalPureSendableInterface2);
      checkExternalPureSendableInterface3_StringOrNumber(decoded.ofSelfClass!.ofExternalPureSendableInterface3);
      checkExternalPureSendableInterface4_Bigint_StringOrNumber(decoded.ofSelfClass!.ofExternalPureSendableInterface4);
      checkExternalPureSendableInterface5_StringOrNumber_Bigint(decoded.ofSelfClass!.ofExternalPureSendableInterface5);
      checkExternalPureSendableClass1(decoded.ofExternalPureSendableClass1);
      checkExternalPureSendableClass2_Bigint(decoded.ofExternalPureSendableClass2);
      checkExternalPureSendableInterface1(decoded.ofExternalPureSendableInterface1);
      checkExternalPureSendableInterface2(decoded.ofExternalPureSendableInterface2);
      checkExternalPureSendableInterface3_StringOrNumber(decoded.ofExternalPureSendableInterface3);
      checkExternalPureSendableInterface4_Bigint_StringOrNumber(decoded.ofExternalPureSendableInterface4);
      checkExternalPureSendableInterface5_StringOrNumber_Bigint(decoded.ofExternalPureSendableInterface5);
    });

  });
}

function checkExternalPureSendableClass1(underCheck: PureSendableClass1): void {
  expect(underCheck.name).assertEqual('柠檬');
  expect(underCheck.age).assertEqual(1);
  expect(underCheck.gender).assertEqual(true);
  expect(underCheck.likes.length).assertEqual(2);
  expect(underCheck.likes[0]).assertEqual('酸');
  expect(underCheck.likes[1]).assertEqual('甜');
}

function checkExternalPureSendableClass2_Boolean(underCheck: PureSendableClass2<boolean>): void {
  expect(underCheck.name).assertEqual('骆驼');
  expect(underCheck.age).assertEqual(3);
  expect(underCheck.gender).assertEqual(false);
  expect(underCheck.likes.length).assertEqual(2);
  expect(underCheck.likes[0]).assertEqual(true);
  expect(underCheck.likes[1]).assertEqual(false);
}

function checkExternalPureSendableClass2_Bigint(underCheck: PureSendableClass2<bigint>): void {
  expect(underCheck.name).assertEqual('骆驼');
  expect(underCheck.age).assertEqual(3);
  expect(underCheck.gender).assertEqual(false);
  expect(underCheck.likes.length).assertEqual(2);
  expect(underCheck.likes[0]).assertEqual(33n);
  expect(underCheck.likes[1]).assertEqual(34n);
}

function checkExternalPureSendableInterface1(underCheck: PureSendableInterface1): void {
  expect(underCheck.name).assertEqual('西瓜');
  expect(underCheck.age).assertEqual(0.8);
  expect(underCheck.gender).assertEqual(true);
  expect(underCheck.likes.length).assertEqual(2);
  expect(underCheck.likes[0]).assertEqual('肥料');
  expect(underCheck.likes[1]).assertEqual('太阳?');
}

function checkExternalPureSendableInterface2(underCheck: PureSendableInterface2): void {
  expect(underCheck.name).assertEqual('瓜子');
  expect(underCheck.age).assertEqual(0.5);
  expect(underCheck.gender).assertEqual(false);
  expect(underCheck.likes.length).assertEqual(1);
  expect(underCheck.likes[0]).assertEqual('干燥?');
  expect(underCheck.dislikes.length).assertEqual(1);
  expect(underCheck.dislikes[0]).assertEqual('灾害');
}

function checkExternalPureSendableInterface3_Number(underCheck: PureSendableInterface3<number>): void {
  expect(underCheck.name).assertEqual('车厘子');
  expect(underCheck.age).assertEqual(0.2);
  expect(underCheck.gender).assertEqual(true);
  expect(underCheck.likes.length).assertEqual(2);
  expect(underCheck.likes[0]).assertEqual(666);
  expect(underCheck.likes[1]).assertEqual(888);
}

function checkExternalPureSendableInterface3_StringOrNumber(underCheck: PureSendableInterface3<string | number>): void {
  expect(underCheck.name).assertEqual('车厘子');
  expect(underCheck.age).assertEqual(0.2);
  expect(underCheck.gender).assertEqual(true);
  expect(underCheck.likes.length).assertEqual(3);
  expect(underCheck.likes[0]).assertEqual(666);
  expect(underCheck.likes[1]).assertEqual(888);
  expect(underCheck.likes[2]).assertEqual('嘤嘤嘤');
}

function checkExternalPureSendableInterface4_String_Bigint(underCheck: PureSendableInterface4<string, bigint>): void {
  expect(underCheck.name).assertEqual('火龙果');
  expect(underCheck.age).assertEqual(1);
  expect(underCheck.gender).assertEqual(false);
  expect(underCheck.likes.length).assertEqual(2);
  expect(underCheck.likes[0]).assertEqual('火龙?');
  expect(underCheck.likes[1]).assertEqual('果?');
  expect(underCheck.dislikes.length).assertEqual(2);
  expect(underCheck.dislikes[0]).assertEqual(10n);
  expect(underCheck.dislikes[1]).assertEqual(20n);
}

function checkExternalPureSendableInterface4_Bigint_StringOrNumber(
  underCheck: PureSendableInterface4<bigint, string | number>
): void {
  expect(underCheck.name).assertEqual('火龙果');
  expect(underCheck.age).assertEqual(1);
  expect(underCheck.gender).assertEqual(false);
  expect(underCheck.likes.length).assertEqual(3);
  expect(underCheck.likes[0]).assertEqual(1n);
  expect(underCheck.likes[1]).assertEqual(99n);
  expect(underCheck.likes[2]).assertEqual(100n);
  expect(underCheck.dislikes.length).assertEqual(2);
  expect(underCheck.dislikes[0]).assertEqual('火龙?');
  expect(underCheck.dislikes[1]).assertEqual(666);
}

function checkExternalPureSendableInterface5_Undefined_Null(
  underCheck: PureSendableInterface5<undefined, null>
): void {
  expect(underCheck.name).assertEqual('榴莲');
  expect(underCheck.age).assertEqual(1.2);
  expect(underCheck.gender).assertEqual(true);
  expect(underCheck.likes.length).assertEqual(2);
  expect(underCheck.likes[0]).assertEqual('硬壳');
  expect(underCheck.likes[1]).assertEqual('香味');
  expect(underCheck.love.length).assertEqual(3);
  expect(underCheck.love[0]).assertEqual(undefined);
  expect(underCheck.love[1]).assertEqual(undefined);
  expect(underCheck.love[2]).assertEqual(undefined);
  expect(underCheck.hate.length).assertEqual(2);
  expect(underCheck.hate[0]).assertEqual(null);
  expect(underCheck.hate[1]).assertEqual(null);
}

function checkExternalPureSendableInterface5_StringOrNumber_Bigint(
  underCheck: PureSendableInterface5<string | number, bigint>
): void {
  expect(underCheck.name).assertEqual('榴莲');
  expect(underCheck.age).assertEqual(1.2);
  expect(underCheck.gender).assertEqual(true);
  expect(underCheck.likes.length).assertEqual(2);
  expect(underCheck.likes[0]).assertEqual('硬壳');
  expect(underCheck.likes[1]).assertEqual('香味');
  expect(underCheck.love.length).assertEqual(2);
  expect(underCheck.love[0]).assertEqual('什么?');
  expect(underCheck.love[1]).assertEqual(666);
  expect(underCheck.hate.length).assertEqual(3);
  expect(underCheck.hate[0]).assertEqual(88n);
  expect(underCheck.hate[1]).assertEqual(99n);
  expect(underCheck.hate[2]).assertEqual(111n);
}