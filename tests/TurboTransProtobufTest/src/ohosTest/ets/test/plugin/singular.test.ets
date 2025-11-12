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
import { getRepeatedTestPb3EncodeRes } from 'libturbotransprotobuftest.so';
import { Uint8ArrayToString } from '../../utils/convert';
import { defaultPatternAndNoSendable_singular_test_pb3 } from '@hadss/turbotransprotobufcommon';


export default function SingularTest() {
  describe('SingularTest', () => {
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
      let singularObject: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3 = new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3();
      expect(singularObject.singular_string_no_default).assertEqual('');
      expect(singularObject.singular_bytes_no_default!.length).assertEqual(0);
      expect(singularObject.singular_enum_no_default).assertEqual(0);
      expect(singularObject.singular_message !== undefined).assertEqual(true);
      expect(singularObject.singular_int64_no_default).assertEqual(0);

      let singularObject1: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3 = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.create();
      expect(singularObject1.singular_string_no_default).assertEqual('');
      expect(singularObject1.singular_bytes_no_default!.length).assertEqual(0);
      expect(singularObject1.singular_enum_no_default).assertEqual(0);
      expect(singularObject1.singular_message !== undefined).assertEqual(true);
      expect(singularObject1.singular_int64_no_default).assertEqual(0);

      // TODO create 带参数
    });

    it('EncodeAndDecodeDefaultValueTest', 0, () => {
      let singularObject: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3 = new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3;

      buffer = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.encode(singularObject)!;
      res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.decode(buffer)!;

      expect(res.singular_string_no_default).assertEqual(singularObject.singular_string_no_default);
      expect(Uint8ArrayToString(res.singular_bytes_no_default!))
        .assertEqual(Uint8ArrayToString(singularObject.singular_bytes_no_default!));
      expect(res.singular_enum_no_default).assertEqual(singularObject.singular_enum_no_default);
      expect(res.singular_message!.content).assertEqual(singularObject.singular_message.content);
      expect(res.singular_int64_no_default).assertEqual(singularObject.singular_int64_no_default);
    });

    it('EncodeAndDecodeChangeValueTest', 0, () => {
      let singularObject: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3 = new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3;

      singularObject.singular_string_no_default = '111';
      singularObject.singular_bytes_no_default = new Uint8Array([123, 201]);
      singularObject.singular_enum_no_default = 1;
      let singularNestedObject: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3_message = new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3_message();
      singularNestedObject.content = 'str';
      singularObject.singular_message = singularNestedObject;
      singularObject.singular_int64_no_default = 123;

      buffer = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.encode(singularObject)!;
      res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.decode(buffer)!;

      expect(res.singular_string_no_default).assertEqual(singularObject.singular_string_no_default);
      expect(Uint8ArrayToString(res.singular_bytes_no_default!))
        .assertEqual(Uint8ArrayToString(singularObject.singular_bytes_no_default));
      expect(res.singular_enum_no_default).assertEqual(singularObject.singular_enum_no_default);
      expect(res.singular_message!.content).assertEqual(singularObject.singular_message.content);
      expect(res.singular_int64_no_default).assertEqual(singularObject.singular_int64_no_default);
    });

    it('EncodeAndDecodeTest', 0, () => {
      let res = getRepeatedTestPb3EncodeRes();
    });

    it('toObjectTest', 0, () => {
      let singularObject: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3 = new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3();
      let object: Record<string, ESObject> = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.toObject(singularObject);
      expect(object['singular_string_no_default']).assertEqual('');
      expect(object['singular_bytes_no_default'].length).assertEqual(0);
      expect(object['singular_enum_no_default']).assertEqual(0);
      expect(object['singular_message']).assertEqual(undefined);
      expect(object['singular_int64_no_default']).assertEqual(0);

      singularObject.singular_string_no_default = '111';
      singularObject.singular_bytes_no_default = new Uint8Array([123, 201]);
      singularObject.singular_enum_no_default = 1;
      let singularNestedObject: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3_message = new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3_message();
      singularNestedObject.content = 'str';
      singularObject.singular_message = singularNestedObject;
      singularObject.singular_int64_no_default = 123n;

      object = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.toObject(singularObject);
      expect(object['singular_string_no_default']).assertEqual('111');
      expect(Uint8ArrayToString(object['singular_bytes_no_default']))
        .assertEqual(Uint8ArrayToString(new Uint8Array([123, 201])));
      expect(object['singular_enum_no_default']).assertEqual(1);
      expect(object['singular_message']['content']).assertEqual('str');
      expect(object['singular_int64_no_default']).assertEqual(123n);
    });

    it('fromObjectTest', 0, () => {
      let singularObject: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3 = new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3();
      let object: Record<string, ESObject> = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.toObject(singularObject);

      let singularObject1: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3 = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.fromObject(object);
      expect(singularObject1.singular_string_no_default).assertEqual('');
      expect(singularObject1.singular_bytes_no_default!.length).assertEqual(0);
      expect(singularObject1.singular_enum_no_default).assertEqual(0);
      expect(singularObject1.singular_message !== undefined).assertEqual(true);
      expect(singularObject1.singular_int64_no_default).assertEqual(0);

      expect(singularObject1.hasSingularMessage()).assertEqual(false);

      let uint8Array = new Uint8Array([123, 201]);
      object['singular_string_no_default'] = '111';
      object['singular_bytes_no_default'] = uint8Array;
      object['singular_enum_no_default'] = 1;
      let singularNestedObject: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3_message = new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3_message();
      singularNestedObject.content = 'str';
      object['singular_message'] = singularNestedObject;
      object['singular_int64_no_default'] = 123n;

      singularObject1 = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.fromObject(object);
      expect(singularObject1.singular_string_no_default).assertEqual("111");
      expect(Uint8ArrayToString(singularObject1.singular_bytes_no_default!))
        .assertEqual(Uint8ArrayToString(uint8Array));
      expect(singularObject1.singular_enum_no_default).assertEqual(1);
      expect(singularObject1.singular_message!.content).assertEqual('str');
      expect(singularObject1.singular_int64_no_default).assertEqual(123n);


      let errObject: Record<string, ESObject>;
      let fieldName: string = '';

      errObject = {};
      fieldName = 'singular_string_no_default';
      errObject[fieldName] = 123;
      try {
        singularObject1 = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('singular_test_pb3.' + fieldName + ': string expected');
      }

      errObject = {};
      fieldName = 'singular_bytes_no_default';
      errObject[fieldName] = 123;
      try {
        singularObject1 = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('singular_test_pb3.' + fieldName + ': Uint8Array expected');
      }

      errObject = {};
      fieldName = 'singular_enum_no_default';
      errObject[fieldName] = '123';
      try {
        singularObject1 = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('singular_test_pb3.' + fieldName + ': valid enum code expected');
      }

      errObject = {};
      fieldName = 'singular_message';
      errObject[fieldName] = 123;
      try {
        singularObject1 = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('singular_test_pb3.' + fieldName + ': object expected');
      }

      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName: string = '';

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = 123;
      errObject = {};
      fieldName = 'singular_message';
      errObject[fieldName] = nestedObject;
      try {
        singularObject1 = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('singular_test_pb3_message.' + nestedObjectFieldName + ': string expected');
      }

      errObject = {};
      fieldName = 'singular_int64_no_default';
      errObject[fieldName] = '123';
      try {
        singularObject1 = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('singular_test_pb3.' + fieldName + ': number or bigint expected');
      }
    });

    it('verifyTest', 0, () => {
      let singularObject: defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3 = new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3();
      let res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.verify(singularObject);
      expect(res).assertEqual(null);

      let plainObject = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.toObject(singularObject);
      res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.verify(plainObject);
      expect(res).assertEqual(null);

      let fieldName: string = '';
      let nestedObject: Record<string, ESObject> = {};
      let nestedObjectFieldName = '';

      plainObject = {};
      fieldName = 'singular_string_no_default';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.verify(plainObject);
      expect(res).assertEqual('singular_test_pb3.' + fieldName + ': string expected');

      plainObject = {};
      fieldName = 'singular_bytes_no_default';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.verify(plainObject);
      expect(res).assertEqual('singular_test_pb3.' + fieldName + ': Uint8Array expected');

      plainObject = {};
      fieldName = 'singular_enum_no_default';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.verify(plainObject);
      expect(res).assertEqual('singular_test_pb3.' + fieldName + ': valid enum code expected');

      plainObject = {};
      fieldName = 'singular_message';
      plainObject[fieldName] = 1111;
      res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.verify(plainObject);
      expect(res).assertEqual('singular_test_pb3.' + fieldName + ': object expected');

      nestedObject = {};
      nestedObjectFieldName = 'content';
      nestedObject[nestedObjectFieldName] = 111;
      plainObject = {};
      fieldName = 'singular_message';
      plainObject[fieldName] = nestedObject;
      res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.verify(plainObject);
      expect(res)
        .assertEqual('singular_test_pb3.singular_test_pb3_message.' + nestedObjectFieldName + ': string expected');

      plainObject = {};
      fieldName = 'singular_int64_no_default';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.verify(plainObject);
      expect(res).assertEqual('singular_test_pb3.' + fieldName + ': number or bigint expected');
    });
  });
}