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

export default function MapEncodeTestPb3ProtobufTest() {
  describe('MapEncodeTestPb3ProtobufTest', () => {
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

      let pbjsSerializedData: Uint8Array|undefined ;
      try {
        pbjsSerializedData = pbjs_map_test_pb3.encode(pbjsMap).finish();
        console.log(`序列化成功，数据长度: ${pbjsSerializedData.byteLength} 字节`);
      } catch (error) {
        console.error('序列化失败:', error);
        expect(true).assertEqual(false);
      }
      if(!pbjsSerializedData){
        expect(true).assertEqual(false);
        return;
      }
      let decodeRes = arkts_map_test_pb3.decode(pbjsSerializedData.buffer as ArrayBuffer)
      if(!decodeRes){
        expect(true).assertEqual(false);
        return;
      }
      let encodeRes = arkts_map_test_pb3.encode(decodeRes)
      if(!encodeRes){
        expect(true).assertEqual(false);
        return;
      }
      expect(getHexString(pbjsSerializedData)).assertEqual(getHexString(new Uint8Array(encodeRes)));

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
      arktsMap.map_string_enum.set('state', arkts_map_test_pb3_enum.ACTIVE);
      arktsMap.map_string_message.set('msg', arkts_map_test_pb3_inner.create({ content: "map_test_pb3" }));

      console.log('测试数据创建完成');

      let arktsSerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        const data = arkts_map_test_pb3.encode(arktsMap);
        if(data !== undefined){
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
      expect(getHexString(new Uint8Array(pbjsSerializedData))).assertEqual(getHexString(new Uint8Array(arktsSerializedData)));

      // 比较10进制
      expect(getDecimalString(new Uint8Array(pbjsSerializedData))).assertEqual(getDecimalString(new Uint8Array(arktsSerializedData)));

      // 比较校验和
      expect(validateUint8Array(new Uint8Array(pbjsSerializedData))).assertEqual(validateUint8Array(new Uint8Array(arktsSerializedData)));

    })
  })
}