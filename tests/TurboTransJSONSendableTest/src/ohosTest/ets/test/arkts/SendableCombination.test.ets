import { json } from '@hadss/turbo-trans-json';
import { describe, expect, it, TestType } from '@ohos/hypium';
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
} from '../../../../main/ets/model/sendable/enforcement/api22/ExternalSendableModels';
import { collections } from '@kit.ArkTS';
import { SerializationError, SerializationErrorCodes, TypeKey } from '@hadss/turbo-trans-core';
import {
  ComboModel1,
  ComboModel10,
  ComboModel11,
  ComboModel12,
  ComboModel2,
  ComboModel3,
  ComboModel4,
  ComboModel5,
  ComboModel6,
  ComboModel7,
  ComboModel8,
  ComboModel9,
  ImproperComboModel4
} from 'turbotransjsonsendabletest/ets/model/sendable/enforcement/api22/SendableCombinationModels';

export default function SendableCombinationTest() {
  describe('SendableCombinationTest', () => {
    const tjson = json({ verifyEncodingType: true, verifyDecodingType: true });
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

    it('testComboModel1', TestType.STANDARD, () => {
      const toEncode = new ComboModel1('Hello World', 22, true);
      const encoded = tjson.toString(toEncode);
      expect(encoded).assertContain('"name":"Hello World"');
      expect(encoded).assertContain('"age":22');
      expect(encoded).assertContain('"gender":true');

      const decoded = tjson.fromString<ComboModel1>(encoded, ComboModel1);
      expect(decoded.name).assertEqual('Hello World');
      expect(decoded.age).assertEqual(22);
      expect(decoded.gender).assertEqual(true);
    });

    it('testComboModel2', TestType.STANDARD, () => {
      const toEncode = new ComboModel2('Hello World', 22, true);

      // 验证类的serial name
      const encodedViaUnionType = tjson.toString(toEncode, [ComboModel2, 'string']);
      expect(encodedViaUnionType).assertContain('"union_type":"Hello World2"');

      // 验证类的deserialization mode (顺便验证了 age 属性的 @Required)
      const missingAllPropertiesJson = '{}';
      try {
        const decodedMissingAllProperties = tjson.fromString<ComboModel2>(missingAllPropertiesJson, ComboModel2);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
        expect(e.message).assertContain('[`prop_name`, `prop_age`, `gender`]');
      }

      // 验证属性的serial name
      const encoded = tjson.toString(toEncode);
      expect(encoded).assertContain('"prop_name":"Hello World"');
      expect(encoded).assertContain('"prop_age":22');
      expect(encoded).assertContain('"gender":true');

      // 验证age的 @PlainValue
      try {
        const abnormalAgeJson = '{"prop_name":"xxx","prop_age":"18","gender":true}';
        const decodedAbnormalAge = tjson.fromString<ComboModel2>(abnormalAgeJson, ComboModel2);
        expect().assertFail();
      } catch (e) {
        // 该异常从侧面说明了, age参数为`"18"`而不是经过处理的`18`
        expect(e.message).assertEqual('Cannot set sendable property with mismatched type');
      }
    });

    it('testComboModel11', TestType.STANDARD, () => {
      const toEncode = new ComboModel11('Hello World', 22, true);

      // 关注点: 验证类的自定义序列化器参数生效了
      try {
        const encodedViaUnionType = tjson.toString(toEncode);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertContain('Expect `number`, but got `object`');
      }
    });

    it('testComboModel12', TestType.STANDARD, () => {
      const toEncode = new ComboModel12('Hello World', 22, true);

      // 验证类的serial name
      const encodedViaUnionType = tjson.toString(toEncode, [ComboModel12, 'string']);
      expect(encodedViaUnionType).assertContain('"union_type":"Hello World12"');

      // 验证类的deserialization mode (顺便验证了 age 属性的 @Required)
      const missingAllPropertiesJson = '{}';
      try {
        const decodedMissingAllProperties = tjson.fromString<ComboModel12>(missingAllPropertiesJson, ComboModel12);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
        expect(e.message).assertContain('[`prop_name`, `prop_age`, `gender`]');
      }

      // 验证属性的serial name
      const encoded = tjson.toString(toEncode);
      expect(encoded).assertContain('"prop_name":"Hello World"');
      expect(encoded).assertContain('"prop_age":22');
      expect(encoded).assertContain('"gender":1'); // 关注点: gender 属性的自定义序列化器生效了

      // 验证age的 @PlainValue
      try {
        const abnormalAgeJson = '{"prop_name":"xxx","prop_age":"18","gender":1}';
        const decodedAbnormalAge = tjson.fromString<ComboModel12>(abnormalAgeJson, ComboModel12);
        expect().assertFail();
      } catch (e) {
        // 该异常从侧面说明了, age参数为`"18"`而不是经过处理的`18`
        expect(e.message).assertEqual('Cannot set sendable property with mismatched type');
      }

      // 关注点: 验证 gender 属性的自定义序列化器生效了
      const decoded = tjson.fromString<ComboModel12>(encoded, ComboModel12);
      expect(decoded.gender).assertEqual(true);
    });

    it('testComboModel3', TestType.STANDARD, () => {
      const toEncode = new ComboModel3('Hello World', 22, true);

      // 验证类的serial name
      const encodedViaUnionType = tjson.toString(toEncode, [ComboModel3, 'string']);
      expect(encodedViaUnionType).assertContain('"union_type":');
      expect(encodedViaUnionType).not().assertContain('"union_type":"Hello World3"');

      // 验证类的deserialization mode (顺便验证了 age 属性的 @Required)
      try {
        const missingAllPropertiesJson = '{}';
        const decodedMissingAllProperties = tjson.fromString<ComboModel3>(missingAllPropertiesJson, ComboModel3);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.DECODE_TYPE_MISMATCH);
        expect(e.message).assertContain('Expect `string`, but got `undefined`');
      }

      // 验证属性的serial name
      const encoded = tjson.toString(toEncode);
      expect(encoded).assertContain('"name":"Hello World"');
      expect(encoded).assertContain('"age":22');
      expect(encoded).assertContain('"gender":true');

      // 验证age的 @PlainValue
      const abnormalAgeJson = '{"name":"xxx","age":"18","gender":true}';
      const decodedAbnormalAge = tjson.fromString<ComboModel3>(abnormalAgeJson, ComboModel3);
      expect(decodedAbnormalAge.age).assertEqual(18); // verifyDecodingType: true, decodeNumber('18')的输出是18
    });

    it('testImproperComboModel4', TestType.STANDARD, async () => {
      const innerModel4 = new ImproperComboModel4(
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

      const toEncode = new ImproperComboModel4(
        'Hello World',
        22,
        true,
        innerModel4,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Boolean,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_Number,
        externalPureSendableInterface4Model_String_Bigint,
        externalPureSendableInterface5Model_Undefined_Null,
      );

      const encoded = tjson.toString(toEncode);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为被 @Transient 装饰了

      try {
        const decoded = tjson.fromString<ImproperComboModel4>(encoded, ImproperComboModel4);
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertEqual('Cannot set sendable property with mismatched type');
      }
    });

    it('testComboModel4', TestType.STANDARD, async () => {
      const innerModel4 = new ComboModel4(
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

      const toEncode = new ComboModel4(
        'Hello World',
        22,
        true,
        innerModel4,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Boolean,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_Number,
        externalPureSendableInterface4Model_String_Bigint,
        externalPureSendableInterface5Model_Undefined_Null,
      );

      const encoded = tjson.toString(toEncode);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为被@Transient装饰了

      const decoded = tjson.fromString<ComboModel4>(encoded, ComboModel4);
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

    it('testComboModel5', TestType.STANDARD, async () => {
      const innerModel5 = new ComboModel5<bigint, string | number>(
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

      const toEncode = new ComboModel5<bigint, string | number>(
        'Hello World',
        22,
        true,
        innerModel5,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Bigint,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_StringOrNumber,
        externalPureSendableInterface4Model_Bigint_StringOrNumber,
        externalPureSendableInterface5Model_StringOrNumber_Bigint,
      );

      const typeKey: TypeKey = { classKey: ComboModel5, genericTypes: ['bigint', ['string', 'number']] };

      const encoded = tjson.toString(toEncode, typeKey);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为被@Transient装饰了

      const decoded = tjson.fromString<ComboModel5<bigint, string | number>>(encoded, typeKey);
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

    it('testComboModel6', TestType.STANDARD, async () => {
      const innerModel6 = new ComboModel6<bigint, string | number>(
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

      const toEncode = new ComboModel6<bigint, string | number>(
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

      const typeKey: TypeKey = { classKey: ComboModel6, genericTypes: ['bigint', ['string', 'number']] };

      const encoded = tjson.toString(toEncode, typeKey);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为被@Transient装饰了

      const decoded = tjson.fromString<ComboModel6<bigint, string | number>>(encoded, typeKey);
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

      expect(decoded.toSendable()).assertUndefined(); // 关注点: 验证 `generateSendable: true` 参数被忽略了
    });

    it('testComboModel7', TestType.STANDARD, async () => {
      const innerModel7 = new ComboModel7<bigint, string | number>(
        'Good good study!',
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

      const toEncode = new ComboModel7<bigint, string | number>(
        'Day day up!',
        'Hello World',
        22,
        true,
        innerModel7,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Bigint,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_StringOrNumber,
        externalPureSendableInterface4Model_Bigint_StringOrNumber,
        externalPureSendableInterface5Model_StringOrNumber_Bigint,
      );

      const typeKey: TypeKey = { classKey: ComboModel7, genericTypes: ['bigint', ['string', 'number']] };

      const encoded = tjson.toString(toEncode, typeKey);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为被@Transient装饰了

      const decoded = tjson.fromString<ComboModel7<bigint, string | number>>(encoded, typeKey);
      expect(decoded.legacy).assertEqual('Day day up!'); // 关注点: 验证继承的 legacy 属性被正确的处理了
      expect(decoded.name).assertEqual('Hello World');
      expect(await decoded.getAge()).assertEqual(22);
      expect(decoded.gender).assertEqual(true);
      expect(decoded.ofSelfClass).not().assertUndefined();
      expect(decoded.ofSelfClass!.legacy).assertEqual('Good good study!'); // 关注点: 验证继承的 legacy 属性被正确的处理了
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

      expect(decoded.toSendable()).assertUndefined(); // 关注点: 验证 `generateSendable: true` 参数被忽略了
    });

    it('testComboModel8', TestType.STANDARD, async () => {
      const innerModel8 = new ComboModel8<bigint, string | number>(
        'Good good study!',
        666.6,
        'OK!',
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

      const toEncode = new ComboModel8<bigint, string | number>(
        'Day day up!',
        888.8,
        '很好!',
        'Hello World',
        22,
        true,
        innerModel8,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Bigint,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_StringOrNumber,
        externalPureSendableInterface4Model_Bigint_StringOrNumber,
        externalPureSendableInterface5Model_StringOrNumber_Bigint,
      );

      const typeKey: TypeKey = { classKey: ComboModel8, genericTypes: ['bigint', ['string', 'number']] };

      const encoded = tjson.toString(toEncode, typeKey);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为被@Transient装饰了

      const decoded = tjson.fromString<ComboModel8<bigint, string | number>>(encoded, typeKey);
      expect(decoded.legacy).assertEqual('Day day up!'); // 关注点: 验证继承的 legacy 属性被正确的处理了
      expect(decoded.legacyProp1).assertEqual(888.8); // 关注点: 验证继承的 legacyProp1 属性被正确的处理了
      expect(decoded.legacyProp2).assertEqual('很好!'); // 关注点: 验证继承的 legacyProp2 属性被正确的处理了
      expect(decoded.name).assertEqual('Hello World');
      expect(await decoded.getAge()).assertEqual(22);
      expect(decoded.gender).assertEqual(true);
      expect(decoded.ofSelfClass).not().assertUndefined();
      expect(decoded.ofSelfClass!.legacy).assertEqual('Good good study!'); // 关注点: 验证继承的 legacy 属性被正确的处理了
      expect(decoded.ofSelfClass!.legacyProp1).assertEqual(666.6); // 关注点: 验证继承的 legacyProp1 属性被正确的处理了
      expect(decoded.ofSelfClass!.legacyProp2).assertEqual('OK!'); // 关注点: 验证继承的 legacyProp2 属性被正确的处理了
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

      expect(decoded.toSendable()).assertUndefined(); // 关注点: 验证 `generateSendable: true` 参数被忽略了
    });

    it('testComboModel9', TestType.STANDARD, async () => {
      const innerModel9 = new ComboModel9<bigint, string | number>(
        'Good good study!',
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

      const toEncode = new ComboModel9<bigint, string | number>(
        'Day day up!',
        'Hello World',
        22,
        true,
        innerModel9,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Bigint,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_StringOrNumber,
        externalPureSendableInterface4Model_Bigint_StringOrNumber,
        externalPureSendableInterface5Model_StringOrNumber_Bigint,
      );

      const typeKey: TypeKey = { classKey: ComboModel9, genericTypes: ['bigint', ['string', 'number']] };

      const encoded = tjson.toString(toEncode, typeKey);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为被@Transient装饰了

      const decoded = tjson.fromString<ComboModel9<bigint, string | number>>(encoded, typeKey);
      expect(decoded.legacy).assertEqual('Day day up!'); // 关注点: 验证继承的 legacy 属性被正确的处理了
      expect(decoded.name).assertEqual('Hello World');
      expect(await decoded.getAge()).assertEqual(22);
      expect(decoded.gender).assertEqual(true);
      expect(decoded.ofSelfClass).not().assertUndefined();
      expect(decoded.ofSelfClass!.legacy).assertEqual('Good good study!'); // 关注点: 验证继承的 legacy 属性被正确的处理了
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

      expect(decoded.toSendable()).assertUndefined(); // 关注点: 验证 `generateSendable: true` 参数被忽略了
    });

    it('testComboModel10', TestType.STANDARD, async () => {
      const innerModel10 = new ComboModel10<bigint, string | number>(
        'Good good study!',
        666.6,
        'OK!',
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

      const toEncode = new ComboModel10<bigint, string | number>(
        'Day day up!',
        888.8,
        '很好!',
        'Hello World',
        22,
        true,
        innerModel10,
        externalPureSendableClass1Model,
        externalPureSendableClass2Model_Bigint,
        externalPureSendableInterface1Model,
        externalPureSendableInterface2Model,
        externalPureSendableInterface3Model_StringOrNumber,
        externalPureSendableInterface4Model_Bigint_StringOrNumber,
        externalPureSendableInterface5Model_StringOrNumber_Bigint,
      );

      const typeKey: TypeKey = { classKey: ComboModel10, genericTypes: ['bigint', ['string', 'number']] };

      const encoded = tjson.toString(toEncode, typeKey);
      expect(encoded).not().assertContain('"lock":'); // 关注点: 没有lock这个属性, 因为被@Transient装饰了

      const decoded = tjson.fromString<ComboModel10<bigint, string | number>>(encoded, typeKey);
      expect(decoded.legacy).assertEqual('Day day up!'); // 关注点: 验证继承的 legacy 属性被正确的处理了
      expect(decoded.legacyProp1).assertEqual(888.8); // 关注点: 验证继承的 legacyProp1 属性被正确的处理了
      expect(decoded.legacyProp2).assertEqual('很好!'); // 关注点: 验证继承的 legacyProp2 属性被正确的处理了
      expect(decoded.name).assertEqual('Hello World');
      expect(await decoded.getAge()).assertEqual(22);
      expect(decoded.gender).assertEqual(true);
      expect(decoded.ofSelfClass).not().assertUndefined();
      expect(decoded.ofSelfClass!.legacy).assertEqual('Good good study!'); // 关注点: 验证继承的 legacy 属性被正确的处理了
      expect(decoded.ofSelfClass!.legacyProp1).assertEqual(666.6); // 关注点: 验证继承的 legacyProp1 属性被正确的处理了
      expect(decoded.ofSelfClass!.legacyProp2).assertEqual('OK!'); // 关注点: 验证继承的 legacyProp2 属性被正确的处理了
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

      expect(decoded.toSendable()).assertUndefined(); // 关注点: 验证 `generateSendable: true` 参数被忽略了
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