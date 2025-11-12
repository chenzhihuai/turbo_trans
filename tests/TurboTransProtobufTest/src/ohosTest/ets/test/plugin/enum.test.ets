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
  defaultPatternAndNoSendable_enum_test_pb2,
  defaultPatternAndNoSendable_enum_test_pb3
} from '@hadss/turbotransprotobufcommon';

const enum_test_pb2 = defaultPatternAndNoSendable_enum_test_pb2.enum_test_pb2;

export default function EnumTest() {
  describe('EnumTest', () => {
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
      let enumObject: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3 =
        new defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3();
      expect(enumObject.singular_integer_enum).assertEqual(0);
      expect(enumObject.optional_integer_enum).assertEqual(0);
      expect(enumObject.repeated_integer_enum.length).assertEqual(0);
      expect(enumObject.inner_enum_).assertEqual(0);

      expect(enumObject.hasOptionalIntegerEnum()).assertEqual(false);

      let enumObject1: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3 =
        defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.create();
      expect(enumObject1.singular_integer_enum).assertEqual(0);
      expect(enumObject1.optional_integer_enum).assertEqual(0);
      expect(enumObject1.repeated_integer_enum.length).assertEqual(0);
      expect(enumObject1.inner_enum_).assertEqual(0);

      expect(enumObject1.hasOptionalIntegerEnum()).assertEqual(false);

      let enumObject2 = new enum_test_pb2();
      expect(enumObject2.required_integer_enum).assertEqual(0);

      let enumObject3 = enum_test_pb2.create();
      expect(enumObject3.required_integer_enum).assertEqual(0);

      // TODO create 带参数
    });

    it('EncodeAndDecodeDefaultValueTest', 0, () => {
      let enumObject: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3 =
        new defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3;

      buffer = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.encode(enumObject)!;
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.decode(buffer)!;

      expect(res.singular_integer_enum).assertEqual(enumObject.singular_integer_enum);
      expect(res.optional_integer_enum).assertEqual(enumObject.optional_integer_enum);
      expect(res.repeated_integer_enum.length).assertEqual(enumObject.repeated_integer_enum.length);
      expect(res.inner_enum_).assertEqual(enumObject.inner_enum_);
    });

    it('EncodeAndDecodeChangeValueTest', 0, () => {
      let enumObject: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3 =
        new defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3;

      enumObject.singular_integer_enum = 2;
      enumObject.optional_integer_enum = 1;
      enumObject.repeated_integer_enum = [1, 2, 0];
      enumObject.inner_enum_ = 0;

      buffer = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.encode(enumObject)!;
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.decode(buffer)!;

      expect(res.singular_integer_enum).assertEqual(enumObject.singular_integer_enum);
      expect(res.optional_integer_enum).assertEqual(enumObject.optional_integer_enum);
      expect(res.repeated_integer_enum.length).assertEqual(enumObject.repeated_integer_enum.length);
      expect(res.inner_enum_).assertEqual(enumObject.inner_enum_);
    });

    it('GetterAndSetterTest', 0, () => {
      let enumObject: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3 =
        new defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3();

      enumObject.singular_integer_enum = 1;
      expect(enumObject.singular_integer_enum).assertEqual(1);
      try {
        enumObject.singular_integer_enum = 3;
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('invalid enum code');
      }

      enumObject.optional_integer_enum = 2;
      expect(enumObject.optional_integer_enum).assertEqual(2);
      try {
        enumObject.optional_integer_enum = 3;
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('invalid enum code');
      }

      let enumArray = [1, 2];
      enumObject.repeated_integer_enum = enumArray;
      expect(enumObject.repeated_integer_enum.length).assertEqual(enumArray.length);
      for (let i = 0; i < enumObject.repeated_integer_enum.length; i++) {
        expect(enumObject.repeated_integer_enum[i]).assertEqual(enumArray[i]);
      }
      try {
        enumArray = [1, 3];
        enumObject.repeated_integer_enum = enumArray;
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('invalid enum code');
      }

      enumObject.inner_enum_ = 3;
      expect(enumObject.inner_enum_).assertEqual(3);
      try {
        enumObject.inner_enum_ = 5;
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('invalid enum code');
      }

      let enumObject1 = new enum_test_pb2();
      enumObject1.required_integer_enum = 2;
      expect(enumObject1.required_integer_enum).assertEqual(2);
      try {
        enumObject1.required_integer_enum = 3;
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('invalid enum code');
      }
    });

    it('toObjectTest', 0, () => {
      let enumObject: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3 =
        new defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.toObject(enumObject);
      expect(object['singular_integer_enum']).assertEqual(0);
      expect(object['optional_integer_enum']).assertEqual(undefined);
      expect(object['repeated_integer_enum'].length).assertEqual(0);
      expect(object['inner_enum_']).assertEqual(0);

      enumObject.singular_integer_enum = 2;
      enumObject.optional_integer_enum = 1;
      let enumArray = [1, 2];
      enumObject.repeated_integer_enum = enumArray;
      enumObject.inner_enum_ = 3;

      object = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.toObject(enumObject);
      expect(object['singular_integer_enum']).assertEqual(2);
      expect(object['optional_integer_enum']).assertEqual(1);
      expect(object['repeated_integer_enum'].length).assertEqual(enumArray.length);
      for (let i = 0; i < object['repeated_integer_enum'].length; i++) {
        expect(object['repeated_integer_enum'][i]).assertEqual(enumArray[i]);
      }
      expect(object['inner_enum_']).assertEqual(3);

      let enumObject1 = new enum_test_pb2();
      let object1: Record<string, ESObject> = enum_test_pb2.toObject(enumObject1);
      expect(object1['required_integer_enum']).assertEqual(0);

      enumObject1.required_integer_enum = 2;

      object1 = enum_test_pb2.toObject(enumObject1);
      expect(object1['required_integer_enum']).assertEqual(2);
    });

    it('fromObjectTest', 0, () => {
      let enumObject: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3 =
        new defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3();
      let object: Record<string, ESObject> =
        defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.toObject(enumObject);

      let enumObject1: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3 =
        defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(object);
      expect(enumObject1.singular_integer_enum).assertEqual(0);
      expect(enumObject1.optional_integer_enum).assertEqual(0);
      expect(enumObject1.repeated_integer_enum!.length).assertEqual(0);
      expect(enumObject1.inner_enum_).assertEqual(0);

      expect(enumObject1.hasOptionalIntegerEnum()).assertEqual(false);

      object['singular_integer_enum'] = 2;
      object['optional_integer_enum'] = 1;
      let enumArray = [1, 2];
      object['repeated_integer_enum'] = enumArray;
      object['inner_enum_'] = 0;

      enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(object);
      expect(enumObject1.singular_integer_enum).assertEqual(2);
      expect(enumObject1.optional_integer_enum).assertEqual(1);
      expect(enumObject1.repeated_integer_enum.length).assertEqual(enumArray.length);
      for (let i = 0; i < enumObject1.repeated_integer_enum.length; i++) {
        expect(enumObject1.repeated_integer_enum[i]).assertEqual(enumArray[i]);
      }
      expect(enumObject1.inner_enum_).assertEqual(0);

      expect(enumObject1.hasOptionalIntegerEnum()).assertEqual(true);

      let errObject: Record<string, ESObject>;
      let fieldName: string = '';

      errObject = {};
      fieldName = 'singular_integer_enum';
      errObject[fieldName] = '123';
      try {
        enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb3.' + fieldName + ': valid enum code expected');
      }

      errObject[fieldName] = 4;
      try {
        enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb3.' + fieldName + ': valid enum code expected');
      }

      errObject = {};
      fieldName = 'optional_integer_enum';
      errObject[fieldName] = '123';
      try {
        enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb3.' + fieldName + ': valid enum code expected');
      }

      errObject[fieldName] = 4;
      try {
        enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.' + fieldName +
            ': valid enum code expected');
      }

      errObject = {};
      fieldName = 'repeated_integer_enum';
      errObject[fieldName] = '123';
      try {
        enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb3.' + fieldName + ': Array expected');
      }

      errObject = {};
      let errorEnumArray = ['111', '222'];
      fieldName = 'repeated_integer_enum';
      errObject[fieldName] = errorEnumArray;
      try {
        enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb3.' + fieldName + ': array element valid enum code expected');
      }

      let errorEnumArray1 = [4, 5];
      fieldName = 'repeated_integer_enum';
      errObject[fieldName] = errorEnumArray1;
      try {
        enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb3.' + fieldName + ': array element valid enum code expected');
      }

      errObject = {};
      fieldName = 'inner_enum_';
      errObject[fieldName] = '123';
      try {
        enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb3.' + fieldName + ': valid enum code expected');
      }

      errObject[fieldName] = 5;
      try {
        enumObject1 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb3.' + fieldName + ': valid enum code expected');
      }

      let enumObject2 = new enum_test_pb2();
      let object1: Record<string, ESObject> = enum_test_pb2.toObject(enumObject2);

      let enumObject3 = enum_test_pb2.fromObject(object1);
      expect(enumObject3.required_integer_enum).assertEqual(0);

      object1['required_integer_enum'] = 2;

      enumObject3 = enum_test_pb2.fromObject(object1);
      expect(enumObject3.required_integer_enum).assertEqual(2);

      errObject = {};
      fieldName = 'required_integer_enum';
      errObject[fieldName] = '123';
      try {
        enumObject3 = enum_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb2.' + fieldName + ': valid enum code expected');
      }

      errObject[fieldName] = 4;
      try {
        enumObject3 = enum_test_pb2.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('enum_test_pb2.' + fieldName + ': valid enum code expected');
      }
    });

    it('verifyTest', 0, () => {
      let enumObject: defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3 =
        new defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3();
      let res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.verify(enumObject);
      expect(res).assertEqual(null);

      let plainObject = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.toObject(enumObject);
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.verify(plainObject);
      expect(res).assertEqual(null);

      let fieldName: string = '';

      plainObject = {};
      fieldName = 'singular_integer_enum';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.verify(plainObject);
      expect(res).assertEqual('enum_test_pb3.' + fieldName + ': valid enum code expected');

      plainObject = {};
      fieldName = 'optional_integer_enum';
      plainObject[fieldName] = 111;
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.verify(plainObject);
      expect(res).assertEqual('enum_test_pb3.' + fieldName + ': valid enum code expected');

      plainObject = {};
      fieldName = 'repeated_integer_enum';
      plainObject[fieldName] = '111';
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.verify(plainObject);
      expect(res).assertEqual('enum_test_pb3.' + fieldName + ': Array expected');

      let errorEnumArray = ['123', '333'];
      plainObject[fieldName] = errorEnumArray;
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.verify(plainObject);
      expect(res).assertEqual('enum_test_pb3.' + fieldName + ': array element valid enum code expected');

      let errorEnumArray1 = [1, 5];
      plainObject[fieldName] = errorEnumArray1;
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.verify(plainObject);
      expect(res).assertEqual('enum_test_pb3.' + fieldName + ': array element valid enum code expected');

      plainObject = {};
      fieldName = 'inner_enum_';
      plainObject[fieldName] = 1111;
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.verify(plainObject);
      expect(res).assertEqual('enum_test_pb3.' + fieldName + ': valid enum code expected');

      let enumObject1 = new enum_test_pb2();
      res = enum_test_pb2.verify(enumObject1);
      expect(res).assertEqual(null);

      plainObject = enum_test_pb2.toObject(enumObject1);
      res = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.verify(plainObject);
      expect(res).assertEqual(null);

      plainObject = {};
      fieldName = 'required_integer_enum';
      res = enum_test_pb2.verify(plainObject);
      expect(res).assertEqual('enum_test_pb2.' + fieldName + ': missing required field');

      plainObject[fieldName] = 111;
      res = enum_test_pb2.verify(plainObject);
      expect(res).assertEqual('enum_test_pb2.' + fieldName + ': valid enum code expected');
    });
  });
}