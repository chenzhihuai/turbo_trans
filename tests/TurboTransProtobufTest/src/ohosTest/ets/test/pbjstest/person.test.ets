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

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium';
import {
  defaultPatternAndSendable_person,
  defaultPatternAndSendable_person2,
  defaultPatternAndSendable_user,
  pbjs
} from '@hadss/turbotransprotobufcommon';
import { SendableAny } from '@hadss/turbo-trans-protobuf';
import { collections } from '@kit.ArkTS';
import { getCollectionsArraybuffer } from 'libturbotransprotobuftest.so';

const TurboTransPerson = defaultPatternAndSendable_person.hmprotobuf.person;
const TurboTransPerson2 = defaultPatternAndSendable_person2.person2;


export default function PersonTestProtobufTest() {
  describe('PersonTestProtobufTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    });
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by it.
      // This API supports only one parameter: preset action function.
    });
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by it.
      // This API supports only one parameter: clear action function.
    });
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    });

    // 功能1：读取二进制文件并反序列化，然后比较是否正确
    it('AnyReadBinaryAndDeserializeTest', 0, () => {

      const person2 = new pbjs.person2();
      person2.user_ = { optionalStringNoDefault: 'abc', requiredStringNoDefault: '123', requiredStringDefault: '456' };
      const person2EncodeRes = pbjs.person2.encode(person2).finish();
      let person = new pbjs.hmprotobuf.person();
      person.singularInt32NoDefault = 12;
      person.singularUint32NoDefault = 34;
      person.singularUint64NoDefault = 56;
      person.singularAny = { type_url: pbjs.person2.getTypeUrl(), value: person2EncodeRes };


      let fileData: Uint8Array = pbjs.hmprotobuf.person.encode(person).finish();

      let turboTransPerson = new TurboTransPerson();

      try {
        const object = TurboTransPerson.decode(fileData.buffer as ArrayBuffer);
        if (object !== undefined) {
          turboTransPerson = object;
        } else {
          throw Error("Error: any decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // 步骤4：比较反序列化结果与预期值
      console.log('=== 开始数据比较 ===');

      expect(turboTransPerson.singular_int32_no_default).assertEqual(person.singularInt32NoDefault);
      expect(turboTransPerson.singular_uint32_no_default).assertEqual(person.singularUint32NoDefault);
      expect(turboTransPerson.singular_uint64_no_default).assertEqual(person.singularUint64NoDefault);

      console.log('开始比较 any 类型字段...');
      let turboTransPerson2: defaultPatternAndSendable_person2.person2 | undefined;
      if (!turboTransPerson.singular_any || !turboTransPerson.singular_any.value) {
        console.log("decode any error");
        expect(true).assertEqual(false);
        return;
      }
      try {
        const arrayBuffer = turboTransPerson.singular_any.value;
        const uint8Array: Uint8Array = new Uint8Array(arrayBuffer);
        turboTransPerson2 = defaultPatternAndSendable_person2.person2.decode(uint8Array.buffer as ArrayBuffer);
      } catch (error) {
        console.log("decode any error", error);
        expect(true).assertEqual(false);
      }

      if (!turboTransPerson2) {
        console.log("decode any error");
        expect(true).assertEqual(false);
        return;
      }
      expect(turboTransPerson2.user_?.required_string_no_default).assertEqual(person2.user_.requiredStringNoDefault);
      expect(turboTransPerson2.user_?.required_string_default).assertEqual(person2.user_.requiredStringDefault);
      expect(turboTransPerson2.user_?.optional_string_no_default).assertEqual(person2.user_.optionalStringNoDefault);

    });

    // 功能2：根据给定数据进行序列化到二进制文件
    it('AnySerializeToBinaryTest', 0, () => {
      const person2 = new defaultPatternAndSendable_person2.person2();
      person2.user_ = new defaultPatternAndSendable_user.pkg1.pkg2.user();
      person2.user_.required_string_no_default = "123";
      person2.user_.required_string_default = "456";
      person2.user_.optional_string_no_default = "123";

      const person2EncodeRes = defaultPatternAndSendable_person2.person2.encode(person2);
      if (!person2EncodeRes) {
        console.error('Protobuf 序列化失败:');
        expect(true).assertEqual(false);
        return;
      }

      let person = new defaultPatternAndSendable_person.hmprotobuf.person();
      person.singular_int32_no_default = 12;
      person.singular_sint64_no_default = 34;
      person.singular_any = new SendableAny();
      person.singular_any.type_url = defaultPatternAndSendable_person2.person2.getTypeUrl();

      person.singular_any.value = new collections.Uint8Array(person2EncodeRes.byteLength);
      const uint8Array = new Uint8Array(person2EncodeRes);
      for (let i = 0; i < person2EncodeRes.byteLength; i++) {
        person.singular_any.value[i] = uint8Array[i];
      }
      let res = getCollectionsArraybuffer(person2EncodeRes);
      let test = new collections.Uint8Array(getCollectionsArraybuffer(person2EncodeRes));
      // person.singular_any.value = new collections.Uint8Array(getCollectionsArraybuffer(person2EncodeRes));
      for(let i = 0 ; i <test.length;i++ ){
        expect(test[i]).assertEqual(person.singular_any.value[i]);
      }

      let fileData = defaultPatternAndSendable_person.hmprotobuf.person.encode(person);
      if (!fileData) {
        console.error('Protobuf 序列化失败:');
        expect(true).assertEqual(false);
        return;
      }

      let pbjsPerson = new pbjs.hmprotobuf.person();
      try {
        const object = pbjs.hmprotobuf.person.decode(new Uint8Array(fileData));
        if (object !== undefined) {
          pbjsPerson = object;
        } else {
          throw Error("Error: any decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // 步骤4：比较反序列化结果与预期值
      console.log('=== 开始数据比较 ===');

      expect(person.singular_int32_no_default).assertEqual(pbjsPerson.singularInt32NoDefault);
      expect(person.singular_sint64_no_default.toString()).assertEqual(pbjsPerson.singularSint64NoDefault.toString());

      console.log('开始比较 any 类型字段...');
      let pbjsPerson2: pbjs.person2 | undefined;
      if (!pbjsPerson.singularAny) {
        console.log("decode any error");
        expect(true).assertEqual(false);
        return;
      }
      try {
        pbjsPerson2 = pbjs.person2.decode(pbjsPerson.singularAny.value);
      } catch (error) {
        console.log("decode any error", error);
        expect(true).assertEqual(false);
      }

      if (!pbjsPerson2 || !pbjsPerson2.user_) {
        console.log("decode any error");
        expect(true).assertEqual(false);
        return;
      }
      expect(person2.user_?.required_string_no_default).assertEqual(pbjsPerson2.user_.requiredStringNoDefault);
      expect(person2.user_?.required_string_default).assertEqual(pbjsPerson2.user_.requiredStringDefault);
      expect(person2.user_?.optional_string_no_default).assertEqual(pbjsPerson2.user_.optionalStringNoDefault);

    });
  });
}