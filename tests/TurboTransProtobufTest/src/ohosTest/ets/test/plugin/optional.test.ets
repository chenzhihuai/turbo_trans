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
import { defaultPatternAndNoSendable_optional_test_pb2 } from '@hadss/turbotransprotobufcommon';

const OPTIONAL_TEST_PB2_UNKNOWN =
  defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2_enum.OPTIONAL_TEST_PB2_UNKNOWN;
const OPTIONAL_TEST_PB2_ACTIVE =
  defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2_enum.OPTIONAL_TEST_PB2_ACTIVE;

export default function OptionalTest() {
  describe('OptionalTest', () => {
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
      let optionalObject: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2 =
        new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2();
      expect(optionalObject.optional_string_no_default).assertEqual('');
      expect(optionalObject.optional_string_has_default).assertEqual('default_string');
      expect(optionalObject.optional_enum_no_default).assertEqual(OPTIONAL_TEST_PB2_UNKNOWN);
      expect(optionalObject.optional_enum_has_default).assertEqual(OPTIONAL_TEST_PB2_ACTIVE);
      expect(optionalObject.optional_message).assertEqual(undefined);
      expect(optionalObject.optional_int64_no_default).assertEqual(0);
      expect(optionalObject.optional_int64_has_default).assertEqual(9223372036854775807n);

      expect(optionalObject.hasOptionalStringNoDefault()).assertEqual(false);
      expect(optionalObject.hasOptionalStringHasDefault()).assertEqual(false);
      expect(optionalObject.hasOptionalEnumNoDefault()).assertEqual(false);
      expect(optionalObject.hasOptionalEnumHasDefault()).assertEqual(false);
      expect(optionalObject.hasOptionalMessage()).assertEqual(false);
      expect(optionalObject.hasOptionalInt64NoDefault()).assertEqual(false);
      expect(optionalObject.hasOptionalInt64HasDefault()).assertEqual(false);

      let optionalObject1: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2 =
        defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.create();
      expect(optionalObject1.optional_string_no_default).assertEqual('');
      expect(optionalObject1.optional_string_has_default).assertEqual('default_string');
      expect(optionalObject1.optional_enum_no_default).assertEqual(OPTIONAL_TEST_PB2_UNKNOWN);
      expect(optionalObject1.optional_enum_has_default).assertEqual(OPTIONAL_TEST_PB2_ACTIVE);
      expect(optionalObject1.optional_message).assertEqual(undefined);
      expect(optionalObject1.optional_int64_no_default).assertEqual(0);
      expect(optionalObject1.optional_int64_has_default).assertEqual(9223372036854775807n);

      expect(optionalObject1.hasOptionalStringNoDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalStringHasDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalEnumNoDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalEnumHasDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalMessage()).assertEqual(false);
      expect(optionalObject1.hasOptionalInt64NoDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalInt64HasDefault()).assertEqual(false);

      let optional_string_no_default = 'no default';
      let optional_string_has_default = 'has default';
      let optional_enum_no_default = OPTIONAL_TEST_PB2_UNKNOWN;
      let optional_enum_has_default = OPTIONAL_TEST_PB2_ACTIVE;
      let message = new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2_message();
      message.content = 'text';
      let optional_message = message;
      let optional_int64_no_default = 0;
      let optional_int64_has_default = 9223372036854775807n;
      let optionalObjectCreateWithValue = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.create({
        optional_string_no_default: optional_string_no_default,
        optional_string_has_default: optional_string_has_default,
        optional_enum_no_default: optional_enum_no_default,
        optional_enum_has_default: optional_enum_has_default,
        optional_message: optional_message,
        optional_int64_no_default: optional_int64_no_default,
        optional_int64_has_default: optional_int64_has_default
      });
      expect(optionalObjectCreateWithValue.optional_string_no_default).assertEqual(optional_string_no_default);
      expect(optionalObjectCreateWithValue.optional_string_has_default).assertEqual(optional_string_has_default);
      expect(optionalObjectCreateWithValue.optional_enum_no_default).assertEqual(optional_enum_no_default);
      expect(optionalObjectCreateWithValue.optional_enum_has_default).assertEqual(optional_enum_has_default);
      expect(optionalObjectCreateWithValue.optional_message?.content).assertEqual(optional_message.content);
      expect(optionalObjectCreateWithValue.optional_int64_no_default).assertEqual(optional_int64_no_default);
      expect(optionalObjectCreateWithValue.optional_int64_has_default).assertEqual(optional_int64_has_default);
    });

    it('EncodeAndDecodeDefaultValueTest', 0, () => {
      let optionalObject: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2 =
        new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2;

      buffer = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.encode(optionalObject)!;
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.decode(buffer)!;

      expect(res.optional_string_no_default).assertEqual(optionalObject.optional_string_no_default);
      expect(res.optional_string_has_default).assertEqual(optionalObject.optional_string_has_default);
      expect(res.optional_enum_no_default).assertEqual(optionalObject.optional_enum_no_default);
      expect(res.optional_enum_has_default).assertEqual(optionalObject.optional_enum_has_default);
      expect(res.optional_message).assertEqual(undefined);
      expect(res.optional_int64_no_default).assertEqual(optionalObject.optional_int64_no_default);
      expect(res.optional_int64_has_default).assertEqual(optionalObject.optional_int64_has_default);

      expect(res.hasOptionalStringNoDefault()).assertEqual(false);
      expect(res.hasOptionalStringHasDefault()).assertEqual(false);
      expect(res.hasOptionalEnumNoDefault()).assertEqual(false);
      expect(res.hasOptionalEnumHasDefault()).assertEqual(false);
      expect(res.hasOptionalMessage()).assertEqual(false);
      expect(res.hasOptionalInt64NoDefault()).assertEqual(false);
      expect(res.hasOptionalInt64HasDefault()).assertEqual(false);
    });

    it('EncodeAndDecodeChangeValueTest', 0, () => {
      let optionalObject: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2 =
        new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2;

      optionalObject.optional_string_no_default = '111';
      optionalObject.optional_string_has_default = '222';
      optionalObject.optional_enum_no_default = OPTIONAL_TEST_PB2_ACTIVE;
      optionalObject.optional_enum_has_default = OPTIONAL_TEST_PB2_ACTIVE;
      let optionalNestedObject: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2_message =
        new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2_message();
      optionalNestedObject.content = 'str';
      optionalObject.optional_message = optionalNestedObject;
      optionalObject.optional_int64_no_default = 123;
      optionalObject.optional_int64_has_default = 123;

      buffer = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.encode(optionalObject)!;
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.decode(buffer)!;

      expect(res.optional_string_no_default).assertEqual(optionalObject.optional_string_no_default);
      expect(res.optional_string_has_default).assertEqual(optionalObject.optional_string_has_default);
      expect(res.optional_enum_no_default).assertEqual(optionalObject.optional_enum_no_default);
      expect(res.optional_enum_has_default).assertEqual(optionalObject.optional_enum_has_default);
      expect(res.optional_message?.content).assertEqual(optionalObject.optional_message.content);
      expect(res.optional_int64_no_default).assertEqual(optionalObject.optional_int64_no_default);
      expect(res.optional_int64_has_default).assertEqual(optionalObject.optional_int64_has_default);
    });

    it('toObjectTest', 0, () => {
      let optionalObject: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2 =
        new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.toObject(optionalObject);
      expect(object['optional_string_no_default']).assertEqual(undefined);
      expect(object['optional_string_has_default']).assertEqual(undefined);
      expect(object['optional_enum_no_default']).assertEqual(undefined);
      expect(object['optional_enum_has_default']).assertEqual(undefined);
      expect(object['optional_message']).assertEqual(undefined);
      expect(object['optional_int64_no_default']).assertEqual(undefined);
      expect(object['optional_int64_has_default']).assertEqual(undefined);

      optionalObject.optional_string_no_default = '111';
      optionalObject.optional_string_has_default = '222';
      optionalObject.optional_enum_no_default = OPTIONAL_TEST_PB2_ACTIVE;
      optionalObject.optional_enum_has_default = OPTIONAL_TEST_PB2_ACTIVE;
      let optionalNestedObject: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2_message =
        new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2_message();
      optionalNestedObject.content = 'str';
      optionalObject.optional_message = optionalNestedObject;
      optionalObject.optional_int64_no_default = 123n;
      optionalObject.optional_int64_has_default = 123;

      object = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.toObject(optionalObject);
      expect(object['optional_string_no_default']).assertEqual(optionalObject.optional_string_no_default);
      expect(object['optional_string_has_default']).assertEqual(optionalObject.optional_string_has_default);
      expect(object['optional_enum_no_default']).assertEqual(optionalObject.optional_enum_no_default);
      expect(object['optional_enum_has_default']).assertEqual(optionalObject.optional_enum_has_default);
      expect(object['optional_message']['content']).assertEqual(optionalObject.optional_message.content);
      expect(object['optional_int64_no_default']).assertEqual(optionalObject.optional_int64_no_default);
      expect(object['optional_int64_has_default']).assertEqual(optionalObject.optional_int64_has_default);
    });

    it('fromObjectTest', 0, () => {
      let optionalObject: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2 =
        new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.toObject(optionalObject);

      let optionalObject1: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2 =
        defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(object);
      expect(optionalObject1.optional_string_no_default).assertEqual('');
      expect(optionalObject1.optional_string_has_default).assertEqual('default_string');
      expect(optionalObject1.optional_enum_no_default).assertEqual(OPTIONAL_TEST_PB2_UNKNOWN);
      expect(optionalObject1.optional_enum_has_default).assertEqual(OPTIONAL_TEST_PB2_ACTIVE);
      expect(optionalObject1.optional_message).assertEqual(undefined);
      expect(optionalObject1.optional_int64_no_default).assertEqual(0);
      expect(optionalObject1.optional_int64_has_default).assertEqual(9223372036854775807n);

      expect(optionalObject1.hasOptionalStringNoDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalStringHasDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalEnumNoDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalEnumHasDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalMessage()).assertEqual(false);
      expect(optionalObject1.hasOptionalInt64NoDefault()).assertEqual(false);
      expect(optionalObject1.hasOptionalInt64HasDefault()).assertEqual(false);

      object['optional_string_no_default'] = '111';
      object['optional_string_has_default'] = '222';
      object['optional_enum_no_default'] = OPTIONAL_TEST_PB2_ACTIVE;
      object['optional_enum_has_default'] = OPTIONAL_TEST_PB2_ACTIVE;
      let optionalNestedObject: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2_message =
        new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2_message();
      optionalNestedObject.content = 'str';
      object['optional_message'] = optionalNestedObject;
      object['optional_int64_no_default'] = 123n;
      object['optional_int64_has_default'] = 123;

      optionalObject1 = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(object);
      expect(optionalObject1.optional_string_no_default).assertEqual(object['optional_string_no_default']);
      expect(optionalObject1.optional_string_has_default).assertEqual(object['optional_string_has_default']);
      expect(optionalObject1.optional_enum_no_default).assertEqual(object['optional_enum_no_default']);
      expect(optionalObject1.optional_enum_has_default).assertEqual(object['optional_enum_has_default']);
      expect(optionalObject1.optional_message!.content).assertEqual(object['optional_message']['content']);
      expect(optionalObject1.optional_int64_no_default).assertEqual(object['optional_int64_no_default']);
      expect(optionalObject1.optional_int64_has_default).assertEqual(object['optional_int64_has_default']);

      expect(optionalObject1.hasOptionalStringNoDefault()).assertEqual(true);
      expect(optionalObject1.hasOptionalStringHasDefault()).assertEqual(true);
      expect(optionalObject1.hasOptionalEnumNoDefault()).assertEqual(true);
      expect(optionalObject1.hasOptionalEnumHasDefault()).assertEqual(true);
      expect(optionalObject1.hasOptionalMessage()).assertEqual(true);
      expect(optionalObject1.hasOptionalInt64NoDefault()).assertEqual(true);
      expect(optionalObject1.hasOptionalInt64HasDefault()).assertEqual(true);

      let errObject: Record<string, ESObject>;
      let fieldName: string = '';

      errObject = {};
      fieldName = 'optional_string_no_default';
      errObject[fieldName] = 123;
      try {
        optionalObject1 = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('optional_test_pb2.' + fieldName + ': string expected');
      }

      errObject = {};
      fieldName = 'optional_string_has_default';
      errObject[fieldName] = 123;
      try {
        optionalObject1 = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('optional_test_pb2.' + fieldName + ': string expected');
      }

      errObject = {};
      fieldName = 'optional_enum_no_default';
      errObject[fieldName] = '123';
      try {
        optionalObject1 = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('optional_test_pb2.' + fieldName + ': valid enum code expected');
      }

      errObject = {};
      fieldName = 'optional_enum_has_default';
      errObject[fieldName] = '123';
      try {
        optionalObject1 = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('optional_test_pb2.' + fieldName + ': valid enum code expected');
      }

      errObject = {};
      fieldName = 'optional_message';
      errObject[fieldName] = 123;
      try {
        optionalObject1 = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('optional_test_pb2.' + fieldName + ': object expected');
      }

      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName: string = '';

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = 123;
      errObject = {};
      fieldName = 'optional_message';
      errObject[fieldName] = nestedObject;
      try {
        optionalObject1 = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('optional_test_pb2_message.' + nestedObjectFieldName + ': string expected');
      }

      errObject = {};
      fieldName = 'optional_int64_no_default';
      errObject[fieldName] = '123';
      try {
        optionalObject1 = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('optional_test_pb2.' + fieldName + ': number or bigint expected');
      }

      errObject = {};
      fieldName = 'optional_int64_has_default';
      errObject[fieldName] = '123';
      try {
        optionalObject1 = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('optional_test_pb2.' + fieldName + ': number or bigint expected');
      }
    });

    it('verifyTest', 0, () => {
      let optionalObject: defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2 =
        new defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2();
      let res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(optionalObject);
      expect(res).assertEqual(null);

      let plainObject = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.toObject(optionalObject);
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(plainObject);
      expect(res).assertEqual(null);

      let fieldName: string = '';
      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName = '';

      plainObject = {};
      fieldName = 'optional_string_no_default';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(plainObject);
      expect(res).assertEqual('optional_test_pb2.' + fieldName + ': string expected');

      plainObject = {};
      fieldName = 'optional_string_has_default';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(plainObject);
      expect(res).assertEqual('optional_test_pb2.' + fieldName + ': string expected');

      plainObject = {};
      fieldName = 'optional_enum_no_default';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(plainObject);
      expect(res).assertEqual('optional_test_pb2.' + fieldName + ': valid enum code expected');

      plainObject = {};
      fieldName = 'optional_enum_has_default';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(plainObject);
      expect(res).assertEqual('optional_test_pb2.' + fieldName + ': valid enum code expected');

      plainObject = {};
      fieldName = 'optional_message';
      plainObject[fieldName] = 1111;
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(plainObject);
      expect(res).assertEqual('optional_test_pb2.' + fieldName + ': object expected');

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = 111;
      plainObject = {};
      fieldName = 'optional_message';
      plainObject[fieldName] = nestedObject;
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(plainObject);
      expect(res)
        .assertEqual('optional_test_pb2.optional_test_pb2_message.' + nestedObjectFieldName + ': string expected');

      plainObject = {};
      fieldName = 'optional_int64_no_default';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(plainObject);
      expect(res).assertEqual('optional_test_pb2.' + fieldName + ': number or bigint expected');

      plainObject = {};
      fieldName = 'optional_int64_has_default';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_optional_test_pb2.optional_test_pb2.verify(plainObject);
      expect(res).assertEqual('optional_test_pb2.' + fieldName + ': number or bigint expected');
    });
  });
}