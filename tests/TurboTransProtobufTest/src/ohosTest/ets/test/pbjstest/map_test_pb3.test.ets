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
import { pbjs } from '@hadss/turbotransprotobufcommon';

const arkts_map_test_pb3 = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3;
const arkts_map_test_pb3_inner = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner;
const arkts_map_test_pb3_enum = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum;
const pbjs_map_test_pb3 = pbjs.map_test_pb3;
const pbjs_map_test_pb3_inner = pbjs.map_test_pb3_inner;
const pbjs_map_test_pb3_enum = pbjs.map_test_pb3_enum;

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
  describe('MapTestPb3ProtobufTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    })
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by it.
      // This API supports only one parameter: preset action function.
    })
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by it.
      // This API supports only one parameter: clear action function.
    })
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    })

    // 功能1：读取二进制文件并反序列化，然后比较是否正确
    it('MapPb3ReadBinaryAndDeserializeTest', 0, () => {

      // 步骤1：pbjs序列化二进制
      let expectedMap = new pbjs_map_test_pb3();
      expectedMap.mapInt32Int32['1'] = 100;
      expectedMap.mapInt64Int64['2'] = 200;
      expectedMap.mapUint32Uint32['3'] = 300;
      expectedMap.mapUint64Uint64['4'] = 400;
      expectedMap.mapSint32Sint32['-5'] = -500;
      expectedMap.mapSint64Sint64['-6'] = -600;
      expectedMap.mapFixed32Fixed32['7'] = 700;
      expectedMap.mapFixed64Fixed64['8'] = 800;
      expectedMap.mapSfixed32Sfixed32['-9'] = -900;
      expectedMap.mapSfixed64Sfixed64['-10'] = -1000;
      expectedMap.mapBoolBool['true'] = false;
      expectedMap.mapStringString['key'] = 'value';
      expectedMap.mapStringFloat['pi'] = 3.14;
      expectedMap.mapStringDouble['e'] = 2.718;
      expectedMap.mapStringBytes['bin'] = new Uint8Array([0x65, 0x66, 0x67]);
      expectedMap.mapStringEnum['state'] = pbjs_map_test_pb3_enum.ACTIVE;
      expectedMap.mapStringMessage['msg'] = pbjs_map_test_pb3_inner.create({ content: "map_test_pb3" });

      let fileData: Uint8Array = pbjs_map_test_pb3.encode(expectedMap).finish();

      // 步骤2：反序列化
      let deserializedMap = new arkts_map_test_pb3();

      try {
        const object = arkts_map_test_pb3.decode(fileData.buffer as ArrayBuffer);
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

      // 步骤3：比较反序列化结果与预期值
      console.log('=== 开始数据比较 ===');

      // 1. 比较 mapInt32Int32
      console.log('比较 mapInt32Int32...');
      const deserializedMapInt32Int32 = deserializedMap.map_int32_int32 as Map<number, number>;
      const expectedMapInt32Int32 = expectedMap.mapInt32Int32 as Record<string, number>;
      const deserializedMapInt32Int32Keys = Object.keys(deserializedMapInt32Int32);
      const expectedMapInt32Int32Keys = Object.keys(expectedMapInt32Int32);

      expect(deserializedMapInt32Int32Keys.length).assertEqual(expectedMapInt32Int32Keys.length);

      for (let i = 0; i < deserializedMapInt32Int32Keys.length; ++i) {
        expect(deserializedMapInt32Int32Keys[i]).assertEqual(expectedMapInt32Int32Keys[i]);
        expect(deserializedMapInt32Int32[deserializedMapInt32Int32Keys[i]])
          .assertEqual(expectedMapInt32Int32[expectedMapInt32Int32Keys[i]]);
      }

      // 2. 比较 mapInt64Int64
      console.log('比较 mapInt64Int64...');
      const deserializedMapInt64Int64 = deserializedMap.map_int64_int64 as Map<bigint, bigint>;
      const expectedMapInt64Int64 = expectedMap.mapInt64Int64 as Record<string, number>;
      const deserializedMapInt64Int64Keys = Object.keys(deserializedMapInt64Int64);
      const expectedMapInt64Int64Keys = Object.keys(expectedMapInt64Int64);

      expect(deserializedMapInt64Int64Keys.length).assertEqual(expectedMapInt64Int64Keys.length);

      for (let i = 0; i < deserializedMapInt64Int64Keys.length; ++i) {
        expect(deserializedMapInt64Int64Keys[i]).assertEqual(expectedMapInt64Int64Keys[i]);
        expect(deserializedMapInt64Int64[deserializedMapInt64Int64Keys[i]])
          .assertEqual(BigInt(expectedMapInt64Int64[expectedMapInt64Int64Keys[i]]));
      }

      // 3. 比较 mapUint32Uint32
      console.log('比较 mapUint32Uint32...');
      const deserializedMapUint32Uint32 = deserializedMap.map_uint32_uint32 as Map<number, number>;
      const expectedMapUint32Uint32 = expectedMap.mapUint32Uint32 as Record<string, number>;
      const deserializedMapUint32Uint32Keys = Object.keys(deserializedMapUint32Uint32);
      const expectedMapUint32Uint32Keys = Object.keys(expectedMapUint32Uint32);

      expect(deserializedMapUint32Uint32Keys.length).assertEqual(expectedMapUint32Uint32Keys.length);

      for (let i = 0; i < deserializedMapUint32Uint32Keys.length; ++i) {
        expect(deserializedMapUint32Uint32Keys[i]).assertEqual(expectedMapUint32Uint32Keys[i]);
        expect(deserializedMapUint32Uint32[deserializedMapUint32Uint32Keys[i]])
          .assertEqual(expectedMapUint32Uint32[expectedMapUint32Uint32Keys[i]]);
      }

      // 4. 比较 mapUint64Uint64
      console.log('比较 mapUint64Uint64...');
      const deserializedMapUint64Uint64 = deserializedMap.map_uint64_uint64 as Map<bigint, bigint>;
      const expectedMapUint64Uint64 = expectedMap.mapUint64Uint64 as Record<string, number>;
      const deserializedMapUint64Uint64Keys = Object.keys(deserializedMapUint64Uint64);
      const expectedMapUint64Uint64Keys = Object.keys(expectedMapUint64Uint64);

      expect(deserializedMapUint64Uint64Keys.length).assertEqual(expectedMapUint64Uint64Keys.length);

      for (let i = 0; i < deserializedMapUint64Uint64Keys.length; ++i) {
        expect(deserializedMapUint64Uint64Keys[i]).assertEqual(expectedMapUint64Uint64Keys[i]);
        expect(deserializedMapUint64Uint64[deserializedMapUint64Uint64Keys[i]])
          .assertEqual(BigInt(expectedMapUint64Uint64[expectedMapUint64Uint64Keys[i]]));
      }

      // 5. 比较 mapSint32Sint32
      console.log('比较 mapSint32Sint32...');
      const deserializedMapSint32Sint32 = deserializedMap.map_sint32_sint32 as Map<number, number>;
      const expectedMapSint32Sint32 = expectedMap.mapSint32Sint32 as Record<string, number>;
      const deserializedMapSint32Sint32Keys = Object.keys(deserializedMapSint32Sint32);
      const expectedMapSint32Sint32Keys = Object.keys(expectedMapSint32Sint32);

      expect(deserializedMapSint32Sint32Keys.length).assertEqual(expectedMapSint32Sint32Keys.length);

      for (let i = 0; i < deserializedMapSint32Sint32Keys.length; ++i) {
        expect(deserializedMapSint32Sint32Keys[i]).assertEqual(expectedMapSint32Sint32Keys[i]);
        expect(deserializedMapSint32Sint32[deserializedMapSint32Sint32Keys[i]])
          .assertEqual(expectedMapSint32Sint32[expectedMapSint32Sint32Keys[i]]);
      }

      // 6. 比较 mapSint64Sint64
      console.log('比较 mapSint64Sint64...');
      const deserializedMapSint64Sint64 = deserializedMap.map_sint64_sint64 as Map<bigint, bigint>;
      const expectedMapSint64Sint64 = expectedMap.mapSint64Sint64 as Record<string, number>;
      const deserializedMapSint64Sint64Keys = Object.keys(deserializedMapSint64Sint64);
      const expectedMapSint64Sint64Keys = Object.keys(expectedMapSint64Sint64);

      expect(deserializedMapSint64Sint64Keys.length).assertEqual(expectedMapSint64Sint64Keys.length);

      for (let i = 0; i < deserializedMapSint64Sint64Keys.length; ++i) {
        expect(deserializedMapSint64Sint64Keys[i]).assertEqual(expectedMapSint64Sint64Keys[i]);
        expect(deserializedMapSint64Sint64[deserializedMapSint64Sint64Keys[i]])
          .assertEqual(BigInt(expectedMapSint64Sint64[expectedMapSint64Sint64Keys[i]]));
      }

      // 7. 比较 mapFixed32Fixed32
      console.log('比较 mapFixed32Fixed32...');
      const deserializedMapFixed32Fixed32 = deserializedMap.map_fixed32_fixed32 as Map<number, number>;
      const expectedMapFixed32Fixed32 = expectedMap.mapFixed32Fixed32 as Record<string, number>;
      const deserializedMapFixed32Fixed32Keys = Object.keys(deserializedMapFixed32Fixed32);
      const expectedMapFixed32Fixed32Keys = Object.keys(expectedMapFixed32Fixed32);

      expect(deserializedMapFixed32Fixed32Keys.length).assertEqual(expectedMapFixed32Fixed32Keys.length);

      for (let i = 0; i < deserializedMapFixed32Fixed32Keys.length; ++i) {
        expect(deserializedMapFixed32Fixed32Keys[i]).assertEqual(expectedMapFixed32Fixed32Keys[i]);
        expect(deserializedMapFixed32Fixed32[deserializedMapFixed32Fixed32Keys[i]])
          .assertEqual(expectedMapFixed32Fixed32[expectedMapFixed32Fixed32Keys[i]]);
      }

      // 8. 比较 mapFixed64Fixed64
      console.log('比较 mapFixed64Fixed64...');
      const deserializedMapFixed64Fixed64 = deserializedMap.map_fixed64_fixed64 as Map<bigint, bigint>;
      const expectedMapFixed64Fixed64 = expectedMap.mapFixed64Fixed64 as Record<string, number>;
      const deserializedMapFixed64Fixed64Keys = Object.keys(deserializedMapFixed64Fixed64);
      const expectedMapFixed64Fixed64Keys = Object.keys(expectedMapFixed64Fixed64);

      expect(deserializedMapFixed64Fixed64Keys.length).assertEqual(expectedMapFixed64Fixed64Keys.length);

      for (let i = 0; i < deserializedMapFixed64Fixed64Keys.length; ++i) {
        expect(deserializedMapFixed64Fixed64Keys[i]).assertEqual(expectedMapFixed64Fixed64Keys[i]);
        expect(deserializedMapFixed64Fixed64[deserializedMapFixed64Fixed64Keys[i]])
          .assertEqual(BigInt(expectedMapFixed64Fixed64[expectedMapFixed64Fixed64Keys[i]]));
      }

      // 9. 比较 mapSfixed32Sfixed32
      console.log('比较 mapSfixed32Sfixed32...');
      const deserializedMapSfixed32Sfixed32 = deserializedMap.map_sfixed32_sfixed32 as Map<number, number>;
      const expectedMapSfixed32Sfixed32 = expectedMap.mapSfixed32Sfixed32 as Record<string, number>;
      const deserializedMapSfixed32Sfixed32Keys = Object.keys(deserializedMapSfixed32Sfixed32);
      const expectedMapSfixed32Sfixed32Keys = Object.keys(expectedMapSfixed32Sfixed32);

      expect(deserializedMapSfixed32Sfixed32Keys.length).assertEqual(expectedMapSfixed32Sfixed32Keys.length);

      for (let i = 0; i < deserializedMapSfixed32Sfixed32Keys.length; ++i) {
        expect(deserializedMapSfixed32Sfixed32Keys[i]).assertEqual(expectedMapSfixed32Sfixed32Keys[i]);
        expect(deserializedMapSfixed32Sfixed32[deserializedMapSfixed32Sfixed32Keys[i]])
          .assertEqual(expectedMapSfixed32Sfixed32[expectedMapSfixed32Sfixed32Keys[i]]);
      }

      // 10. 比较 mapSfixed64Sfixed64
      console.log('比较 mapSfixed64Sfixed64...');
      const deserializedMapSfixed64Sfixed64 = deserializedMap.map_sfixed64_sfixed64 as Map<bigint, bigint>;
      const expectedMapSfixed64Sfixed64 = expectedMap.mapSfixed64Sfixed64 as Record<string, number>;
      const deserializedMapSfixed64Sfixed64Keys = Object.keys(deserializedMapSfixed64Sfixed64);
      const expectedMapSfixed64Sfixed64Keys = Object.keys(expectedMapSfixed64Sfixed64);

      expect(deserializedMapSfixed64Sfixed64Keys.length).assertEqual(expectedMapSfixed64Sfixed64Keys.length);

      for (let i = 0; i < deserializedMapSfixed64Sfixed64Keys.length; ++i) {
        expect(deserializedMapSfixed64Sfixed64Keys[i]).assertEqual(expectedMapSfixed64Sfixed64Keys[i]);
        expect(deserializedMapSfixed64Sfixed64[deserializedMapSfixed64Sfixed64Keys[i]])
          .assertEqual(BigInt(expectedMapSfixed64Sfixed64[expectedMapSfixed64Sfixed64Keys[i]]));
      }

      // 11. 比较 mapBoolBool
      console.log('比较 mapBoolBool...');
      const deserializedMapBoolBool = deserializedMap.map_bool_bool as Map<boolean, boolean>;
      const expectedMapBoolBool = expectedMap.mapBoolBool as Record<string, boolean>;
      const deserializedMapBoolBoolKeys = Object.keys(deserializedMapBoolBool);
      const expectedMapBoolBoolKeys = Object.keys(expectedMapBoolBool);

      expect(deserializedMapBoolBoolKeys.length).assertEqual(expectedMapBoolBoolKeys.length);

      for (let i = 0; i < deserializedMapBoolBoolKeys.length; ++i) {
        expect(deserializedMapBoolBoolKeys[i]).assertEqual(expectedMapBoolBoolKeys[i]);
        expect(deserializedMapBoolBool[deserializedMapBoolBoolKeys[i]])
          .assertEqual(expectedMapBoolBool[expectedMapBoolBoolKeys[i]]);
      }

      // 12. 比较 mapStringString
      console.log('比较 mapStringString...');
      const deserializedMapStringString = deserializedMap.map_string_string as Map<string, string>;
      const expectedMapStringString = expectedMap.mapStringString as Record<string, string>;
      const deserializedMapStringStringKeys = Object.keys(deserializedMapStringString);
      const expectedMapStringStringKeys = Object.keys(expectedMapStringString);

      expect(deserializedMapStringStringKeys.length).assertEqual(expectedMapStringStringKeys.length);

      for (let i = 0; i < deserializedMapStringStringKeys.length; ++i) {
        expect(deserializedMapStringStringKeys[i]).assertEqual(expectedMapStringStringKeys[i]);
        expect(deserializedMapStringString[deserializedMapStringStringKeys[i]])
          .assertEqual(expectedMapStringString[expectedMapStringStringKeys[i]]);
      }

      // 13. 比较 mapStringFloat
      console.log('比较 mapStringFloat...');
      const deserializedMapStringFloat = deserializedMap.map_string_float as Map<string, number>;
      const expectedMapStringFloat = expectedMap.mapStringFloat as Record<string, number>;
      const deserializedMapStringFloatKeys = Object.keys(deserializedMapStringFloat);
      const expectedMapStringFloatKeys = Object.keys(expectedMapStringFloat);

      expect(deserializedMapStringFloatKeys.length).assertEqual(expectedMapStringFloatKeys.length);

      for (let i = 0; i < deserializedMapStringFloatKeys.length; ++i) {
        expect(deserializedMapStringFloatKeys[i]).assertEqual(expectedMapStringFloatKeys[i]);
        expect(deserializedMapStringFloat[deserializedMapStringFloatKeys[i]])
          .assertEqual(expectedMapStringFloat[expectedMapStringFloatKeys[i]]);
      }

      // 14. 比较 mapStringDouble
      console.log('比较 mapStringDouble...');
      const deserializedMapStringDouble = deserializedMap.map_string_double as Map<string, number>;
      const expectedMapStringDouble = expectedMap.mapStringDouble as Record<string, number>;
      const deserializedMapStringDoubleKeys = Object.keys(deserializedMapStringDouble);
      const expectedMapStringDoubleKeys = Object.keys(expectedMapStringDouble);

      expect(deserializedMapStringDoubleKeys.length).assertEqual(expectedMapStringDoubleKeys.length);

      for (let i = 0; i < deserializedMapStringDoubleKeys.length; ++i) {
        expect(deserializedMapStringDoubleKeys[i]).assertEqual(expectedMapStringDoubleKeys[i]);
        expect(deserializedMapStringDouble[deserializedMapStringDoubleKeys[i]])
          .assertEqual(expectedMapStringDouble[expectedMapStringDoubleKeys[i]]);
      }

      // 15. 比较 mapStringBytes
      console.log('比较 mapStringBytes...');
      const deserializedMapStringBytes = deserializedMap.map_string_bytes as Map<string, Uint8Array>;
      const expectedMapStringBytes = expectedMap.mapStringBytes as Record<string, Uint8Array>;
      const deserializedMapStringBytesKeys = Object.keys(deserializedMapStringBytes);
      const expectedMapStringBytesKeys = Object.keys(expectedMapStringBytes);

      expect(deserializedMapStringBytesKeys.length).assertEqual(expectedMapStringBytesKeys.length);

      for (let i = 0; i < deserializedMapStringBytesKeys.length; ++i) {
        expect(deserializedMapStringBytesKeys[i]).assertEqual(expectedMapStringBytesKeys[i]);
        const deserializedBytes: Uint8Array = deserializedMapStringBytes[deserializedMapStringBytesKeys[i]];
        const expectedBytes: Uint8Array = expectedMapStringBytes[expectedMapStringBytesKeys[i]];
        expect(deserializedBytes.length).assertEqual(expectedBytes.length);
        for (let j = 0; j < deserializedBytes.length; j++) {
          expect(deserializedBytes[j]).assertEqual(expectedBytes[j]);
        }
      }

      // 16. 比较 mapStringEnum
      console.log('比较 mapStringEnum...');
      const deserializedMapStringEnum =
        deserializedMap.map_string_enum as Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum>;
      const expectedMapStringEnum = expectedMap.mapStringEnum as Record<string, pbjs.map_test_pb3_enum>;
      const deserializedMapStringEnumKeys = Object.keys(deserializedMapStringEnum);
      const expectedMapStringEnumKeys = Object.keys(expectedMapStringEnum);

      expect(deserializedMapStringEnumKeys.length).assertEqual(expectedMapStringEnumKeys.length);

      for (let i = 0; i < deserializedMapStringEnumKeys.length; ++i) {
        expect(deserializedMapStringEnumKeys[i]).assertEqual(expectedMapStringEnumKeys[i]);
        expect(deserializedMapStringEnum[deserializedMapStringEnumKeys[i]])
          .assertEqual(expectedMapStringEnum[expectedMapStringEnumKeys[i]]);
      }

      // 17. 比较 mapStringMessage
      console.log('比较 mapStringMessage...');
      const deserializedMapStringMessage =
        deserializedMap.map_string_message as Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner>;
      const expectedMapStringMessage = expectedMap.mapStringMessage as Record<string, pbjs.map_test_pb3_inner>;
      const deserializedMapStringMessageKeys = Object.keys(deserializedMapStringMessage);
      const expectedMapStringMessageKeys = Object.keys(expectedMapStringMessage);

      expect(deserializedMapStringMessageKeys.length).assertEqual(expectedMapStringMessageKeys.length);

      for (let i = 0; i < deserializedMapStringMessageKeys.length; ++i) {
        expect(deserializedMapStringMessageKeys[i]).assertEqual(expectedMapStringMessageKeys[i]);
        const deserializedMessage: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner =
          deserializedMapStringMessage[deserializedMapStringMessageKeys[i]];
        const expectedMessage: pbjs.map_test_pb3_inner = expectedMapStringMessage[expectedMapStringMessageKeys[i]];
        expect(deserializedMessage.content).assertEqual(expectedMessage.content);
      }

      console.log('所有字段比较通过！反序列化数据与预期完全一致');
    })

    // 功能2：根据给定数据进行序列化到二进制文件
    it('MapPb3SerializeToBinaryTest', 0, () => {

      // pbjs序列化
      let pbjsMap = new pbjs_map_test_pb3();
      pbjsMap.mapInt32Int32['1'] = 100;
      pbjsMap.mapInt64Int64['2'] = 200;
      pbjsMap.mapUint32Uint32['3'] = 300;
      pbjsMap.mapUint64Uint64['4'] = 400;
      pbjsMap.mapSint32Sint32['-5'] = -500;
      pbjsMap.mapSint64Sint64['-6'] = -600;
      pbjsMap.mapFixed32Fixed32['7'] = 700;
      pbjsMap.mapFixed64Fixed64['8'] = 800;
      pbjsMap.mapSfixed32Sfixed32['-9'] = -900;
      pbjsMap.mapSfixed64Sfixed64['-10'] = -1000;
      pbjsMap.mapBoolBool['true'] = false;
      pbjsMap.mapStringString['key'] = 'value';
      pbjsMap.mapStringFloat['pi'] = 3.14;
      pbjsMap.mapStringDouble['e'] = 2.718;
      pbjsMap.mapStringBytes['bin'] = new Uint8Array([0x65, 0x66, 0x67]);
      pbjsMap.mapStringEnum['state'] = pbjs_map_test_pb3_enum.ACTIVE;
      pbjsMap.mapStringMessage['msg'] = pbjs_map_test_pb3_inner.create({ content: "map_test_pb3" });

      console.log('测试数据创建完成');

      let pbjsSerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        pbjsSerializedData = pbjs_map_test_pb3.encode(pbjsMap).finish();
        console.log(`序列化成功，数据长度: ${pbjsSerializedData.byteLength} 字节`);
      } catch (error) {
        console.error('序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // arkts序列化
      let arktsMap = new arkts_map_test_pb3();
      arktsMap.map_int32_int32[1] = 100;
      arktsMap.map_int64_int64[2] = 200;
      arktsMap.map_uint32_uint32[3] = 300;
      arktsMap.map_uint64_uint64[4] = 400;
      arktsMap.map_sint32_sint32[-5] = -500;
      arktsMap.map_sint64_sint64[-6] = -600;
      arktsMap.map_fixed32_fixed32[7] = 700;
      arktsMap.map_fixed64_fixed64[8] = 800;
      arktsMap.map_sfixed32_sfixed32[-9] = -900;
      arktsMap.map_sfixed64_sfixed64[-10] = -1000;
      arktsMap.map_bool_bool['true'] = false;
      arktsMap.map_string_string['key'] = 'value';
      arktsMap.map_string_float['pi'] = 3.14;
      arktsMap.map_string_double['e'] = 2.718;
      arktsMap.map_string_bytes['bin'] = new Uint8Array([0x65, 0x66, 0x67]);
      arktsMap.map_string_enum['state'] = arkts_map_test_pb3_enum.ACTIVE;
      arktsMap.map_string_message['msg'] = arkts_map_test_pb3_inner.create({ content: "map_test_pb3" });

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
      expect(getHexString(new Uint8Array(pbjsSerializedData)))
        .assertEqual(getHexString(new Uint8Array(arktsSerializedData)));

      // 比较10进制
      expect(getDecimalString(new Uint8Array(pbjsSerializedData)))
        .assertEqual(getDecimalString(new Uint8Array(arktsSerializedData)));

      // 比较校验和
      expect(validateUint8Array(new Uint8Array(pbjsSerializedData)))
        .assertEqual(validateUint8Array(new Uint8Array(arktsSerializedData)));

    })
  })
}