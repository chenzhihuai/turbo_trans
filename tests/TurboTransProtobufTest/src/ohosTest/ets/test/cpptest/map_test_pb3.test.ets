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
import { defaultPatternAndNoSendable_map_test_pb3 } from '@hadss/turbotransprotobufcommon';
import { GetMapTestPb3EncodeRes, GetMapTestPb3DecodeRes } from 'libturbotransprotobuftest.so';

const arkts_map_test_pb3 = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3;
const arkts_map_test_pb3_inner = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner;
const ACTIVE = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum.ACTIVE;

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

export default function MapTestPb3ProtobufTest() {
  describe('CppMapTestPb3ProtobufTest', () => {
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
    it('MapPb3ReadBinaryAndDeserializeTest', 0, () => {

      // 步骤1：C++序列化二进制
      let fileData: ArrayBuffer = GetMapTestPb3EncodeRes();

      // 步骤2：反序列化
      let deserializedMap = new arkts_map_test_pb3();

      try {
        const object = arkts_map_test_pb3.decode(fileData);
        if (object !== undefined) {
          deserializedMap = object;
        } else {
          throw Error("Error: map decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // 步骤3：C++反序列化
      const jsonRet = GetMapTestPb3DecodeRes(fileData);
      let expectedMap: ESObject = JSON.parse(jsonRet);

      // 1. 比较 mapInt32Int32
      console.log('比较 mapInt32Int32...');
      const deserializedMapInt32Int32 = deserializedMap.map_int32_int32 as Map<number, number>;
      expect(deserializedMapInt32Int32.size).assertEqual(Object.keys(expectedMap['map_int32_int32']).length);
      deserializedMapInt32Int32.forEach((value, key) => {
        expect(value).assertEqual(expectedMap['map_int32_int32'][key.toString()]);
      });

      // 2. 比较 mapInt64Int64
      console.log('比较 mapInt64Int64...');
      const deserializedMapInt64Int64 = deserializedMap.map_int64_int64 as Map<bigint, bigint>;
      expect(deserializedMapInt64Int64.size).assertEqual(Object.keys(expectedMap['map_int64_int64']).length);
      deserializedMapInt64Int64.forEach((value, key) => {
        expect(value.toString()).assertEqual(expectedMap['map_int64_int64'][key.toString()] as string);
      });

      // 3. 比较 mapUint32Uint32
      console.log('比较 mapUint32Uint32...');
      const deserializedMapUint32Uint32 = deserializedMap.map_uint32_uint32 as Map<number, number>;
      expect(deserializedMapUint32Uint32.size).assertEqual(Object.keys(expectedMap['map_uint32_uint32']).length);
      deserializedMapUint32Uint32.forEach((value, key) => {
        expect(value).assertEqual(expectedMap['map_uint32_uint32'][key.toString()]);
      });

      // 4. 比较 mapUint64Uint64
      console.log('比较 mapUint64Uint64...');
      const deserializedMapUint64Uint64 = deserializedMap.map_uint64_uint64 as Map<bigint, bigint>;
      expect(deserializedMapUint64Uint64.size).assertEqual(Object.keys(expectedMap['map_uint64_uint64']).length);
      deserializedMapUint64Uint64.forEach((value, key) => {
        expect(value.toString()).assertEqual(expectedMap['map_uint64_uint64'][key.toString()] as string);
      });

      // 5. 比较 mapSint32Sint32
      console.log('比较 mapSint32Sint32...');
      const deserializedMapSint32Sint32 = deserializedMap.map_sint32_sint32 as Map<number, number>;
      expect(deserializedMapSint32Sint32.size).assertEqual(Object.keys(expectedMap['map_sint32_sint32']).length);
      deserializedMapSint32Sint32.forEach((value, key) => {
        expect(value).assertEqual(expectedMap['map_sint32_sint32'][key.toString()]);
      });

      // 6. 比较 mapSint64Sint64
      console.log('比较 mapSint64Sint64...');
      const deserializedMapSint64Sint64 = deserializedMap.map_sint64_sint64 as Map<bigint, bigint>;
      expect(deserializedMapSint64Sint64.size).assertEqual(Object.keys(expectedMap['map_sint64_sint64']).length);
      deserializedMapSint64Sint64.forEach((value, key) => {
        expect(value.toString()).assertEqual(expectedMap['map_sint64_sint64'][key.toString()] as string);
      });

      // 7. 比较 mapFixed32Fixed32
      console.log('比较 mapFixed32Fixed32...');
      const deserializedMapFixed32Fixed32 = deserializedMap.map_fixed32_fixed32 as Map<number, number>;
      expect(deserializedMapFixed32Fixed32.size).assertEqual(Object.keys(expectedMap['map_fixed32_fixed32']).length);
      deserializedMapFixed32Fixed32.forEach((value, key) => {
        expect(value).assertEqual(expectedMap['map_fixed32_fixed32'][key.toString()]);
      });

      // 8. 比较 mapFixed64Fixed64
      console.log('比较 mapFixed64Fixed64...');
      const deserializedMapFixed64Fixed64 = deserializedMap.map_fixed64_fixed64 as Map<bigint, bigint>;
      expect(deserializedMapFixed64Fixed64.size).assertEqual(Object.keys(expectedMap['map_fixed64_fixed64']).length);
      deserializedMapFixed64Fixed64.forEach((value, key) => {
        expect(value.toString()).assertEqual(expectedMap['map_fixed64_fixed64'][key.toString()] as string);
      });

      // 9. 比较 mapSfixed32Sfixed32
      console.log('比较 mapSfixed32Sfixed32...');
      const deserializedMapSfixed32Sfixed32 = deserializedMap.map_sfixed32_sfixed32 as Map<number, number>;
      expect(deserializedMapSfixed32Sfixed32.size)
        .assertEqual(Object.keys(expectedMap['map_sfixed32_sfixed32']).length);
      deserializedMapSfixed32Sfixed32.forEach((value, key) => {
        expect(value).assertEqual(expectedMap['map_sfixed32_sfixed32'][key.toString()]);
      });

      // 10. 比较 mapSfixed64Sfixed64
      console.log('比较 mapSfixed64Sfixed64...');
      const deserializedMapSfixed64Sfixed64 = deserializedMap.map_sfixed64_sfixed64 as Map<bigint, bigint>;
      expect(deserializedMapSfixed64Sfixed64.size)
        .assertEqual(Object.keys(expectedMap['map_sfixed64_sfixed64']).length);
      deserializedMapSfixed64Sfixed64.forEach((value, key) => {
        expect(value.toString()).assertEqual(expectedMap['map_sfixed64_sfixed64'][key.toString()] as string);
      });

      // 11. 比较 mapBoolBool
      console.log('比较 mapBoolBool...');
      const deserializedMapBoolBool = deserializedMap.map_bool_bool as Map<boolean, boolean>;
      expect(deserializedMapBoolBool.size).assertEqual(Object.keys(expectedMap['map_bool_bool']).length);
      deserializedMapBoolBool.forEach((value, key) => {
        expect(value).assertEqual(expectedMap['map_bool_bool'][key.toString()]);
      });

      // 12. 比较 mapStringString
      console.log('比较 mapStringString...');
      const deserializedMapStringString = deserializedMap.map_string_string as Map<string, string>;
      expect(deserializedMapStringString.size).assertEqual(Object.keys(expectedMap['map_string_string']).length);
      deserializedMapStringString.forEach((value, key) => {
        expect(value).assertEqual(expectedMap['map_string_string'][key]);
      });

      // 13. 比较 mapStringFloat
      console.log('比较 mapStringFloat...');
      const deserializedMapStringFloat = deserializedMap.map_string_float as Map<string, number>;
      expect(deserializedMapStringFloat.size).assertEqual(Object.keys(expectedMap['map_string_float']).length);
      deserializedMapStringFloat.forEach((value, key) => {
        expect((value - expectedMap['map_string_float'][key]) < 1e-6).assertTrue();
      });

      // 14. 比较 mapStringDouble
      console.log('比较 mapStringDouble...');
      const deserializedMapStringDouble = deserializedMap.map_string_double as Map<string, number>;
      expect(deserializedMapStringDouble.size).assertEqual(Object.keys(expectedMap['map_string_double']).length);
      deserializedMapStringDouble.forEach((value, key) => {
        expect((value - expectedMap['map_string_double'][key]) < 1e-10).assertTrue();
      });


      // 16. 比较 mapStringEnum
      console.log('比较 mapStringEnum...');
      const deserializedMapStringEnum =
        deserializedMap.map_string_enum as Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum>;
      expect(deserializedMapStringEnum.size).assertEqual(Object.keys(expectedMap['map_string_enum']).length);
      deserializedMapStringEnum.forEach((value, key) => {
        expect(value).assertEqual(expectedMap['map_string_enum'][key]);
      });


      console.log('所有字段比较通过！反序列化数据与预期完全一致');
    });

    // 功能2：根据给定数据进行序列化到二进制文件
    it('MapPb3SerializeToBinaryTest', 0, () => {

      // C++序列化
      let cppSerializedData = GetMapTestPb3EncodeRes();

      // arkts序列化
      let arktsMap = new arkts_map_test_pb3();
      arktsMap.map_int32_int32.set(1, 100);
      arktsMap.map_int64_int64.set(2, 200);
      arktsMap.map_uint32_uint32.set(3, 300);
      arktsMap.map_uint64_uint64.set(4, 400);
      arktsMap.map_sint32_sint32.set(-5, -500);
      arktsMap.map_sint64_sint64.set(-6, -600);
      arktsMap.map_fixed32_fixed32.set(7, 700);
      arktsMap.map_fixed64_fixed64.set(8, 800);
      arktsMap.map_sfixed32_sfixed32.set(-9, -900);
      arktsMap.map_sfixed64_sfixed64.set(-10, -1000);
      arktsMap.map_bool_bool.set(true, false);
      arktsMap.map_string_string.set('key', 'value');
      arktsMap.map_string_float.set('pi', 3.14);
      arktsMap.map_string_double.set('e', 2.718);
      arktsMap.map_string_bytes.set('bin', new Uint8Array([0x65, 0x66, 0x67]));
      arktsMap.map_string_enum.set('state', ACTIVE);
      arktsMap.map_string_message.set('msg', arkts_map_test_pb3_inner.create({ content: "map_test_pb3" }));

      console.log('测试数据创建完成');

      let arktsSerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        const data = arkts_map_test_pb3.encode(arktsMap);
        if (data !== undefined) {
          arktsSerializedData = data;
        } else {
          throw Error("Error: map encode return undefined");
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