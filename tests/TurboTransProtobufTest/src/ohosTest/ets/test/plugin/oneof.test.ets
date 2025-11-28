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
import { defaultPatternAndNoSendable_oneof_test_pb3 } from '@hadss/turbotransprotobufcommon';

const ONEOF_TEST_PB3_ACTIVE = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_enum.ONEOF_TEST_PB3_ACTIVE;

export default function OneOfTest() {
  describe('OneOfTest', () => {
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

    it('ConstructorAndCreateTest', 0, () => {
      let oneofObject: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3 =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3();
      expect(oneofObject.string_int32).assertEqual(undefined);
      expect(oneofObject.string_int32_0).assertEqual(undefined);
      expect(oneofObject.string_int32_1).assertEqual(undefined);
      expect(oneofObject.string_enum).assertEqual(undefined);
      expect(oneofObject.string_enum_0).assertEqual(undefined);
      expect(oneofObject.string_enum_1).assertEqual(undefined);
      expect(oneofObject.string_message).assertEqual(undefined);
      expect(oneofObject.string_message_0).assertEqual(undefined);
      expect(oneofObject.string_message_1).assertEqual(undefined);

      expect(oneofObject.hasStringInt32_0()).assertEqual(false);
      expect(oneofObject.hasStringInt32_1()).assertEqual(false);
      expect(oneofObject.hasStringEnum_0()).assertEqual(false);
      expect(oneofObject.hasStringEnum_1()).assertEqual(false);
      expect(oneofObject.hasStringMessage_0()).assertEqual(false);
      expect(oneofObject.hasStringMessage_1()).assertEqual(false);

      let oneofObject1: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3 =
        defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.create();
      expect(oneofObject1.string_int32).assertEqual(undefined);
      expect(oneofObject1.string_int32_0).assertEqual(undefined);
      expect(oneofObject1.string_int32_1).assertEqual(undefined);
      expect(oneofObject1.string_enum).assertEqual(undefined);
      expect(oneofObject1.string_enum_0).assertEqual(undefined);
      expect(oneofObject1.string_enum_1).assertEqual(undefined);
      expect(oneofObject1.string_message).assertEqual(undefined);
      expect(oneofObject1.string_message_0).assertEqual(undefined);
      expect(oneofObject1.string_message_1).assertEqual(undefined);

      expect(oneofObject.hasStringInt32_0()).assertEqual(false);
      expect(oneofObject.hasStringInt32_1()).assertEqual(false);
      expect(oneofObject.hasStringEnum_0()).assertEqual(false);
      expect(oneofObject.hasStringEnum_1()).assertEqual(false);
      expect(oneofObject.hasStringMessage_0()).assertEqual(false);
      expect(oneofObject.hasStringMessage_1()).assertEqual(false);

      let string_int32_0 = 'abc';
      let string_enum_1 = ONEOF_TEST_PB3_ACTIVE;
      let message = new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_message();
      message.content = 'test';
      let string_message_1 = message;
      let oneofObjectCreateWithValue = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.create({
        string_int32_0: string_int32_0,
        string_enum_1: string_enum_1,
        string_message_1: string_message_1
      });
      expect(oneofObjectCreateWithValue.string_int32).assertEqual(string_int32_0);
      expect(oneofObjectCreateWithValue.string_int32_0).assertEqual(string_int32_0);
      expect(oneofObjectCreateWithValue.string_int32_1).assertEqual(undefined);
      expect(oneofObjectCreateWithValue.string_enum).assertEqual(string_enum_1);
      expect(oneofObjectCreateWithValue.string_enum_0).assertEqual(undefined);
      expect(oneofObjectCreateWithValue.string_enum_1).assertEqual(string_enum_1);
      expect(oneofObjectCreateWithValue.string_message_0).assertEqual(undefined);
      expect(oneofObjectCreateWithValue.string_message_1?.content).assertEqual(string_message_1.content);
    });

    it('EncodeAndDecodeDefaultValueTest', 0, () => {
      let oneofObject: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3 =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3;

      buffer = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.encode(oneofObject)!;
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.decode(buffer)!;

      expect(res.string_int32_0).assertEqual(oneofObject.string_int32_0);
      expect(res.string_int32_1).assertEqual(oneofObject.string_int32_1);
      expect(res.string_enum_0).assertEqual(oneofObject.string_enum_0);
      expect(res.string_enum_1).assertEqual(oneofObject.string_enum_1);
      expect(res.string_message_0).assertEqual(oneofObject.string_message_0);
      expect(res.string_message_1).assertEqual(oneofObject.string_message_1);
      expect(res.onlyone_0).assertEqual(oneofObject.onlyone_0);

      expect(res.hasStringInt32_0()).assertEqual(false);
      expect(res.hasStringInt32_1()).assertEqual(false);
      expect(res.hasStringEnum_0()).assertEqual(false);
      expect(res.hasStringEnum_1()).assertEqual(false);
      expect(res.hasStringMessage_0()).assertEqual(false);
      expect(res.hasStringMessage_1()).assertEqual(false);
      expect(res.hasOnlyone_0()).assertEqual(false);
    });

    it('EncodeAndDecodeChangeValueTest', 0, () => {
      let oneofObject: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3 =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3;

      oneofObject.string_int32_1 = 123;
      oneofObject.string_enum_1 = 2;
      let string_message_1 = new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_message();
      string_message_1.content = 'content';
      oneofObject.string_message_1 = string_message_1;
      oneofObject.onlyone_0 = 'abc';

      buffer = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.encode(oneofObject)!;
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.decode(buffer)!;

      expect(res.string_int32_0).assertEqual(oneofObject.string_int32_0);
      expect(res.string_int32_1).assertEqual(oneofObject.string_int32_1);
      expect(res.string_enum_0).assertEqual(oneofObject.string_enum_0);
      expect(res.string_enum_1).assertEqual(oneofObject.string_enum_1);
      expect(res.string_message_0).assertEqual(oneofObject.string_message_0);
      expect(res.string_message_1?.content).assertEqual(oneofObject.string_message_1.content);
      expect(res.onlyone_0).assertEqual(oneofObject.onlyone_0);
    });

    it('GetterAndSetterTest', 0, () => {
      let oneofObject: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3 =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3();

      let str = 'abc';
      oneofObject.string_int32_0 = str;
      expect(oneofObject.string_int32_0).assertEqual(str);
      expect(oneofObject.string_int32_1).assertEqual(undefined);
      expect(oneofObject.string_int32).assertEqual(str);
      expect(oneofObject.hasStringInt32_0()).assertEqual(true);
      expect(oneofObject.hasStringInt32_1()).assertEqual(false);
      let int32 = 123;
      oneofObject.string_int32_1 = int32;
      expect(oneofObject.string_int32_0).assertEqual(undefined);
      expect(oneofObject.string_int32_1).assertEqual(int32);
      expect(oneofObject.string_int32).assertEqual(int32);
      expect(oneofObject.hasStringInt32_0()).assertEqual(false);
      expect(oneofObject.hasStringInt32_1()).assertEqual(true);

      oneofObject.string_enum_0 = str;
      expect(oneofObject.string_enum_0).assertEqual(str);
      expect(oneofObject.string_enum_1).assertEqual(undefined);
      expect(oneofObject.string_enum).assertEqual(str);
      expect(oneofObject.hasStringEnum_0()).assertEqual(true);
      expect(oneofObject.hasStringEnum_1()).assertEqual(false);
      let enumValue = ONEOF_TEST_PB3_ACTIVE;
      oneofObject.string_enum_1 = enumValue;
      expect(oneofObject.string_enum_0).assertEqual(undefined);
      expect(oneofObject.string_enum_1).assertEqual(enumValue);
      expect(oneofObject.string_enum).assertEqual(enumValue);
      expect(oneofObject.hasStringEnum_0()).assertEqual(false);
      expect(oneofObject.hasStringEnum_1()).assertEqual(true);

      oneofObject.string_message_0 = str;
      expect(oneofObject.string_message_0).assertEqual(str);
      expect(oneofObject.string_message_1).assertEqual(undefined);
      expect(oneofObject.string_message).assertEqual(str);
      expect(oneofObject.hasStringMessage_0()).assertEqual(true);
      expect(oneofObject.hasStringMessage_1()).assertEqual(false);
      let message: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_message =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_message();
      oneofObject.string_message_1 = message;
      expect(oneofObject.string_message_0).assertEqual(undefined);
      expect(oneofObject.string_message_1).assertEqual(message);
      expect(oneofObject.string_message).assertEqual(message);
      expect(oneofObject.hasStringMessage_0()).assertEqual(false);
      expect(oneofObject.hasStringMessage_1()).assertEqual(true);
    });

    it('toObjectTest', 0, () => {
      let oneofObject: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3 =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.toObject(oneofObject);
      expect(object['string_int32']).assertEqual(undefined);
      expect(object['string_int32_0']).assertEqual(undefined);
      expect(object['string_int32_1']).assertEqual(undefined);
      expect(object['string_enum']).assertEqual(undefined);
      expect(object['string_enum_0']).assertEqual(undefined);
      expect(object['string_enum_1']).assertEqual(undefined);
      expect(object['string_message']).assertEqual(undefined);
      expect(object['string_message_0']).assertEqual(undefined);
      expect(object['string_message_1']).assertEqual(undefined);

      let str = 'abc';
      oneofObject.string_int32_0 = str;
      let enumValue = ONEOF_TEST_PB3_ACTIVE;
      oneofObject.string_enum_1 = enumValue;
      let message: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_message =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_message();
      let messageContent = 'key';
      message.content = messageContent;
      oneofObject.string_message_1 = message;

      object = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.toObject(oneofObject);
      expect(object['string_int32_0']).assertEqual(str);
      expect(object['string_int32_1']).assertEqual(undefined);
      expect(object['string_int32']).assertEqual(undefined);
      expect(object['string_enum_0']).assertEqual(undefined);
      expect(object['string_enum_1']).assertEqual(enumValue);
      expect(object['string_enum']).assertEqual(undefined);
      expect(object['string_message_0']).assertEqual(undefined);
      expect(object['string_message_1']['content']).assertEqual(messageContent);
      expect(object['string_message']).assertEqual(undefined);
    });

    it('fromObjectTest', 0, () => {
      let oneofObject: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3 =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.toObject(oneofObject);

      let oneofObject1: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3 =
        defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.fromObject(object);
      expect(oneofObject1.string_int32).assertEqual(undefined);
      expect(oneofObject1.string_int32_0).assertEqual(undefined);
      expect(oneofObject1.string_int32_1).assertEqual(undefined);
      expect(oneofObject1.string_enum).assertEqual(undefined);
      expect(oneofObject1.string_enum_0).assertEqual(undefined);
      expect(oneofObject1.string_enum_1).assertEqual(undefined);
      expect(oneofObject1.string_message).assertEqual(undefined);
      expect(oneofObject1.string_message_0).assertEqual(undefined);
      expect(oneofObject1.string_message_1).assertEqual(undefined);

      expect(oneofObject1.hasStringInt32_0()).assertEqual(false);
      expect(oneofObject1.hasStringInt32_1()).assertEqual(false);
      expect(oneofObject1.hasStringEnum_0()).assertEqual(false);
      expect(oneofObject1.hasStringEnum_1()).assertEqual(false);
      expect(oneofObject1.hasStringMessage_0()).assertEqual(false);
      expect(oneofObject1.hasStringMessage_1()).assertEqual(false);

      let str = 'abc';
      object['string_int32_0'] = str;
      let enumValue = ONEOF_TEST_PB3_ACTIVE;
      object['string_enum_1'] = enumValue;
      let message: defaultPatternAndNoSendable_oneof_test_pb3.Ioneof_test_pb3_message =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_message();
      let messageContent = 'key';
      message.content = messageContent;
      object['string_message_1'] = message;

      oneofObject1 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.fromObject(object);
      expect(oneofObject1.string_int32).assertEqual(str);
      expect(oneofObject1.string_int32_0).assertEqual(str);
      expect(oneofObject1.string_int32_1).assertEqual(undefined);
      expect(oneofObject1.string_enum).assertEqual(enumValue);
      expect(oneofObject1.string_enum_0).assertEqual(undefined);
      expect(oneofObject1.string_enum_1).assertEqual(enumValue);
      expect(oneofObject1.string_message !== undefined).assertEqual(true);
      expect(oneofObject1.string_message_0).assertEqual(undefined);
      expect(oneofObject1.string_message_1?.content).assertEqual(messageContent);

      expect(oneofObject1.hasStringInt32_0()).assertEqual(true);
      expect(oneofObject1.hasStringInt32_1()).assertEqual(false);
      expect(oneofObject1.hasStringEnum_0()).assertEqual(false);
      expect(oneofObject1.hasStringEnum_1()).assertEqual(true);
      expect(oneofObject1.hasStringMessage_0()).assertEqual(false);
      expect(oneofObject1.hasStringMessage_1()).assertEqual(true);


      let errObject: Record<string, ESObject>;
      let fieldName: string = '';

      errObject = {};
      fieldName = 'string_int32_0';
      errObject[fieldName] = 123;
      try {
        oneofObject1 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('oneof_test_pb3.' + fieldName + ': string expected');
      }

      errObject = {};
      fieldName = 'string_int32_1';
      errObject[fieldName] = '123';
      try {
        oneofObject1 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('oneof_test_pb3.' + fieldName + ': number expected');
      }

      errObject = {};
      fieldName = 'string_enum_0';
      errObject[fieldName] = 123;
      try {
        oneofObject1 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('oneof_test_pb3.' + fieldName + ': string expected');
      }

      errObject = {};
      fieldName = 'string_enum_1';
      errObject[fieldName] = 3;
      try {
        oneofObject1 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('oneof_test_pb3.' + fieldName + ': valid enum code expected');
      }

      errObject = {};
      fieldName = 'string_message_0';
      errObject[fieldName] = 123;
      try {
        oneofObject1 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('oneof_test_pb3.' + fieldName + ': string expected');
      }

      errObject = {};
      fieldName = 'string_message_1';
      errObject[fieldName] = 123;
      try {
        oneofObject1 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('oneof_test_pb3.' + fieldName + ': object expected');
      }

      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName: string = '';

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = 123;
      errObject = {};
      fieldName = 'string_message_1';
      errObject[fieldName] = nestedObject;
      try {
        oneofObject1 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('oneof_test_pb3_message.' + nestedObjectFieldName + ': string expected');
      }
    });

    it('verifyTest', 0, () => {
      let oneofObject: defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3 =
        new defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3();
      let res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.verify(oneofObject);
      expect(res).assertEqual(null);

      let plainObject = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.toObject(oneofObject);
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.verify(plainObject);
      expect(res).assertEqual(null);

      let fieldName: string = '';
      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName = '';

      plainObject = {};
      fieldName = 'string_int32_0';
      plainObject[fieldName] = 123;
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.verify(plainObject);
      expect(res).assertEqual('oneof_test_pb3.' + fieldName + ': string expected');

      plainObject = {};
      fieldName = 'string_int32_1';
      plainObject[fieldName] = '123';
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.verify(plainObject);
      expect(res).assertEqual('oneof_test_pb3.' + fieldName + ': number expected');

      plainObject = {};
      fieldName = 'string_enum_0';
      plainObject[fieldName] = 123;
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.verify(plainObject);
      expect(res).assertEqual('oneof_test_pb3.' + fieldName + ': string expected');

      plainObject = {};
      fieldName = 'string_enum_1';
      plainObject[fieldName] = 3;
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.verify(plainObject);
      expect(res).assertEqual('oneof_test_pb3.' + fieldName + ': valid enum code expected');

      plainObject = {};
      fieldName = 'string_message_0';
      plainObject[fieldName] = 123;
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.verify(plainObject);
      expect(res).assertEqual('oneof_test_pb3.' + fieldName + ': string expected');

      plainObject = {};
      fieldName = 'string_message_1';
      plainObject[fieldName] = 123;
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.verify(plainObject);
      expect(res).assertEqual('oneof_test_pb3.' + fieldName + ': object expected');

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = 111;
      plainObject = {};
      fieldName = 'string_message_1';
      plainObject[fieldName] = nestedObject;
      res = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3.verify(plainObject);
      expect(res).assertEqual('oneof_test_pb3.oneof_test_pb3_message.' + nestedObjectFieldName + ': string expected');
    });
  });
}