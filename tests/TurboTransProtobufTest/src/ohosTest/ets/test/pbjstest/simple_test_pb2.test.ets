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
import { defaultPatternAndNoSendable_simple_test_pb2 } from '@hadss/turbotransprotobufcommon';
import { pbjs } from '@hadss/turbotransprotobufcommon';

const arkts_simple_test_pb2 = defaultPatternAndNoSendable_simple_test_pb2.simple_test_pb2;
const pbjs_simple_test_pb2 = pbjs.simple_test_pb2;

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
  describe('SimpleTestPb2ProtobufTest', () => {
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

    // 功能1：读取二进制文件并反序列化，然后比较是否正确
    it('SimplePb2ReadBinaryAndDeserializeTest', 0, () => {

      // 步骤1：pbjs序列化二进制
      let expectedSimple = new pbjs_simple_test_pb2();
      expectedSimple.singularInt32 = 1;
      expectedSimple.optionalInt32 = 2;
      expectedSimple.repeatedInt32 = [3, 2147483647];

      expectedSimple.singularInt64 = 4;
      expectedSimple.optionalInt64 = 5;
      expectedSimple.repeatedInt64 = [6, 9007199254740991];

      expectedSimple.singularUint32 = 7;
      expectedSimple.optionalUint32 = 8;
      expectedSimple.repeatedUint32 = [9, 4294967295];

      expectedSimple.singularUint64 = 10;
      expectedSimple.optionalUint64 = 11;
      expectedSimple.repeatedUint64 = [12, 9007199254740991];

      expectedSimple.singularSint32 = 13;
      expectedSimple.optionalSint32 = 14;
      expectedSimple.repeatedSint32 = [15, 2147483647];

      expectedSimple.singularSint64 = 16;
      expectedSimple.optionalSint64 = 17;
      expectedSimple.repeatedSint64 = [18, 9007199254740991];

      expectedSimple.singularFixed32 = 19;
      expectedSimple.optionalFixed32 = 20;
      expectedSimple.repeatedFixed32 = [21];

      expectedSimple.singularFixed64 = 22;
      expectedSimple.optionalFixed64 = 23;
      expectedSimple.repeatedFixed64 = [24];

      expectedSimple.singularSfixed32 = 25;
      expectedSimple.optionalSfixed32 = 26;
      expectedSimple.repeatedSfixed32 = [27];

      expectedSimple.singularSfixed64 = 28;
      expectedSimple.optionalSfixed64 = 29;
      expectedSimple.repeatedSfixed64 = [30];

      expectedSimple.singularFloat = 31;
      expectedSimple.optionalFloat = 32;
      expectedSimple.repeatedFloat = [33, 3.141592];

      expectedSimple.singularDouble = 34;
      expectedSimple.optionalDouble = 35;
      expectedSimple.repeatedDouble = [36, 2.718281];

      expectedSimple.singularBool = true;
      expectedSimple.optionalBool = true;
      expectedSimple.repeatedBool = [true, false];

      expectedSimple.singularString = "40";
      expectedSimple.optionalString = "41";
      expectedSimple.repeatedString = ["42", "hello"];

      expectedSimple.singularBytes = new Uint8Array([0x34, 0x33]); // "43"
      expectedSimple.optionalBytes = new Uint8Array([0x34, 0x34]); // "44"
      expectedSimple.repeatedBytes = [
        new Uint8Array([0x34, 0x35]), // "45"
        new Uint8Array([0x65, 0x66, 0x67]) // "efg"
      ];

      let fileData: Uint8Array = pbjs_simple_test_pb2.encode(expectedSimple).finish();

      // 步骤2：反序列化
      let deserializedSimple = new arkts_simple_test_pb2();

      try {
        const object = arkts_simple_test_pb2.decode(fileData.buffer as ArrayBuffer);
        if(object !== undefined){
          deserializedSimple = object;
        } else {
          throw Error("Error: simple decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // 步骤4：比较反序列化结果与预期值
      console.log('=== 开始数据比较 ===');

      // 1. 比较 int32 类型字段
      console.log('开始比较 int32 类型字段...');
      expect(deserializedSimple.singular_int32 as number).assertEqual(expectedSimple.singularInt32 as number);
      expect(deserializedSimple.optional_int32 as number).assertEqual(expectedSimple.optionalInt32 as number);

      const deserializedRepeatedInt32 = deserializedSimple.repeated_int32 as number[];
      const expectedRepeatedInt32 = expectedSimple.repeatedInt32 as number[];
      expect(deserializedRepeatedInt32.length).assertEqual(expectedRepeatedInt32.length);
      for (let i = 0; i < deserializedRepeatedInt32.length; i++) {
        expect(deserializedRepeatedInt32[i]).assertEqual(expectedRepeatedInt32[i]);
      }

      // 2. 比较 int64 类型字段
      console.log('开始比较 int64 类型字段...');
      expect(deserializedSimple.singular_int64 as number).assertEqual(BigInt(expectedSimple.singularInt64 as number));
      expect(deserializedSimple.optional_int64 as number).assertEqual(BigInt(expectedSimple.optionalInt64 as number));

      const deserializedRepeatedInt64 = deserializedSimple.repeated_int64 as number[];
      const expectedRepeatedInt64 = expectedSimple.repeatedInt64 as number[];
      expect(deserializedRepeatedInt64.length).assertEqual(expectedRepeatedInt64.length);
      for (let i = 0; i < deserializedRepeatedInt64.length; i++) {
        expect(deserializedRepeatedInt64[i]).assertEqual(BigInt(expectedRepeatedInt64[i]));
      }

      // 3. 比较 uint32 类型字段
      console.log('开始比较 uint32 类型字段...');
      expect(deserializedSimple.singular_uint32 as number).assertEqual(expectedSimple.singularUint32 as number);
      expect(deserializedSimple.optional_uint32 as number).assertEqual(expectedSimple.optionalUint32 as number);

      const deserializedRepeatedUint32 = deserializedSimple.repeated_uint32 as number[];
      const expectedRepeatedUint32 = expectedSimple.repeatedUint32 as number[];
      expect(deserializedRepeatedUint32.length).assertEqual(expectedRepeatedUint32.length);
      for (let i = 0; i < deserializedRepeatedUint32.length; i++) {
        expect(deserializedRepeatedUint32[i]).assertEqual(expectedRepeatedUint32[i]);
      }

      // 4. 比较 uint64 类型字段
      console.log('开始比较 uint64 类型字段...');
      expect(deserializedSimple.singular_uint64 as number).assertEqual(BigInt(expectedSimple.singularUint64 as number));
      expect(deserializedSimple.optional_uint64 as number).assertEqual(BigInt(expectedSimple.optionalUint64 as number));

      const deserializedRepeatedUint64 = deserializedSimple.repeated_uint64 as number[];
      const expectedRepeatedUint64 = expectedSimple.repeatedUint64 as number[];
      expect(deserializedRepeatedUint64.length).assertEqual(expectedRepeatedUint64.length);
      for (let i = 0; i < deserializedRepeatedUint64.length; i++) {
        expect(deserializedRepeatedUint64[i]).assertEqual(BigInt(expectedRepeatedUint64[i]));
      }

      // 5. 比较 sint32 类型字段
      console.log('开始比较 sint32 类型字段...');
      expect(deserializedSimple.singular_sint32 as number).assertEqual(expectedSimple.singularSint32 as number);
      expect(deserializedSimple.optional_sint32 as number).assertEqual(expectedSimple.optionalSint32 as number);

      const deserializedRepeatedSint32 = deserializedSimple.repeated_sint32 as number[];
      const expectedRepeatedSint32 = expectedSimple.repeatedSint32 as number[];
      expect(deserializedRepeatedSint32.length).assertEqual(expectedRepeatedSint32.length);
      for (let i = 0; i < deserializedRepeatedSint32.length; i++) {
        expect(deserializedRepeatedSint32[i]).assertEqual(expectedRepeatedSint32[i]);
      }

      // 6. 比较 sint64 类型字段
      console.log('开始比较 sint64 类型字段...');
      expect(deserializedSimple.singular_sint64 as number).assertEqual(BigInt(expectedSimple.singularSint64 as number));
      expect(deserializedSimple.optional_sint64 as number).assertEqual(BigInt(expectedSimple.optionalSint64 as number));

      const deserializedRepeatedSint64 = deserializedSimple.repeated_sint64 as number[];
      const expectedRepeatedSint64 = expectedSimple.repeatedSint64 as number[];
      expect(deserializedRepeatedSint64.length).assertEqual(expectedRepeatedSint64.length);
      for (let i = 0; i < deserializedRepeatedSint64.length; i++) {
        expect(deserializedRepeatedSint64[i]).assertEqual(BigInt(expectedRepeatedSint64[i]));
      }

      // 7. 比较 fixed32 类型字段
      console.log('开始比较 fixed32 类型字段...');
      expect(deserializedSimple.singular_fixed32 as number).assertEqual(expectedSimple.singularFixed32 as number);
      expect(deserializedSimple.optional_fixed32 as number).assertEqual(expectedSimple.optionalFixed32 as number);

      const deserializedRepeatedFixed32 = deserializedSimple.repeated_fixed32 as number[];
      const expectedRepeatedFixed32 = expectedSimple.repeatedFixed32 as number[];
      expect(deserializedRepeatedFixed32.length).assertEqual(expectedRepeatedFixed32.length);
      for (let i = 0; i < deserializedRepeatedFixed32.length; i++) {
        expect(deserializedRepeatedFixed32[i]).assertEqual(expectedRepeatedFixed32[i]);
      }

      // 8. 比较 fixed64 类型字段
      console.log('开始比较 fixed64 类型字段...');
      expect(deserializedSimple.singular_fixed64 as number).assertEqual(BigInt(expectedSimple.singularFixed64 as number));
      expect(deserializedSimple.optional_fixed64 as number).assertEqual(BigInt(expectedSimple.optionalFixed64 as number));

      const deserializedRepeatedFixed64 = deserializedSimple.repeated_fixed64 as number[];
      const expectedRepeatedFixed64 = expectedSimple.repeatedFixed64 as number[];
      expect(deserializedRepeatedFixed64.length).assertEqual(expectedRepeatedFixed64.length);
      for (let i = 0; i < deserializedRepeatedFixed64.length; i++) {
        expect(deserializedRepeatedFixed64[i]).assertEqual(BigInt(expectedRepeatedFixed64[i]));
      }

      // 9. 比较 sfixed32 类型字段
      console.log('开始比较 sfixed32 类型字段...');
      expect(deserializedSimple.singular_sfixed32 as number).assertEqual(expectedSimple.singularSfixed32 as number);
      expect(deserializedSimple.optional_sfixed32 as number).assertEqual(expectedSimple.optionalSfixed32 as number);

      const deserializedRepeatedSfixed32 = deserializedSimple.repeated_sfixed32 as number[];
      const expectedRepeatedSfixed32 = expectedSimple.repeatedSfixed32 as number[];
      expect(deserializedRepeatedSfixed32.length).assertEqual(expectedRepeatedSfixed32.length);
      for (let i = 0; i < deserializedRepeatedSfixed32.length; i++) {
        expect(deserializedRepeatedSfixed32[i]).assertEqual(expectedRepeatedSfixed32[i]);
      }

      // 10. 比较 sfixed64 类型字段
      console.log('开始比较 sfixed64 类型字段...');
      expect(deserializedSimple.singular_sfixed64 as number).assertEqual(BigInt(expectedSimple.singularSfixed64 as number));
      expect(deserializedSimple.optional_sfixed64 as number).assertEqual(BigInt(expectedSimple.optionalSfixed64 as number));

      const deserializedRepeatedSfixed64 = deserializedSimple.repeated_sfixed64 as number[];
      const expectedRepeatedSfixed64 = expectedSimple.repeatedSfixed64 as number[];
      expect(deserializedRepeatedSfixed64.length).assertEqual(expectedRepeatedSfixed64.length);
      for (let i = 0; i < deserializedRepeatedSfixed64.length; i++) {
        expect(deserializedRepeatedSfixed64[i]).assertEqual(BigInt(expectedRepeatedSfixed64[i]));
      }

      // 11. 比较 float 类型字段
      console.log('开始比较 float 类型字段...');
      expect(Math.abs((deserializedSimple.singular_float as number) - (expectedSimple.singularFloat as number)) < 0.0001).assertEqual(true);
      expect(Math.abs((deserializedSimple.optional_float as number) - (expectedSimple.optionalFloat as number)) < 0.0001).assertEqual(true);

      const deserializedRepeatedFloat = deserializedSimple.repeated_float as number[];
      const expectedRepeatedFloat = expectedSimple.repeatedFloat as number[];
      expect(deserializedRepeatedFloat.length).assertEqual(expectedRepeatedFloat.length);
      for (let i = 0; i < deserializedRepeatedFloat.length; i++) {
        expect(Math.abs(deserializedRepeatedFloat[i] - expectedRepeatedFloat[i]) < 0.0001).assertEqual(true);
      }

      // 12. 比较 double 类型字段
      console.log('开始比较 double 类型字段...');
      expect(Math.abs((deserializedSimple.singular_double as number) - (expectedSimple.singularDouble as number)) < 0.000001).assertEqual(true);
      expect(Math.abs((deserializedSimple.optional_double as number) - (expectedSimple.optionalDouble as number)) < 0.000001).assertEqual(true);

      const deserializedRepeatedDouble = deserializedSimple.repeated_double as number[];
      const expectedRepeatedDouble = expectedSimple.repeatedDouble as number[];
      expect(deserializedRepeatedDouble.length).assertEqual(expectedRepeatedDouble.length);
      for (let i = 0; i < deserializedRepeatedDouble.length; i++) {
        expect(Math.abs(deserializedRepeatedDouble[i] - expectedRepeatedDouble[i]) < 0.000001).assertEqual(true);
      }

      // 13. 比较 bool 类型字段
      console.log('开始比较 bool 类型字段...');
      expect(deserializedSimple.singular_bool as boolean).assertEqual(expectedSimple.singularBool as boolean);
      expect(deserializedSimple.optional_bool as boolean).assertEqual(expectedSimple.optionalBool as boolean);

      const deserializedRepeatedBool = deserializedSimple.repeated_bool as boolean[];
      const expectedRepeatedBool = expectedSimple.repeatedBool as boolean[];
      expect(deserializedRepeatedBool.length).assertEqual(expectedRepeatedBool.length);
      for (let i = 0; i < deserializedRepeatedBool.length; i++) {
        expect(deserializedRepeatedBool[i]).assertEqual(expectedRepeatedBool[i]);
      }

      // 14. 比较 string 类型字段
      console.log('开始比较 string 类型字段...');
      expect(deserializedSimple.singular_string as string).assertEqual(expectedSimple.singularString as string);
      expect(deserializedSimple.optional_string as string).assertEqual(expectedSimple.optionalString as string);

      const deserializedRepeatedString = deserializedSimple.repeated_string as string[];
      const expectedRepeatedString = expectedSimple.repeatedString as string[];
      expect(deserializedRepeatedString.length).assertEqual(expectedRepeatedString.length);
      for (let i = 0; i < deserializedRepeatedString.length; i++) {
        expect(deserializedRepeatedString[i]).assertEqual(expectedRepeatedString[i]);
      }

      // 15. 比较 bytes 类型字段
      console.log('开始比较 bytes 类型字段...');
      const deserializedSingularBytes = deserializedSimple.singular_bytes as Uint8Array;
      const expectedSingularBytes = expectedSimple.singularBytes as Uint8Array;
      expect(deserializedSingularBytes.length).assertEqual(expectedSingularBytes.length);
      for (let i = 0; i < deserializedSingularBytes.length; i++) {
        expect(deserializedSingularBytes[i]).assertEqual(expectedSingularBytes[i]);
      }

      const deserializedOptionalBytes = deserializedSimple.optional_bytes as Uint8Array;
      const expectedOptionalBytes = expectedSimple.optionalBytes as Uint8Array;
      expect(deserializedOptionalBytes.length).assertEqual(expectedOptionalBytes.length);
      for (let i = 0; i < deserializedOptionalBytes.length; i++) {
        expect(deserializedOptionalBytes[i]).assertEqual(expectedOptionalBytes[i]);
      }

      const deserializedRepeatedBytes = deserializedSimple.repeated_bytes as Uint8Array[];
      const expectedRepeatedBytes = expectedSimple.repeatedBytes as Uint8Array[];
      expect(deserializedRepeatedBytes.length).assertEqual(expectedRepeatedBytes.length);
      for (let i = 0; i < deserializedRepeatedBytes.length; i++) {
        expect(deserializedRepeatedBytes[i].length).assertEqual(expectedRepeatedBytes[i].length);
        for (let j = 0; j < deserializedRepeatedBytes[i].length; j++) {
          expect(deserializedRepeatedBytes[i][j]).assertEqual(expectedRepeatedBytes[i][j]);
        }
      }

      console.log('所有字段比较通过！反序列化数据与原数据一致');
    })

    // 功能2：根据给定数据进行序列化到二进制文件
    it('SimplePb2SerializeToBinaryTest', 0, () => {

      // pbjs序列化
      let pbjsSimple = new pbjs_simple_test_pb2();
      pbjsSimple.singularInt32 = 1;
      pbjsSimple.optionalInt32 = 2;
      pbjsSimple.repeatedInt32 = [3, 2147483647];

      pbjsSimple.singularInt64 = 4;
      pbjsSimple.optionalInt64 = 5;
      pbjsSimple.repeatedInt64 = [6, 9007199254740991];

      pbjsSimple.singularUint32 = 7;
      pbjsSimple.optionalUint32 = 8;
      pbjsSimple.repeatedUint32 = [9, 4294967295];

      pbjsSimple.singularUint64 = 10;
      pbjsSimple.optionalUint64 = 11;
      pbjsSimple.repeatedUint64 = [12, 9007199254740991];

      pbjsSimple.singularSint32 = 13;
      pbjsSimple.optionalSint32 = 14;
      pbjsSimple.repeatedSint32 = [15, 2147483647];

      pbjsSimple.singularSint64 = 16;
      pbjsSimple.optionalSint64 = 17;
      pbjsSimple.repeatedSint64 = [18, 9007199254740991];

      pbjsSimple.singularFixed32 = 19;
      pbjsSimple.optionalFixed32 = 20;
      pbjsSimple.repeatedFixed32 = [21];

      pbjsSimple.singularFixed64 = 22;
      pbjsSimple.optionalFixed64 = 23;
      pbjsSimple.repeatedFixed64 = [24];

      pbjsSimple.singularSfixed32 = 25;
      pbjsSimple.optionalSfixed32 = 26;
      pbjsSimple.repeatedSfixed32 = [27];

      pbjsSimple.singularSfixed64 = 28;
      pbjsSimple.optionalSfixed64 = 29;
      pbjsSimple.repeatedSfixed64 = [30];

      pbjsSimple.singularFloat = 31;
      pbjsSimple.optionalFloat = 32;
      pbjsSimple.repeatedFloat = [33, 3.141592];

      pbjsSimple.singularDouble = 34;
      pbjsSimple.optionalDouble = 35;
      pbjsSimple.repeatedDouble = [36, 2.718281];

      pbjsSimple.singularBool = true;
      pbjsSimple.optionalBool = true;
      pbjsSimple.repeatedBool = [true, false];

      pbjsSimple.singularString = "40";
      pbjsSimple.optionalString = "41";
      pbjsSimple.repeatedString = ["42", "hello"];

      pbjsSimple.singularBytes = new Uint8Array([0x34, 0x33]); // "43"
      pbjsSimple.optionalBytes = new Uint8Array([0x34, 0x34]); // "44"
      pbjsSimple.repeatedBytes = [
        new Uint8Array([0x34, 0x35]), // "45"
        new Uint8Array([0x65, 0x66, 0x67]) // "efg"
      ];

      console.log('测试数据创建完成');

      let pbjsSerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        pbjsSerializedData = pbjs_simple_test_pb2.encode(pbjsSimple).finish();
        console.log(`序列化成功，数据长度: ${pbjsSerializedData.byteLength} 字节`);
      } catch (error) {
        console.error('序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // arkts序列化
      let arktsSimple = new arkts_simple_test_pb2();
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
      arktsSimple.optional_uint64 = 11n;
      arktsSimple.repeated_uint64 = [12n, 9007199254740991n];

      arktsSimple.singular_sint32 = 13;
      arktsSimple.optional_sint32 = 14;
      arktsSimple.repeated_sint32 = [15, 2147483647];

      arktsSimple.singular_sint64 = 16n;
      arktsSimple.optional_sint64 = 17n;
      arktsSimple.repeated_sint64 = [18n, 9007199254740991n];

      arktsSimple.singular_fixed32 = 19;
      arktsSimple.optional_fixed32 = 20;
      arktsSimple.repeated_fixed32 = [21];

      arktsSimple.singular_fixed64 = 22n;
      arktsSimple.optional_fixed64 = 23n;
      arktsSimple.repeated_fixed64 = [24n];

      arktsSimple.singular_sfixed32 = 25;
      arktsSimple.optional_sfixed32 = 26;
      arktsSimple.repeated_sfixed32 = [27];

      arktsSimple.singular_sfixed64 = 28n;
      arktsSimple.optional_sfixed64 = 29n;
      arktsSimple.repeated_sfixed64 = [30n];

      arktsSimple.singular_float = 31;
      arktsSimple.optional_float = 32;
      arktsSimple.repeated_float = [33, 3.141592];

      arktsSimple.singular_double = 34;
      arktsSimple.optional_double = 35;
      arktsSimple.repeated_double = [36, 2.718281];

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
        new Uint8Array([0x65, 0x66, 0x67]) // "efg"
      ];

      console.log('测试数据创建完成');

      let arktsSerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        const data = arkts_simple_test_pb2.encode(arktsSimple);
        if(data !== undefined){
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
      expect(getHexString(new Uint8Array(pbjsSerializedData))).assertEqual(getHexString(new Uint8Array(arktsSerializedData)));

      // 比较10进制
      expect(getDecimalString(new Uint8Array(pbjsSerializedData))).assertEqual(getDecimalString(new Uint8Array(arktsSerializedData)));

      // 比较校验和
      expect(validateUint8Array(new Uint8Array(pbjsSerializedData))).assertEqual(validateUint8Array(new Uint8Array(arktsSerializedData)));


    })
  })
}