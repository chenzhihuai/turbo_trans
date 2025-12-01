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
import { defaultPatternAndNoSendable_oneof_test_pb3 } from '@hadss/turbotransprotobufcommon';
import { GetOneofTestPb3EncodeRes, GetOneofTestPb3DecodeRes } from 'libturbotransprotobuftest.so';

const arkts_oneof_test_pb3 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3;
const arkts_oneof_test_pb3_message = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_message;
const ONEOF_TEST_PB3_ACTIVE = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_enum.ONEOF_TEST_PB3_ACTIVE;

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
  describe('CppOneofTestPb3ProtobufTest', () => {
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
    it('OneofPb3ReadBinaryAndDeserializeTest', 0, () => {

      // 步骤1：C++序列化二进制
      let fileData: ArrayBuffer = GetOneofTestPb3EncodeRes();

      // 步骤2：反序列化
      let deserializedOneof = new arkts_oneof_test_pb3();

      try {
        const object = arkts_oneof_test_pb3.decode(fileData);
        if (object !== undefined) {
          deserializedOneof = object;
        } else {
          throw Error("Error: oneof decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // 步骤3：C++反序列化
      const jsonRet = GetOneofTestPb3DecodeRes(fileData);
      let expectedOneof: ESObject = JSON.parse(jsonRet);

      console.log('=== 开始数据比较 ===');

      if (!deserializedOneof.string_int32_0) {
        expect(true).assertEqual(false);
      }
      expect(deserializedOneof.string_int32_0).assertEqual(expectedOneof['string_int32_0']);

      if (!deserializedOneof.string_enum_1) {
        expect(true).assertEqual(false);
      }
      expect(deserializedOneof.string_enum_1).assertEqual(expectedOneof['string_enum_1']);

      if (!deserializedOneof.string_message_1) {
        expect(true).assertEqual(false);
      }
      expect(deserializedOneof.string_message_1?.content).assertEqual(expectedOneof['string_message_1']['content']);

      if (!deserializedOneof.onlyone_0) {
        expect(true).assertEqual(false);
      }
      expect(deserializedOneof.onlyone_0).assertEqual(expectedOneof['onlyone_0']);

      console.log('所有字段比较通过！反序列化数据与原数据一致');
    });

    // 功能2：根据给定数据进行序列化到二进制文件
    it('OneofPb3SerializeToBinaryTest', 0, () => {

      // C++序列化
      let cppSerializedData = GetOneofTestPb3EncodeRes();

      // arkts序列化
      let arktsOneof = new arkts_oneof_test_pb3();
      arktsOneof.string_int32_0 = "test string";
      arktsOneof.string_enum_1 = ONEOF_TEST_PB3_ACTIVE;
      let message = new arkts_oneof_test_pb3_message();
      message.content = "message content";
      arktsOneof.string_message_1 = message;
      arktsOneof.onlyone_0 = "only one field";

      console.log('测试数据创建完成');

      let arktsSerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        const data = arkts_oneof_test_pb3.encode(arktsOneof);
        if (data !== undefined) {
          arktsSerializedData = data;
        } else {
          throw Error("Error: oneof encode return undefined");
        }
        console.log(`序列化成功，数据长度: ${arktsSerializedData.byteLength} 字节`);
      } catch (error) {
        console.error('序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // 比较16进制
      expect(getHexString(new Uint8Array(arktsSerializedData)))
        .assertEqual(getHexString(new Uint8Array(cppSerializedData)));

      // 比较10进制
      expect(getDecimalString(new Uint8Array(arktsSerializedData)))
        .assertEqual(getDecimalString(new Uint8Array(cppSerializedData)));

      // 比较校验和
      expect(validateUint8Array(new Uint8Array(arktsSerializedData)))
        .assertEqual(validateUint8Array(new Uint8Array(cppSerializedData)));

    });
  });
}