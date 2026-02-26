import { json } from '@hadss/turbo-trans-json';
import { describe, expect, it, TestType } from '@ohos/hypium';
import {
  ExtensionITSendableModel
} from 'turbotransjsonsendabletest/ets/model/sendable/enforcement/api22/ITSendableExtensionModels';

export default function ExtensionITSendableTest() {
  describe('ExtensionITSendableTest', () => {
    const tjson = json({ verifyEncodingType: true, verifyDecodingType: true });

    it('testExtensionITSendableModel', TestType.STANDARD, () => {
      const toEncode = new ExtensionITSendableModel('Hello World', 22, true, 'Not in custom enum serializer');

      // 验证类的serial name未生效
      const encodedViaUnionType = tjson.toString(toEncode, [ExtensionITSendableModel, 'string']);
      expect(encodedViaUnionType).assertContain('"union_type":');
      expect(encodedViaUnionType).not().assertContain('"union_type":"Hello World7"');

      // 验证 name、age、gender 属性的serial name未生效
      expect(encodedViaUnionType).not().assertContain('"prop_name":"Hello World"');
      expect(encodedViaUnionType).assertContain('"name":"Hello World"');
      expect(encodedViaUnionType).not().assertContain('"prop_age":22');
      expect(encodedViaUnionType).assertContain('"age":22');
      expect(encodedViaUnionType).not().assertContain('"prop_gender":true');
      expect(encodedViaUnionType).assertContain('"gender":true');

      // 验证 prop2 的 transient 未生效
      expect(encodedViaUnionType).assertContain('"prop2":66.6');

      // 验证 prop3 的 自定义序列化器未生效(如果生效, 序列化时, 应该会抛出异常)
      expect(encodedViaUnionType).assertContain('"prop3":"Not in custom enum serializer"');

      // 验证 prop1 的 plain value 未生效
      const abnormalProp1Json = '{"name":"xxx","age":18,"gender":true,"prop1":"22","prop2":123.456,"prop3":"prop"}';
      const decodedAbnormalProp1Obj =
        tjson.fromString<ExtensionITSendableModel>(abnormalProp1Json, ExtensionITSendableModel);
      // 说明 prop1 的值 `"22"`, 经过了 `decodeBigint` 方法处理转换成了 `22n`, 所以 `@PlainValue` 装饰器未生效
      expect(decodedAbnormalProp1Obj.prop1).assertEqual(22n);
    });

  });
}