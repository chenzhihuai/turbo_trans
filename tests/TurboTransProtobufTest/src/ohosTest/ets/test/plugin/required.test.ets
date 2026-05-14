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
import { defaultPatternAndNoSendable_required_test_pb2 } from '@hadss/turbotransprotobufcommon';

import { Uint8ArrayToString } from '../../utils/convert';

const REQUIRED_TEST_PB2_UNKNOWN =
  defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_enum.REQUIRED_TEST_PB2_UNKNOWN;
const REQUIRED_TEST_PB2_ACTIVE =
  defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_enum.REQUIRED_TEST_PB2_ACTIVE;

export default function RequiredTest() {
  describe('RequiredTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    })
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    })
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    })
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    })

    it('ConstructorAndCreateTest', 0, () => {
      let requiredObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2 =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2();
      expect(requiredObject.required_string_no_default).assertEqual('');
      expect(requiredObject.required_string_has_default).assertEqual('default_string')
      expect(requiredObject.required_bytes_no_default.length).assertEqual(0);
      expect(Uint8ArrayToString(requiredObject.required_bytes_has_default)).assertEqual('default_string');
      expect(requiredObject.required_enum_no_default).assertEqual(REQUIRED_TEST_PB2_UNKNOWN);
      expect(requiredObject.required_enum_has_default).assertEqual(REQUIRED_TEST_PB2_ACTIVE);
      expect(requiredObject.required_message !== undefined).assertEqual(true);
      expect(requiredObject.required_int64_no_default).assertEqual(0);
      expect(requiredObject.required_int64_has_default).assertEqual(9223372036854775807n);

      let requiredObject1: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2 =
        defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.create();
      expect(requiredObject.required_string_no_default).assertEqual('');
      expect(requiredObject1.required_string_has_default).assertEqual('default_string')
      expect(requiredObject1.required_bytes_no_default.length).assertEqual(0);
      expect(Uint8ArrayToString(requiredObject1.required_bytes_has_default)).assertEqual('default_string');
      expect(requiredObject1.required_enum_no_default).assertEqual(REQUIRED_TEST_PB2_UNKNOWN);
      expect(requiredObject1.required_enum_has_default).assertEqual(REQUIRED_TEST_PB2_ACTIVE);
      expect(requiredObject1.required_message !== undefined).assertEqual(true);
      expect(requiredObject1.required_int64_no_default).assertEqual(0);
      expect(requiredObject1.required_int64_has_default).assertEqual(9223372036854775807n);

      let required_string_no_default = 'no default';
      let required_string_has_default = 'has default';
      let required_bytes_no_default = new Uint8Array([45, 123]);
      let required_bytes_has_default = new Uint8Array([101, 23]);
      let required_enum_no_default = REQUIRED_TEST_PB2_ACTIVE;
      let required_enum_has_default = REQUIRED_TEST_PB2_UNKNOWN;
      let message = new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message();
      message.content = 'text';
      let required_message = message;
      let required_int64_no_default = 0;
      let required_int64_has_default = 9223372036854775807n;
      let requiredObjectCreateWithValue = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.create({
        required_string_no_default: required_string_no_default,
        required_string_has_default: required_string_has_default,
        required_bytes_no_default: required_bytes_no_default,
        required_bytes_has_default: required_bytes_has_default,
        required_enum_no_default: required_enum_no_default,
        required_enum_has_default: required_enum_has_default,
        required_message: required_message,
        required_int64_no_default: required_int64_no_default,
        required_int64_has_default: required_int64_has_default
      });
      expect(requiredObjectCreateWithValue.required_string_no_default).assertEqual(required_string_no_default);
      expect(requiredObjectCreateWithValue.required_string_has_default).assertEqual(required_string_has_default)
      expect(Uint8ArrayToString(requiredObjectCreateWithValue.required_bytes_no_default))
        .assertEqual(Uint8ArrayToString(required_bytes_no_default));
      expect(Uint8ArrayToString(requiredObjectCreateWithValue.required_bytes_has_default))
        .assertEqual(Uint8ArrayToString(required_bytes_has_default));
      expect(requiredObjectCreateWithValue.required_enum_no_default).assertEqual(required_enum_no_default);
      expect(requiredObjectCreateWithValue.required_enum_has_default).assertEqual(required_enum_has_default);
      expect(requiredObjectCreateWithValue.required_message.content).assertEqual(required_message.content);
      expect(requiredObjectCreateWithValue.required_int64_no_default).assertEqual(required_int64_no_default);
      expect(requiredObjectCreateWithValue.required_int64_has_default).assertEqual(required_int64_has_default);
    })

    it('EncodeAndDecodeDefaultValueTest', 0, () => {
      let requiredObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2 =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2;

      buffer = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.encode(requiredObject)!;
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.decode(buffer)!;

      expect(res.required_string_no_default).assertEqual(requiredObject.required_string_no_default);
      expect(res.required_string_has_default).assertEqual(requiredObject.required_string_has_default)
      expect(Uint8ArrayToString(res.required_bytes_no_default))
        .assertEqual(Uint8ArrayToString(requiredObject.required_bytes_no_default));
      expect(Uint8ArrayToString(res.required_bytes_has_default))
        .assertEqual(Uint8ArrayToString(requiredObject.required_bytes_has_default));
      expect(res.required_enum_no_default).assertEqual(requiredObject.required_enum_no_default);
      expect(res.required_enum_has_default).assertEqual(requiredObject.required_enum_has_default);
      expect(res.required_message.content).assertEqual(requiredObject.required_message.content);
      expect(res.required_int64_no_default).assertEqual(requiredObject.required_int64_no_default);
      expect(res.required_int64_has_default).assertEqual(requiredObject.required_int64_has_default);
    })

    it('EncodeAndDecodeChangeValueTest', 0, () => {
      let requiredObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2 =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2;

      requiredObject.required_string_no_default = '111';
      requiredObject.required_string_has_default = '222';
      let uint8Array1 = new Uint8Array([123, 201]);
      requiredObject.required_bytes_no_default = uint8Array1;
      let uint8Array2 = new Uint8Array([125, 204]);
      requiredObject.required_bytes_has_default = uint8Array2;
      requiredObject.required_enum_no_default = REQUIRED_TEST_PB2_ACTIVE;
      requiredObject.required_enum_has_default = REQUIRED_TEST_PB2_UNKNOWN;
      let requiredNestedObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message();
      requiredNestedObject.content = 'str';
      requiredObject.required_message = requiredNestedObject;
      requiredObject.required_int64_no_default = 123;
      requiredObject.required_int64_has_default = 123;

      buffer = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.encode(requiredObject)!;
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.decode(buffer)!;

      expect(res.required_string_no_default).assertEqual(requiredObject.required_string_no_default);
      expect(res.required_string_has_default).assertEqual(requiredObject.required_string_has_default)
      expect(Uint8ArrayToString(res.required_bytes_no_default))
        .assertEqual(Uint8ArrayToString(requiredObject.required_bytes_no_default));
      expect(Uint8ArrayToString(res.required_bytes_has_default))
        .assertEqual(Uint8ArrayToString(requiredObject.required_bytes_has_default));
      expect(res.required_enum_no_default).assertEqual(requiredObject.required_enum_no_default);
      expect(res.required_enum_has_default).assertEqual(requiredObject.required_enum_has_default);
      expect(res.required_message.content).assertEqual(requiredObject.required_message.content);
      expect(res.required_int64_no_default).assertEqual(requiredObject.required_int64_no_default);
      expect(res.required_int64_has_default).assertEqual(requiredObject.required_int64_has_default);
    })

    it('toObjectTest', 0, () => {
      let requiredObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2 =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.toObject(requiredObject);
      expect(requiredObject.required_string_no_default).assertEqual('');
      expect(requiredObject.required_string_has_default).assertEqual('default_string')
      expect(requiredObject.required_bytes_no_default.length).assertEqual(0);
      expect(Uint8ArrayToString(requiredObject.required_bytes_has_default)).assertEqual('default_string');
      expect(requiredObject.required_enum_no_default).assertEqual(REQUIRED_TEST_PB2_UNKNOWN);
      expect(requiredObject.required_enum_has_default).assertEqual(REQUIRED_TEST_PB2_ACTIVE);
      expect(requiredObject.required_message !== undefined).assertEqual(true);
      expect(requiredObject.required_int64_no_default).assertEqual(0);
      expect(requiredObject.required_int64_has_default).assertEqual(9223372036854775807n);

      requiredObject.required_string_no_default = '111';
      requiredObject.required_string_has_default = '222';
      let uint8Array1 = new Uint8Array([123, 201]);
      requiredObject.required_bytes_no_default = uint8Array1;
      let uint8Array2 = new Uint8Array([125, 204]);
      requiredObject.required_bytes_has_default = uint8Array2;
      requiredObject.required_enum_no_default = REQUIRED_TEST_PB2_ACTIVE;
      requiredObject.required_enum_has_default = REQUIRED_TEST_PB2_UNKNOWN;
      let requiredNestedObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message();
      requiredNestedObject.content = 'str';
      requiredObject.required_message = requiredNestedObject;
      requiredObject.required_int64_no_default = 123n;
      requiredObject.required_int64_has_default = 123;

      object = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.toObject(requiredObject);
      expect(object['required_string_no_default']).assertEqual(requiredObject.required_string_no_default);
      expect(object['required_string_has_default']).assertEqual(requiredObject.required_string_has_default)
      expect(Uint8ArrayToString(object['required_bytes_no_default']))
        .assertEqual(Uint8ArrayToString(requiredObject.required_bytes_no_default));
      expect(Uint8ArrayToString(object['required_bytes_has_default']))
        .assertEqual(Uint8ArrayToString(requiredObject.required_bytes_has_default));
      expect(object['required_enum_no_default'])
        .assertEqual(requiredObject.required_enum_no_default);
      expect(object['required_enum_has_default'])
        .assertEqual(requiredObject.required_enum_has_default);
      expect(object['required_message']['content']).assertEqual(requiredObject.required_message.content);
      expect(object['required_int64_no_default']).assertEqual(requiredObject.required_int64_no_default);
      expect(object['required_int64_has_default']).assertEqual(requiredObject.required_int64_has_default);
    })

    it('fromObjectTest', 0, () => {
      let requiredObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2 =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.toObject(requiredObject);

      let requiredObject1: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2 =
        defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(object);
      expect(requiredObject1.required_string_no_default).assertEqual('');
      expect(requiredObject1.required_string_has_default).assertEqual('default_string')
      expect(requiredObject1.required_bytes_no_default!.length).assertEqual(0);
      expect(Uint8ArrayToString(requiredObject.required_bytes_has_default)).assertEqual('default_string');
      expect(requiredObject.required_enum_no_default).assertEqual(REQUIRED_TEST_PB2_UNKNOWN);
      expect(requiredObject.required_enum_has_default).assertEqual(REQUIRED_TEST_PB2_ACTIVE);
      expect(requiredObject.required_message !== undefined).assertEqual(true);
      expect(requiredObject.required_int64_no_default).assertEqual(0);
      expect(requiredObject.required_int64_has_default).assertEqual(9223372036854775807n);

      object['required_string_no_default'] = '111';
      object['required_string_has_default'] = '222';
      let uint8Array1 = new Uint8Array([123, 201]);
      object['required_bytes_no_default'] = uint8Array1;
      let uint8Array2 = new Uint8Array([125, 204]);
      object['required_bytes_has_default'] = uint8Array2;
      object['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      object['required_enum_has_default'] = REQUIRED_TEST_PB2_UNKNOWN;
      let requiredNestedObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message();
      requiredNestedObject.content = 'str';
      object['required_message'] = requiredNestedObject;
      object['required_int64_no_default'] = 123n;
      object['required_int64_has_default'] = 123;

      requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(object);
      expect(requiredObject1.required_string_no_default).assertEqual(object['required_string_no_default']);
      expect(requiredObject1.required_string_has_default).assertEqual(object['required_string_has_default'])
      expect(Uint8ArrayToString(requiredObject1.required_bytes_no_default))
        .assertEqual(Uint8ArrayToString(object['required_bytes_no_default']));
      expect(Uint8ArrayToString(requiredObject1.required_bytes_has_default))
        .assertEqual(Uint8ArrayToString(object['required_bytes_has_default']));
      expect(requiredObject1.required_enum_no_default).assertEqual(object['required_enum_no_default']);
      expect(requiredObject1.required_enum_has_default).assertEqual(object['required_enum_has_default']);
      expect(requiredObject1.required_message.content).assertEqual(object['required_message']['content']);
      expect(requiredObject1.required_int64_no_default).assertEqual(object['required_int64_no_default']);
      expect(requiredObject1.required_int64_has_default).assertEqual(object['required_int64_has_default']);

      let errObject: Record<string, ESObject>;
      let fieldName: string = '';

      errObject = {};
      fieldName = 'required_string_no_default';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': missing required field');
      }

      errObject = {};
      fieldName = 'required_string_no_default';
      errObject[fieldName] = 123;
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': string expected');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      fieldName = 'required_string_has_default';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': missing required field');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      fieldName = 'required_string_has_default';
      errObject[fieldName] = 123;
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': string expected');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      fieldName = 'required_bytes_no_default';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': missing required field');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      fieldName = 'required_bytes_no_default';
      errObject[fieldName] = 123;
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': Uint8Array expected');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      fieldName = 'required_bytes_has_default';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': missing required field');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      fieldName = 'required_bytes_has_default';
      errObject[fieldName] = 123;
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': Uint8Array expected');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      fieldName = 'required_enum_no_default';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': missing required field');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      fieldName = 'required_enum_no_default';
      errObject[fieldName] = '123';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': valid enum code expected');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      fieldName = 'required_enum_has_default';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': missing required field');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      fieldName = 'required_enum_has_default';
      errObject[fieldName] = '123';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': valid enum code expected');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_enum_has_default'] = REQUIRED_TEST_PB2_ACTIVE;
      fieldName = 'required_message';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': missing required field');
      }

      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_enum_has_default'] = REQUIRED_TEST_PB2_ACTIVE;
      fieldName = 'required_message';
      errObject[fieldName] = 123;
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': object expected');
      }

      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName: string = '';

      nestedObject = {};
      nestedObjectFieldName = 'content'
      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_enum_has_default'] = REQUIRED_TEST_PB2_ACTIVE;
      fieldName = 'required_message';
      errObject[fieldName] = nestedObject;
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('required_test_pb2_message.' + nestedObjectFieldName + ': missing required field');
      }

      nestedObject = {};
      nestedObjectFieldName = 'content'
      nestedObject[nestedObjectFieldName] = 123;
      errObject = {};
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_enum_has_default'] = REQUIRED_TEST_PB2_ACTIVE;
      fieldName = 'required_message';
      errObject[fieldName] = nestedObject;
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2_message.' + nestedObjectFieldName + ': string expected');
      }

      errObject = {};
      nestedObject = {};
      nestedObjectFieldName = 'content'
      nestedObject[nestedObjectFieldName] = '123';
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_enum_has_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_message'] = nestedObject;
      fieldName = 'required_int64_no_default';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': missing required field');
      }

      errObject = {};
      nestedObject = {};
      nestedObjectFieldName = 'content'
      nestedObject[nestedObjectFieldName] = '123';
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_enum_has_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_message'] = nestedObject;
      fieldName = 'required_int64_no_default';
      errObject[fieldName] = '123';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': number or bigint expected');
      }

      errObject = {};
      nestedObject = {};
      nestedObjectFieldName = 'content'
      nestedObject[nestedObjectFieldName] = '123';
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_enum_has_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_message'] = nestedObject;
      errObject['required_int64_no_default'] = 123;
      fieldName = 'required_int64_has_default';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': missing required field');
      }

      errObject = {};
      nestedObject = {};
      nestedObjectFieldName = 'content'
      nestedObject[nestedObjectFieldName] = '123';
      errObject['required_string_no_default'] = '123';
      errObject['required_string_has_default'] = '123';
      errObject['required_bytes_no_default'] = new Uint8Array([123]);
      errObject['required_bytes_has_default'] = new Uint8Array([123]);
      errObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_enum_has_default'] = REQUIRED_TEST_PB2_ACTIVE;
      errObject['required_message'] = nestedObject;
      errObject['required_int64_no_default'] = 123;
      fieldName = 'required_int64_has_default';
      errObject[fieldName] = '123';
      try {
        requiredObject1 = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('required_test_pb2.' + fieldName + ': number or bigint expected');
      }
    })

    it('verifyTest', 0, () => {
      let requiredObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2 =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2();
      let res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(requiredObject);
      expect(res).assertEqual(null);

      let plainObject = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.toObject(requiredObject);
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual(null);

      let fieldName: string = '';
      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName = '';

      let uint8Array1 = new Uint8Array([123, 201]);
      let uint8Array2 = new Uint8Array([125, 204]);
      let requiredNestedObject: defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message =
        new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message();
      requiredNestedObject.content = 'str';

      plainObject = {};
      fieldName = 'required_string_no_default';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': missing required field');

      plainObject = {};
      fieldName = 'required_string_no_default';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': string expected');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      fieldName = 'required_string_has_default';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': missing required field');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      fieldName = 'required_string_has_default';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': string expected');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      fieldName = 'required_bytes_no_default';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': missing required field');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      fieldName = 'required_bytes_no_default';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': Uint8Array expected');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      fieldName = 'required_bytes_has_default';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': missing required field');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      fieldName = 'required_bytes_has_default';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': Uint8Array expected');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      plainObject['required_bytes_has_default'] = uint8Array2;
      fieldName = 'required_enum_no_default';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': missing required field');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      plainObject['required_bytes_has_default'] = uint8Array2;
      fieldName = 'required_enum_no_default';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': valid enum code expected');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      plainObject['required_bytes_has_default'] = uint8Array2;
      plainObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      fieldName = 'required_enum_has_default';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': missing required field');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      plainObject['required_bytes_has_default'] = uint8Array2;
      plainObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      fieldName = 'required_enum_has_default';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': valid enum code expected');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      plainObject['required_bytes_has_default'] = uint8Array2;
      plainObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      plainObject['required_enum_has_default'] = REQUIRED_TEST_PB2_UNKNOWN;
      fieldName = 'required_message';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': missing required field');

      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      plainObject['required_bytes_has_default'] = uint8Array2;
      plainObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      plainObject['required_enum_has_default'] = REQUIRED_TEST_PB2_UNKNOWN;
      fieldName = 'required_message';
      plainObject[fieldName] = 1111;
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': object expected');

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = 111;
      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      plainObject['required_bytes_has_default'] = uint8Array2;
      plainObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      plainObject['required_enum_has_default'] = REQUIRED_TEST_PB2_UNKNOWN;
      fieldName = 'required_message';
      plainObject[fieldName] = nestedObject;
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res)
        .assertEqual('required_test_pb2.required_test_pb2_message.' + nestedObjectFieldName + ': string expected');

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = '111';
      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      plainObject['required_bytes_has_default'] = uint8Array2;
      plainObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      plainObject['required_enum_has_default'] = REQUIRED_TEST_PB2_UNKNOWN;
      plainObject['required_message'] = nestedObject;
      fieldName = 'required_int64_no_default';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': missing required field');

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = '111';
      plainObject = {};
      plainObject['required_string_no_default'] = '111';
      plainObject['required_string_has_default'] = '222';
      plainObject['required_bytes_no_default'] = uint8Array1;
      plainObject['required_bytes_has_default'] = uint8Array2;
      plainObject['required_enum_no_default'] = REQUIRED_TEST_PB2_ACTIVE;
      plainObject['required_enum_has_default'] = REQUIRED_TEST_PB2_UNKNOWN;
      plainObject['required_message'] = nestedObject;
      fieldName = 'required_int64_no_default';
      plainObject[fieldName] = '123';
      res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.verify(plainObject);
      expect(res).assertEqual('required_test_pb2.' + fieldName + ': number or bigint expected');
    })
  })
}