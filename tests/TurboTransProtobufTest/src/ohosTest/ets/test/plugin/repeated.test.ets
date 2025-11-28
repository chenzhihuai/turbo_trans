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
import { defaultPatternAndNoSendable_repeated_test_pb3 } from '@hadss/turbotransprotobufcommon';
import { Uint8ArrayToString } from '../../utils/convert';

const REPEATED_TEST_PB3_UNKNOWN =
  defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_enum.REPEATED_TEST_PB3_UNKNOWN;
const REPEATED_TEST_PB3_ACTIVE =
  defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_enum.REPEATED_TEST_PB3_ACTIVE;

export default function RepeatedTest() {
  describe('RepeatedTest', () => {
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
      let repeatedObject: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3 =
        new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3();
      expect(repeatedObject.repeated_string.length).assertEqual(0);
      expect(repeatedObject.repeated_bytes.length).assertEqual(0);
      expect(repeatedObject.repeated_enum.length).assertEqual(0);
      expect(repeatedObject.repeated_message.length).assertEqual(0);
      expect(repeatedObject.repeated_int64.length).assertEqual(0);

      let repeatedObject1: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3 =
        defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.create();
      expect(repeatedObject1.repeated_string.length).assertEqual(0);
      expect(repeatedObject1.repeated_bytes.length).assertEqual(0);
      expect(repeatedObject1.repeated_enum.length).assertEqual(0);
      expect(repeatedObject1.repeated_message.length).assertEqual(0);
      expect(repeatedObject1.repeated_int64.length).assertEqual(0);

      let repeated_string = ['abc', 'def'];
      let repeated_bytes = [new Uint8Array([123, 201]), new Uint8Array([23, 21])];
      let repeated_enum = [REPEATED_TEST_PB3_ACTIVE, REPEATED_TEST_PB3_ACTIVE];
      let message1 = new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message();
      message1.content = 'text1';
      let message2 = new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message();
      message2.content = 'text2';
      let repeated_message = [message1, message2];
      let repeated_int64 = [444, 1];
      let repeatedObjectCreateWithValue = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.create({
        repeated_string: repeated_string,
        repeated_bytes: repeated_bytes,
        repeated_enum: repeated_enum,
        repeated_message: repeated_message,
        repeated_int64: repeated_int64
      });
      let len: number = 0;
      len = repeatedObjectCreateWithValue.repeated_string.length;
      expect(len).assertEqual(repeated_string.length);
      for (let i = 0; i < len; i++) {
        expect(repeatedObjectCreateWithValue.repeated_string[i]).assertEqual(repeated_string[i]);
      }
      len = repeatedObjectCreateWithValue.repeated_bytes.length;
      expect(len).assertEqual(repeated_bytes.length);
      for (let i = 0; i < len; i++) {
        expect(Uint8ArrayToString(repeatedObjectCreateWithValue.repeated_bytes[i]))
          .assertEqual(Uint8ArrayToString(repeated_bytes[i]));
      }
      len = repeatedObjectCreateWithValue.repeated_enum.length;
      expect(len).assertEqual(repeated_enum.length);
      for (let i = 0; i < len; i++) {
        expect(repeatedObjectCreateWithValue.repeated_enum[i]).assertEqual(repeated_enum[i]);
      }
      len = repeatedObjectCreateWithValue.repeated_message.length;
      expect(len).assertEqual(repeated_message.length);
      for (let i = 0; i < len; i++) {
        expect(repeatedObjectCreateWithValue.repeated_message[i].content).assertEqual(repeated_message[i].content);
      }
      len = repeatedObjectCreateWithValue.repeated_int64.length;
      expect(len).assertEqual(repeated_int64.length);
      for (let i = 0; i < len; i++) {
        expect(repeatedObjectCreateWithValue.repeated_int64[i]).assertEqual(repeated_int64[i]);
      }
    });

    it('EncodeAndDecodeDefaultValueTest', 0, () => {
      let repeatedObject: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3 =
        new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3;

      buffer = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.encode(repeatedObject)!;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.decode(buffer)!;

      expect(res.repeated_string.length).assertEqual(0);
      expect(res.repeated_bytes.length).assertEqual(0);
      expect(res.repeated_enum.length).assertEqual(0);
      expect(res.repeated_message.length).assertEqual(0);
      expect(res.repeated_int64.length).assertEqual(0);
    });

    it('EncodeAndDecodeChangeValueTest', 0, () => {
      let repeatedObject: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3 =
        new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3;

      let stringArray = ['a', 'b', 'c'];
      let uint8Array1 = new Uint8Array([123, 201]);
      let uint8Array2 = new Uint8Array([124, 202]);
      let bytesArray = new Array(uint8Array1, uint8Array2);
      let enumArray = [
        REPEATED_TEST_PB3_ACTIVE,
        REPEATED_TEST_PB3_UNKNOWN,
        REPEATED_TEST_PB3_ACTIVE
      ];
      let message1 = new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message();
      message1.content = 'str1';
      let message2 = new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message();
      message2.content = 'str2';
      let messageArray = new Array(message1, message2);
      let int64Array = [123, 456];

      repeatedObject.repeated_string = stringArray;
      repeatedObject.repeated_bytes = bytesArray;
      repeatedObject.repeated_enum = enumArray;
      repeatedObject.repeated_message = messageArray;
      repeatedObject.repeated_int64 = int64Array;

      buffer = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.encode(repeatedObject)!;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.decode(buffer)!;

      let len: number = 0;
      len = res.repeated_string.length;
      expect(len).assertEqual(repeatedObject.repeated_string.length);
      for (let i = 0; i < len; i++) {
        expect(res.repeated_string[i]).assertEqual(repeatedObject.repeated_string[i]);
      }
      len = res.repeated_bytes.length;
      expect(len).assertEqual(repeatedObject.repeated_bytes.length);
      for (let i = 0; i < len; i++) {
        expect(Uint8ArrayToString(res.repeated_bytes[i]))
          .assertEqual(Uint8ArrayToString(repeatedObject.repeated_bytes[i]));
      }
      len = res.repeated_enum.length;
      expect(len).assertEqual(repeatedObject.repeated_enum.length);
      for (let i = 0; i < len; i++) {
        expect(res.repeated_enum[i]).assertEqual(repeatedObject.repeated_enum[i]);
      }
      len = res.repeated_message.length;
      expect(len).assertEqual(repeatedObject.repeated_message.length);
      for (let i = 0; i < len; i++) {
        expect(res.repeated_message[i].content).assertEqual(repeatedObject.repeated_message[i].content);
      }
      len = res.repeated_int64.length;
      expect(len).assertEqual(repeatedObject.repeated_int64.length);
      for (let i = 0; i < len; i++) {
        expect(res.repeated_int64[i]).assertEqual(repeatedObject.repeated_int64[i]);
      }
    });

    it('toObjectTest', 0, () => {
      let repeatedObject: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3 =
        new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.toObject(repeatedObject);
      expect(object['repeated_string'].length).assertEqual(0);
      expect(object['repeated_bytes'].length).assertEqual(0);
      expect(object['repeated_enum'].length).assertEqual(0);
      expect(object['repeated_message'].length).assertEqual(0);
      expect(object['repeated_int64'].length).assertEqual(0);

      let stringArray = ['a', 'b', 'c'];
      let uint8Array1 = new Uint8Array([123, 201]);
      let uint8Array2 = new Uint8Array([124, 202]);
      let bytesArray = new Array(uint8Array1, uint8Array2);
      let enumArray = [
        REPEATED_TEST_PB3_ACTIVE,
        REPEATED_TEST_PB3_UNKNOWN,
        REPEATED_TEST_PB3_ACTIVE
      ];
      let message1 = new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message();
      message1.content = 'str1';
      let message2 = new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message();
      message2.content = 'str2';
      let messageArray = new Array(message1, message2);
      let int64Array = [123, 456n];

      repeatedObject.repeated_string = stringArray;
      repeatedObject.repeated_bytes = bytesArray;
      repeatedObject.repeated_enum = enumArray;
      repeatedObject.repeated_message = messageArray;
      repeatedObject.repeated_int64 = int64Array;

      let len: number = 0;
      object = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.toObject(repeatedObject);
      len = object['repeated_string'].length;
      expect(len).assertEqual(stringArray.length);
      for (let i = 0; i < len; i++) {
        expect(object['repeated_string'][i]).assertEqual(stringArray[i]);
      }
      len = object['repeated_bytes'].length;
      expect(len).assertEqual(bytesArray.length);
      for (let i = 0; i < len; i++) {
        expect(Uint8ArrayToString(object['repeated_bytes'][i])).assertEqual(Uint8ArrayToString(bytesArray[i]));
      }
      len = object['repeated_enum'].length;
      expect(len).assertEqual(enumArray.length);
      for (let i = 0; i < len; i++) {
        expect(object['repeated_enum'][i]).assertEqual(enumArray[i]);
      }
      len = object['repeated_message'].length;
      expect(len).assertEqual(messageArray.length);
      for (let i = 0; i < len; i++) {
        expect(object['repeated_message'][i]['content']).assertEqual(messageArray[i].content);
      }
      len = object['repeated_int64'].length;
      expect(len).assertEqual(int64Array.length);
      for (let i = 0; i < len; i++) {
        expect(object['repeated_int64'][i]).assertEqual(int64Array[i]);
      }
    });

    it('fromObjectTest', 0, () => {
      let repeatedObject: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3 =
        new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.toObject(repeatedObject);

      let repeatedObject1: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3 =
        defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(object);
      expect(repeatedObject1.repeated_string.length).assertEqual(0);
      expect(repeatedObject1.repeated_bytes.length).assertEqual(0);
      expect(repeatedObject1.repeated_enum.length).assertEqual(0);
      expect(repeatedObject1.repeated_message.length).assertEqual(0);
      expect(repeatedObject1.repeated_int64.length).assertEqual(0);

      let stringArray = ['a', 'b', 'c'];
      let uint8Array1 = new Uint8Array([123, 201]);
      let uint8Array2 = new Uint8Array([124, 202]);
      let bytesArray = new Array(uint8Array1, uint8Array2);
      let enumArray = [
        REPEATED_TEST_PB3_ACTIVE,
        REPEATED_TEST_PB3_UNKNOWN,
        REPEATED_TEST_PB3_ACTIVE
      ];
      let message1 = new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message();
      message1.content = 'str1';
      let message2 = new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message();
      message2.content = 'str2';
      let messageArray = new Array(message1, message2);
      let int64Array = [123, 456n];

      object['repeated_string'] = stringArray;
      object['repeated_bytes'] = bytesArray;
      object['repeated_enum'] = enumArray;
      object['repeated_message'] = messageArray;
      object['repeated_int64'] = int64Array;

      repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(object);
      let len: number = 0;
      len = repeatedObject1.repeated_string.length;
      expect(len).assertEqual(stringArray.length);
      for (let i = 0; i < len; i++) {
        expect(repeatedObject1.repeated_string[i]).assertEqual(stringArray[i]);
      }
      len = repeatedObject1.repeated_bytes.length;
      expect(len).assertEqual(bytesArray.length);
      for (let i = 0; i < len; i++) {
        expect(Uint8ArrayToString(repeatedObject1.repeated_bytes[i])).assertEqual(Uint8ArrayToString(bytesArray[i]));
      }
      len = repeatedObject1.repeated_enum.length;
      expect(len).assertEqual(enumArray.length);
      for (let i = 0; i < len; i++) {
        expect(repeatedObject1.repeated_enum[i]).assertEqual(enumArray[i]);
      }
      len = repeatedObject1.repeated_message.length;
      expect(len).assertEqual(messageArray.length);
      for (let i = 0; i < len; i++) {
        expect(repeatedObject1.repeated_message[i].content).assertEqual(messageArray[i].content);
      }
      len = repeatedObject1.repeated_int64.length;
      expect(len).assertEqual(int64Array.length);
      for (let i = 0; i < len; i++) {
        expect(repeatedObject1.repeated_int64[i]).assertEqual(int64Array[i]);
      }

      let errObject: Record<string, ESObject>;
      let fieldName: string = '';

      errObject = {};
      fieldName = 'repeated_string';
      errObject[fieldName] = 123;
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');
      }

      let errorStringArray: Array<ESObject> = [];
      errorStringArray[0] = 123;
      errObject = {};
      fieldName = 'repeated_string';
      errObject[fieldName] = errorStringArray;
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': array element string expected');
      }

      errObject = {};
      fieldName = 'repeated_bytes';
      errObject[fieldName] = 123;
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');
      }

      let errorBytesArray: Array<ESObject> = [];
      errorBytesArray[0] = 123;
      errObject = {};
      fieldName = 'repeated_bytes';
      errObject[fieldName] = errorBytesArray;
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': array element Uint8Array expected');
      }

      errObject = {};
      fieldName = 'repeated_enum';
      errObject[fieldName] = '123';
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');
      }

      let errorEnumArray: Array<ESObject> = [];
      errorEnumArray[0] = '123';
      errObject = {};
      fieldName = 'repeated_enum';
      errObject[fieldName] = errorEnumArray;
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': array element valid enum code expected');
      }

      errObject = {};
      fieldName = 'repeated_message';
      errObject[fieldName] = 123;
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');
      }

      let errorMessageArray: Array<ESObject> = [];
      errorMessageArray[0] = '123';
      errObject = {};
      fieldName = 'repeated_message';
      errObject[fieldName] = errorMessageArray;
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': array element object expected');
      }

      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName: string = '';

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = 123;

      let nestedMessageArray: Array<ESObject> = [];
      nestedMessageArray[0] = nestedObject;

      errObject = {};
      fieldName = 'repeated_message';
      errObject[fieldName] = nestedMessageArray;
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3_message.' + nestedObjectFieldName + ': string expected');
      }

      errObject = {};
      fieldName = 'repeated_int64';
      errObject[fieldName] = '123';
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');
      }

      let errorInt64Array: Array<ESObject> = [];
      errorInt64Array[0] = '123';
      errObject = {};
      fieldName = 'repeated_int64';
      errObject[fieldName] = errorInt64Array;
      try {
        repeatedObject1 = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('repeated_test_pb3.' + fieldName + ': array element number or bigint expected');
      }
    });

    it('verifyTest', 0, () => {
      let repeatedObject: defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3 =
        new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3();
      let res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(repeatedObject);
      expect(res).assertEqual(null);

      let plainObject = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.toObject(repeatedObject);
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual(null);

      let fieldName: string = '';

      plainObject = {};
      fieldName = 'repeated_string';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');

      let errorStringArray: Array<ESObject> = [];
      errorStringArray[0] = 123;
      plainObject = {};
      fieldName = 'repeated_string';
      plainObject[fieldName] = errorStringArray;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': array element string expected');

      plainObject = {};
      fieldName = 'repeated_bytes';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');

      let errorBytesArray: Array<ESObject> = [];
      errorBytesArray[0] = 123;
      plainObject = {};
      fieldName = 'repeated_bytes';
      plainObject[fieldName] = errorBytesArray;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': array element Uint8Array expected');

      plainObject = {};
      fieldName = 'repeated_enum';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');

      let errorEnumArray: Array<ESObject> = [];
      errorEnumArray[0] = '123';
      plainObject = {};
      fieldName = 'repeated_enum';
      plainObject[fieldName] = errorEnumArray;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': array element valid enum code expected');

      plainObject = {};
      fieldName = 'repeated_message';
      plainObject[fieldName] = 1111;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');

      let errorMessageArray: Array<ESObject> = [];
      errorMessageArray[0] = '123';
      plainObject = {};
      fieldName = 'repeated_message';
      plainObject[fieldName] = errorMessageArray;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': array element object expected');

      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName: string = '';

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = 123;

      let nestedMessageArray: Array<ESObject> = [];
      nestedMessageArray[0] = nestedObject;

      plainObject = {};
      fieldName = 'repeated_message';
      plainObject[fieldName] = nestedMessageArray;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res)
        .assertEqual('repeated_test_pb3.repeated_test_pb3_message.' + nestedObjectFieldName + ': string expected');

      plainObject = {};
      fieldName = 'repeated_int64';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': Array expected');

      let errorInt64Array: Array<ESObject> = [];
      errorInt64Array[0] = '123';
      plainObject = {};
      fieldName = 'repeated_int64';
      plainObject[fieldName] = errorInt64Array;
      res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.verify(plainObject);
      expect(res).assertEqual('repeated_test_pb3.' + fieldName + ': array element number or bigint expected');
    });
  });
}