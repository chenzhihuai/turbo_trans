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
import { defaultPatternAndNoSendable_enum_test_pb3 } from '@hadss/turbotransprotobufcommon';
import { pbjs } from '@hadss/turbotransprotobufcommon';

type arkts_enum_test_pb3 = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3;
const ENUM_TEST_PB3_UNKNOWN = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3_enum.ENUM_TEST_PB3_UNKNOWN;
const ENUM_TEST_PB3_ACTIVE = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE;
const ENUM_TEST_PB3_INACTIVE = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE;
type pbjs_enum_test_pb3 = pbjs.enum_test_pb3;
const pbjs_enum_test_pb3_enum = pbjs.enum_test_pb3_enum;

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

export default function EnumTestPb3ProtobufTest() {
  describe('EnumTestPb3ProtobufTest', () => {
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
    it('EnumPb3ReadBinaryAndDeserializeTest', 0, () => {
      // 步骤1：pbjs序列化二进制
      let expectedEnum: pbjs_enum_test_pb3 = new pbjs.enum_test_pb3();
      expectedEnum.singularIntegerEnum = pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE;
      expectedEnum.optionalIntegerEnum = pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE;
      expectedEnum.repeatedIntegerEnum = [
        pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_UNKNOWN,
        pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE,
        pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE
      ];
      expectedEnum.innerEnum_ = pbjs.enum_test_pb3.inner_enum.inner_enum_ACTIVE;

      let fileData: Uint8Array = pbjs.enum_test_pb3.encode(expectedEnum).finish();

      // 步骤2：反序列化
      let deserializedEnum: arkts_enum_test_pb3 = new defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3();

      try {
        const object = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.decode(fileData.buffer as ArrayBuffer);
        if(object !== undefined){
          deserializedEnum = object;
        } else {
          throw Error("Error: enum decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }

      console.log('=== 开始数据比较 ===');

      // singularIntegerEnum
      expect(deserializedEnum.singular_integer_enum).assertEqual(expectedEnum.singularIntegerEnum);

      // optionalIntegerEnum
      expect(deserializedEnum.optional_integer_enum).assertEqual(expectedEnum.optionalIntegerEnum);

      // repeatedIntegerEnum
      const deserializedRepeatedEnum = deserializedEnum.repeated_integer_enum as number[];
      const expectedRepeatedEnum = expectedEnum.repeatedIntegerEnum as number[];
      expect(deserializedRepeatedEnum.length).assertEqual(expectedRepeatedEnum.length);
      for (let i = 0; i < deserializedRepeatedEnum.length; i++) {
        expect(deserializedRepeatedEnum[i]).assertEqual(expectedRepeatedEnum[i]);
      }

      // innerEnum_
      expect(deserializedEnum.inner_enum_).assertEqual(expectedEnum.innerEnum_);

      console.log('所有字段比较通过！反序列化数据与原数据一致');
    })

    // 功能2：根据给定数据进行序列化到二进制文件
    it('EnumPb3SerializeToBinaryTest', 0, () => {

      // pbjs序列化
      let pbjsEnum: pbjs_enum_test_pb3 = new pbjs.enum_test_pb3();
      pbjsEnum.singularIntegerEnum = pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE;
      pbjsEnum.optionalIntegerEnum = pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE;
      pbjsEnum.repeatedIntegerEnum = [
        pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_UNKNOWN,
        pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE,
        pbjs_enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE
      ];
      pbjsEnum.innerEnum_ = pbjs.enum_test_pb3.inner_enum.inner_enum_ACTIVE;

      console.log('测试数据创建完成');

      let pbjsSerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        pbjsSerializedData = pbjs.enum_test_pb3.encode(pbjsEnum).finish();
        console.log(`序列化成功，数据长度: ${pbjsSerializedData.byteLength} 字节`);
      } catch (error) {
        console.error('序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // arkts序列化
      let arktsEnum = new defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3();
      arktsEnum.singular_integer_enum = ENUM_TEST_PB3_ACTIVE;
      arktsEnum.optional_integer_enum = ENUM_TEST_PB3_INACTIVE;
      arktsEnum.repeated_integer_enum = [
        ENUM_TEST_PB3_UNKNOWN,
        ENUM_TEST_PB3_ACTIVE,
        ENUM_TEST_PB3_INACTIVE
      ];
      arktsEnum.inner_enum_ = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.inner_enum.inner_enum_ACTIVE;

      console.log('测试数据创建完成');

      let arktsSerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        const data = defaultPatternAndNoSendable_enum_test_pb3.enum_test_pb3.encode(arktsEnum);
        if(data !== undefined){
          arktsSerializedData = data;
        } else {
          throw Error("Error: enum encode return undefined");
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