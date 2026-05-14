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
import { defaultPatternAndNoSendable_simple_test_pb3 } from '@hadss/turbotransprotobufcommon';
import { GetSimpleTestPb3EncodeRes, GetSimpleTestPb3DecodeRes } from 'libturbotransprotobuftest.so';

const arkts_simple_test_pb3 = defaultPatternAndNoSendable_simple_test_pb3.simple_test_pb3;

function getHexString(data: Uint8Array): string {
  let hexOutput = '';
  for (let i = 0; i < data.length; i++) {
    hexOutput += data[i].toString(16).padStart(2, '0') + ' ';
    if ((i + 1) % 16 === 0) {
      hexOutput += '\n';
    }
  }
  return hexOutput;
}

function getDecimalString(data: Uint8Array): string {
  return "" + Array.from(data).join;
}

function validateUint8Array(data: Uint8Array): number {
  const checksum = data.reduce((sum, byte) => sum + byte, 0);
  return checksum;
}

export default function BinaryFileProtobufTest() {
  describe('CppSimpleTestPb3ProtobufTest', () => {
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
    it('SimplePb3ReadBinaryAndDeserializeTest', 0, () => {

      // 步骤1：C++序列化二进制

      let fileData: ArrayBuffer = GetSimpleTestPb3EncodeRes();

      // 步骤2：反序列化
      let deserializedSimple = new defaultPatternAndNoSendable_simple_test_pb3.simple_test_pb3();

      try {
        const object = arkts_simple_test_pb3.decode(fileData);
        if (object !== undefined) {
          deserializedSimple = object;
        } else {
          throw Error("Error: simple decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // 步骤3：C++反序列化
      const jsonRet = GetSimpleTestPb3DecodeRes(fileData);
      let expectedSimple: ESObject = JSON.parse(jsonRet);

      // 步骤4：比较反序列化结果与预期值
      console.log('=== 开始数据比较 ===');

      // 1. 比较 int32 类型字段
      console.log('开始比较 int32 类型字段...');
      expect(deserializedSimple.singular_int32).assertEqual(expectedSimple['singular_int32']);
      expect(deserializedSimple.optional_int32).assertEqual(expectedSimple['optional_int32']);

      const deserializedRepeatedInt32 = deserializedSimple.repeated_int32 as number[];
      const expectedRepeatedInt32 = expectedSimple['repeated_int32'] as number[];
      expect(deserializedRepeatedInt32.length).assertEqual(expectedRepeatedInt32.length);
      for (let i = 0; i < deserializedRepeatedInt32.length; i++) {
        expect(deserializedRepeatedInt32[i]).assertEqual(expectedRepeatedInt32[i]);
      }

      // 2. 比较 int64 类型字段
      console.log('开始比较 int64 类型字段...');

      if (typeof deserializedSimple.singular_int64 === 'number') {
        expect(deserializedSimple.singular_int64.toString()).assertEqual(expectedSimple['singular_int64'].toString());
      } else if (typeof deserializedSimple.singular_int64 === 'bigint') {
        expect(deserializedSimple.singular_int64.toString()).assertEqual(expectedSimple['singular_int64'].toString());
      }
      if (typeof deserializedSimple.optional_int64 === 'number') {
        expect(deserializedSimple.optional_int64.toString()).assertEqual(expectedSimple['optional_int64'].toString());
      } else if (typeof deserializedSimple.optional_int64 === 'bigint') {
        expect(deserializedSimple.optional_int64.toString()).assertEqual(expectedSimple['optional_int64'].toString());
      }
      const deserializedRepeatedInt64 = deserializedSimple.repeated_int64 as (number | bigint)[];
      const expectedRepeatedInt64 = expectedSimple['repeated_int64'] as (number | bigint)[];
      expect(deserializedRepeatedInt64.length).assertEqual(expectedRepeatedInt64.length);
      for (let i = 0; i < deserializedRepeatedInt64.length; i++) {
        expect(deserializedRepeatedInt64[i].toString()).assertEqual(expectedRepeatedInt64[i].toString());
      }

      // 3. 比较 uint32 类型字段
      console.log('开始比较 uint32 类型字段...');
      expect(deserializedSimple.singular_uint32).assertEqual(expectedSimple['singular_uint32']);
      expect(deserializedSimple.optional_uint32).assertEqual(expectedSimple['optional_uint32']);

      const deserializedRepeatedUint32 = deserializedSimple.repeated_uint32 as number[];
      const expectedRepeatedUint32 = expectedSimple['repeated_uint32'] as number[];
      expect(deserializedRepeatedUint32.length).assertEqual(expectedRepeatedUint32.length);
      for (let i = 0; i < deserializedRepeatedUint32.length; i++) {
        expect(deserializedRepeatedUint32[i]).assertEqual(expectedRepeatedUint32[i]);
      }

      // 4. 比较 uint64 类型字段
      console.log('开始比较 uint64 类型字段...');
      if (typeof deserializedSimple.singular_uint64 === 'number') {
        expect(deserializedSimple.singular_uint64.toString()).assertEqual(expectedSimple['singular_uint64'].toString());
      } else if (typeof deserializedSimple.singular_uint64 === 'bigint') {
        expect(deserializedSimple.singular_uint64.toString()).assertEqual(expectedSimple['singular_uint64'].toString());
      }

      if (typeof deserializedSimple.optional_uint64 === 'number') {
        expect(deserializedSimple.optional_uint64.toString()).assertEqual(expectedSimple['optional_uint64'].toString());
      } else if (typeof deserializedSimple.optional_uint64 === 'bigint') {
        expect(deserializedSimple.optional_uint64.toString()).assertEqual(expectedSimple['optional_uint64'].toString());
      }

      const deserializedRepeatedUint64 = deserializedSimple.repeated_uint64 as (number | bigint)[];
      const expectedRepeatedUint64 = expectedSimple['repeated_uint64'] as (number | bigint)[];
      expect(deserializedRepeatedUint64.length).assertEqual(expectedRepeatedUint64.length);
      for (let i = 0; i < deserializedRepeatedUint64.length; i++) {
        expect(deserializedRepeatedUint64[i].toString()).assertEqual(expectedRepeatedUint64[i].toString());
      }

      // 5. 比较 sint32 类型字段
      console.log('开始比较 sint32 类型字段...');
      expect(deserializedSimple.singular_sint32).assertEqual(expectedSimple['singular_sint32']);
      expect(deserializedSimple.optional_sint32).assertEqual(expectedSimple['optional_sint32']);

      const deserializedRepeatedSint32 = deserializedSimple.repeated_sint32 as number[];
      const expectedRepeatedSint32 = expectedSimple['repeated_sint32'] as number[];
      expect(deserializedRepeatedSint32.length).assertEqual(expectedRepeatedSint32.length);
      for (let i = 0; i < deserializedRepeatedSint32.length; i++) {
        expect(deserializedRepeatedSint32[i]).assertEqual(expectedRepeatedSint32[i]);
      }

      // 6. 比较 sint64 类型字段
      console.log('开始比较 sint64 类型字段...');
      if (typeof deserializedSimple.singular_sint64 === 'number') {
        expect(deserializedSimple.singular_sint64.toString()).assertEqual(expectedSimple['singular_sint64'].toString());
      } else if (typeof deserializedSimple.singular_sint64 === 'bigint') {
        expect(deserializedSimple.singular_sint64.toString()).assertEqual(expectedSimple['singular_sint64'].toString());
      }

      if (typeof deserializedSimple.optional_sint64 === 'number') {
        expect(deserializedSimple.optional_sint64.toString()).assertEqual(expectedSimple['optional_sint64'].toString());
      } else if (typeof deserializedSimple.optional_sint64 === 'bigint') {
        expect(deserializedSimple.optional_sint64.toString()).assertEqual(expectedSimple['optional_sint64'].toString());
      }

      const deserializedRepeatedSint64 = deserializedSimple.repeated_sint64 as (number | bigint)[];
      const expectedRepeatedSint64 = expectedSimple['repeated_sint64'] as (number | bigint)[];
      expect(deserializedRepeatedSint64.length).assertEqual(expectedRepeatedSint64.length);
      for (let i = 0; i < deserializedRepeatedSint64.length; i++) {
        expect(deserializedRepeatedSint64[i].toString()).assertEqual(expectedRepeatedSint64[i].toString());
      }

      // 7. 比较 fixed32 类型字段
      console.log('开始比较 fixed32 类型字段...');
      expect(deserializedSimple.singular_fixed32).assertEqual(expectedSimple['singular_fixed32']);
      expect(deserializedSimple.optional_fixed32).assertEqual(expectedSimple['optional_fixed32']);

      const deserializedRepeatedFixed32 = deserializedSimple.repeated_fixed32 as number[];
      const expectedRepeatedFixed32 = expectedSimple['repeated_fixed32'] as number[];
      expect(deserializedRepeatedFixed32.length).assertEqual(expectedRepeatedFixed32.length);
      for (let i = 0; i < deserializedRepeatedFixed32.length; i++) {
        expect(deserializedRepeatedFixed32[i]).assertEqual(expectedRepeatedFixed32[i]);
      }

      // 8. 比较 fixed64 类型字段
      console.log('开始比较 fixed64 类型字段...');
      if (typeof deserializedSimple.singular_fixed64 === 'number') {
        expect(deserializedSimple.singular_fixed64.toString())
          .assertEqual(expectedSimple['singular_fixed64'].toString());
      } else if (typeof deserializedSimple.singular_fixed64 === 'bigint') {
        expect(deserializedSimple.singular_fixed64.toString())
          .assertEqual(expectedSimple['singular_fixed64'].toString());
      }

      if (typeof deserializedSimple.optional_fixed64 === 'number') {
        expect(deserializedSimple.optional_fixed64.toString())
          .assertEqual(expectedSimple['optional_fixed64'].toString());
      } else if (typeof deserializedSimple.optional_fixed64 === 'bigint') {
        expect(deserializedSimple.optional_fixed64.toString())
          .assertEqual(expectedSimple['optional_fixed64'].toString());
      }

      const deserializedRepeatedFixed64 = deserializedSimple.repeated_fixed64 as (number | bigint)[];
      const expectedRepeatedFixed64 = expectedSimple['repeated_fixed64'] as (number | bigint)[];
      expect(deserializedRepeatedFixed64.length).assertEqual(expectedRepeatedFixed64.length);
      for (let i = 0; i < deserializedRepeatedFixed64.length; i++) {
        expect(deserializedRepeatedFixed64[i].toString()).assertEqual(expectedRepeatedFixed64[i].toString());
      }

      // 9. 比较 sfixed32 类型字段
      console.log('开始比较 sfixed32 类型字段...');
      expect(deserializedSimple.singular_sfixed32).assertEqual(expectedSimple['singular_sfixed32']);
      expect(deserializedSimple.optional_sfixed32).assertEqual(expectedSimple['optional_sfixed32']);

      const deserializedRepeatedSfixed32 = deserializedSimple.repeated_sfixed32 as number[];
      const expectedRepeatedSfixed32 = expectedSimple['repeated_sfixed32'] as number[];
      expect(deserializedRepeatedSfixed32.length).assertEqual(expectedRepeatedSfixed32.length);
      for (let i = 0; i < deserializedRepeatedSfixed32.length; i++) {
        expect(deserializedRepeatedSfixed32[i]).assertEqual(expectedRepeatedSfixed32[i]);
      }

      // 10. 比较 sfixed64 类型字段
      console.log('开始比较 sfixed64 类型字段...');
      if (typeof deserializedSimple.singular_sfixed64 === 'number') {
        expect(deserializedSimple.singular_sfixed64.toString())
          .assertEqual(expectedSimple['singular_sfixed64'].toString());
      } else if (typeof deserializedSimple.singular_sfixed64 === 'bigint') {
        expect(deserializedSimple.singular_sfixed64.toString())
          .assertEqual(expectedSimple['singular_sfixed64'].toString());
      }

      if (typeof deserializedSimple.optional_sfixed64 === 'number') {
        expect(deserializedSimple.optional_sfixed64.toString())
          .assertEqual(expectedSimple['optional_sfixed64'].toString());
      } else if (typeof deserializedSimple.optional_sfixed64 === 'bigint') {
        expect(deserializedSimple.optional_sfixed64.toString())
          .assertEqual(expectedSimple['optional_sfixed64'].toString());
      }

      const deserializedRepeatedSfixed64 = deserializedSimple.repeated_sfixed64 as (number | bigint)[];
      const expectedRepeatedSfixed64 = expectedSimple['repeated_sfixed64'] as (number | bigint)[];
      expect(deserializedRepeatedSfixed64.length).assertEqual(expectedRepeatedSfixed64.length);
      for (let i = 0; i < deserializedRepeatedSfixed64.length; i++) {
        expect(deserializedRepeatedSfixed64[i].toString()).assertEqual(expectedRepeatedSfixed64[i].toString());
      }

      // 11. 比较 float 类型字段
      console.log('开始比较 float 类型字段...');
      if (!deserializedSimple.singular_float) {
        expect(true).assertEqual(false);
      } else {
        expect(Math.abs((deserializedSimple.singular_float) - (expectedSimple['singular_float'])) < 0.0001)
          .assertEqual(true);
      }
      expect(Math.abs((deserializedSimple.optional_float) - (expectedSimple['optional_float'])) < 0.0001)
        .assertEqual(true);

      const deserializedRepeatedFloat = deserializedSimple.repeated_float as number[];
      const expectedRepeatedFloat = expectedSimple['repeated_float'] as number[];
      expect(deserializedRepeatedFloat.length).assertEqual(expectedRepeatedFloat.length);
      for (let i = 0; i < deserializedRepeatedFloat.length; i++) {
        expect(Math.abs(deserializedRepeatedFloat[i] - expectedRepeatedFloat[i]) < 0.0001).assertEqual(true);
      }

      // 12. 比较 double 类型字段
      console.log('开始比较 double 类型字段...');
      if (!deserializedSimple.singular_double) {
        expect(true).assertEqual(false);
      } else {
        expect(Math.abs((deserializedSimple.singular_double) - (expectedSimple['singular_double'])) < 0.000001)
          .assertEqual(true);
      }
      expect(Math.abs((deserializedSimple.optional_double) - (expectedSimple['optional_double'])) < 0.000001)
        .assertEqual(true);

      const deserializedRepeatedDouble = deserializedSimple.repeated_double as number[];
      const expectedRepeatedDouble = expectedSimple['repeated_double'] as number[];
      expect(deserializedRepeatedDouble.length).assertEqual(expectedRepeatedDouble.length);
      for (let i = 0; i < deserializedRepeatedDouble.length; i++) {
        expect(Math.abs(deserializedRepeatedDouble[i] - expectedRepeatedDouble[i]) < 0.000001).assertEqual(true);
      }

      // 13. 比较 bool 类型字段
      console.log('开始比较 bool 类型字段...');
      expect(deserializedSimple.singular_bool as boolean).assertEqual(expectedSimple['singular_bool'] as boolean);
      expect(deserializedSimple.optional_bool as boolean).assertEqual(expectedSimple['optional_bool'] as boolean);

      const deserializedRepeatedBool = deserializedSimple.repeated_bool as boolean[];
      const expectedRepeatedBool = expectedSimple['repeated_bool'] as boolean[];
      expect(deserializedRepeatedBool.length).assertEqual(expectedRepeatedBool.length);
      for (let i = 0; i < deserializedRepeatedBool.length; i++) {
        expect(deserializedRepeatedBool[i]).assertEqual(expectedRepeatedBool[i]);
      }

      // 14. 比较 string 类型字段
      console.log('开始比较 string 类型字段...');
      expect(deserializedSimple.singular_string as string).assertEqual(expectedSimple['singular_string'] as string);
      expect(deserializedSimple.optional_string as string).assertEqual(expectedSimple['optional_string'] as string);

      const deserializedRepeatedString = deserializedSimple.repeated_string as string[];
      const expectedRepeatedString = expectedSimple['repeated_string'] as string[];
      expect(deserializedRepeatedString.length).assertEqual(expectedRepeatedString.length);
      for (let i = 0; i < deserializedRepeatedString.length; i++) {
        expect(deserializedRepeatedString[i]).assertEqual(expectedRepeatedString[i]);
      }


      console.log('所有字段比较通过！反序列化数据与原数据一致');
    });

    // 功能2：根据给定数据进行序列化到二进制文件
    it('SimplePb3SerializeToBinaryTest', 0, () => {

      // C++序列化
      let cppSerializedData = GetSimpleTestPb3EncodeRes();

      // arkts序列化
      let arktsSimple = new arkts_simple_test_pb3();
      arktsSimple.singular_int32 = 1;
      arktsSimple.optional_int32 = 2;
      arktsSimple.repeated_int32 = [3, 2147483647];

      arktsSimple.singular_int64 = 4n;
      arktsSimple.optional_int64 = 5n;
      arktsSimple.repeated_int64 = [6n, 9007199254740991n];

      arktsSimple.singular_uint32 = 7;
      arktsSimple.optional_uint32 = 8;
      arktsSimple.repeated_uint32 = [9, 4294967295];

      arktsSimple.singular_uint64 = 10n;
      arktsSimple.optional_uint64 = 100n;
      arktsSimple.repeated_uint64 = [200n, 9007199254740991n];

      arktsSimple.singular_sint32 = 300;
      arktsSimple.optional_sint32 = 400;
      arktsSimple.repeated_sint32 = [500, 2147483647];

      arktsSimple.singular_sint64 = 600n;
      arktsSimple.optional_sint64 = 700n;
      arktsSimple.repeated_sint64 = [800n, 9007199254740991n];

      arktsSimple.singular_fixed32 = 900;
      arktsSimple.optional_fixed32 = 1000;
      arktsSimple.repeated_fixed32 = [1024];

      arktsSimple.singular_fixed64 = 1n;
      arktsSimple.optional_fixed64 = 2n;
      arktsSimple.repeated_fixed64 = [3n];

      arktsSimple.singular_sfixed32 = 4;
      arktsSimple.optional_sfixed32 = 5;
      arktsSimple.repeated_sfixed32 = [6];

      arktsSimple.singular_sfixed64 = 7n;
      arktsSimple.optional_sfixed64 = 8n;
      arktsSimple.repeated_sfixed64 = [9n];

      arktsSimple.singular_float = 10;
      arktsSimple.optional_float = 100;
      arktsSimple.repeated_float = [200, 3.141592];

      arktsSimple.singular_double = 300;
      arktsSimple.optional_double = 400;
      arktsSimple.repeated_double = [500, 2.718281];

      arktsSimple.singular_bool = true;
      arktsSimple.optional_bool = true;
      arktsSimple.repeated_bool = [true, false];

      arktsSimple.singular_string = "40";
      arktsSimple.optional_string = "41";
      arktsSimple.repeated_string = ["42", "hello"];

      arktsSimple.singular_bytes = new Uint8Array([0x34, 0x33]); // "43"
      arktsSimple.optional_bytes = new Uint8Array([0x34, 0x34]); // "44"
      arktsSimple.repeated_bytes = [
        new Uint8Array([0x34, 0x35]), // "45"
        new Uint8Array([0x65, 0x66, 0x67])// "efg"
      ];

      console.log('测试数据创建完成');

      let arktsSerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        const data = arkts_simple_test_pb3.encode(arktsSimple);
        if (data !== undefined) {
          arktsSerializedData = data;
        } else {
          throw Error("Error: simple encode return undefined");
        }
        console.log(`序列化成功，数据长度: ${arktsSerializedData.byteLength} 字节`);
      } catch (error) {
        console.error('序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // 比较16进制
      expect(getHexString(new Uint8Array(cppSerializedData)))
        .assertEqual(getHexString(new Uint8Array(arktsSerializedData)));

      // 比较10进制
      expect(getDecimalString(new Uint8Array(cppSerializedData)))
        .assertEqual(getDecimalString(new Uint8Array(arktsSerializedData)));

      // 比较校验和
      expect(validateUint8Array(new Uint8Array(cppSerializedData)))
        .assertEqual(validateUint8Array(new Uint8Array(arktsSerializedData)));

    });
  });
}