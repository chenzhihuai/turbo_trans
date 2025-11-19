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
import { camelCaseAndNoSendable_any_test as any } from '@hadss/turbotransprotobufcommon';
import { GetAnyDecodeRes, GetAnyEncodeRes } from 'libturbotransprotobuftest.so';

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

export default function CppAnyTestProtobufTest() {
  describe('CppAnyTestProtobufTest', () => {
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
    it('AnyReadBinaryAndDeserializeTest', 0, () => {


      let fileData: ArrayBuffer = GetAnyEncodeRes();

      // 步骤2：反序列化
      let deserializedAny = new any.google.protobuf.Any();

      try {
        const object = any.google.protobuf.Any.decode(fileData);
        if(object !== undefined){
          deserializedAny = object;
        } else {
          throw Error("Error: any decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }

      const jsonRet = GetAnyDecodeRes(fileData);
      //jsonRet==>any str(person) ==>any对象==> 调用any decode==>解析person对象==》校验person数据是否有效
      let expectedAny: ESObject = JSON.parse(jsonRet);
      // 步骤4：比较反序列化结果与预期值
      console.log('=== 开始数据比较 ===',expectedAny);

      console.log('开始比较 string 类型字段...');
      expect(deserializedAny.typeUrl).assertEqual(expectedAny.typeUrl);

      console.log('开始比较 bytes 类型字段...');
      const deserializedBytes = deserializedAny.value as Uint8Array;
      const expectedBytes = expectedAny.value as Uint8Array;
      expect(deserializedBytes.length).assertEqual(expectedBytes.length);
      for (let i = 0; i < deserializedBytes.length; i++) {
        expect(deserializedBytes[i]).assertEqual(expectedBytes[i]);
      }

      console.log('所有字段比较通过！反序列化数据与原数据一致');
    })

    // 功能2：根据给定数据进行序列化到二进制文件
    it('AnySerializeToBinaryTest', 0, () => {

      let cppSerializedData = GetAnyEncodeRes();

      let arktsData = new any.google.protobuf.Any();
      arktsData.typeUrl = '123'
      arktsData.value = new Uint8Array([0x34, 0x33]);
      console.log('测试数据创建完成');

      let SerializedData: ArrayBuffer = new ArrayBuffer(0);
      try {
        const data = any.google.protobuf.Any.encode(arktsData);
        if(data !== undefined){
          SerializedData = data;
        } else {
          throw Error("Error: any encode return undefined");
        }
        console.log(`序列化成功，数据长度: ${SerializedData.byteLength} 字节`);
      } catch (error) {
        console.error('序列化失败:', error);
        expect(true).assertEqual(false);
      }

      // 比较16进制
      expect(getHexString(new Uint8Array(cppSerializedData))).assertEqual(getHexString(new Uint8Array(SerializedData)));

      // 比较10进制
      expect(getDecimalString(new Uint8Array(cppSerializedData))).assertEqual(getDecimalString(new Uint8Array(SerializedData)));

      // 比较校验和
      expect(validateUint8Array(new Uint8Array(cppSerializedData))).assertEqual(validateUint8Array(new Uint8Array(SerializedData)));
    })
  })
}