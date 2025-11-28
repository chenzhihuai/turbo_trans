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
import { getAddressBookByCount, getAddressBookDecodeStr,
  GetAnyDecodeRes,
  GetAnyEncodeRes } from 'libturbotransprotobuftest.so';
import { camelCaseAndNoSendable_addressbook } from '@hadss/turbotransprotobufcommon';
import { getUint8ArrayChecksum } from '../../utils/Compare';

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

    // 功能1：C++构建any对象，any中使用tutorial.AddressBook对象序列化结果,turboTransProtobuf反序列化，并和C++
    it('AnyReadBinaryAndDeserializeTest', 0, () => {


      let fileData: ArrayBuffer = GetAnyEncodeRes();

      // 步骤2：反序列化
      let deserializedAny = new any.google.protobuf.Any();

      try {
        const object = any.google.protobuf.Any.decode(fileData);
        if (object !== undefined) {
          deserializedAny = object;
        } else {
          throw Error("Error: any decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }
      expect(deserializedAny.typeUrl).assertEqual("type.googleapis.com/tutorial.AddressBook");
      if (!deserializedAny.value) {
        console.error('Protobuf 反序列化失败:');
        expect(true).assertEqual(false);
        return;
      }
      const addressDecodeRes =
        camelCaseAndNoSendable_addressbook.tutorial.AddressBook.decode(deserializedAny.value.buffer as ArrayBuffer);

      const jsonRet = getAddressBookDecodeStr(deserializedAny.value.buffer);
      let expectedAny: ESObject = JSON.parse(jsonRet);
      // 步骤4：比较反序列化结果与预期值
      console.log('=== 开始数据比较 ===', expectedAny);
      if (!addressDecodeRes || !addressDecodeRes.people) {
        console.error('Protobuf 反序列化失败:');
        expect(true).assertEqual(false);
        return;
      }
      for (let i = 0; i < addressDecodeRes.people.length; i++) {
        expect(addressDecodeRes.people[i].email).assertEqual(expectedAny["people"][i]["email"]);
        expect(addressDecodeRes.people[i].id).assertEqual(expectedAny["people"][i]["id"]);
        expect(addressDecodeRes.people[i].insertTime).assertEqual(expectedAny["people"][i]["insertTime"]);
        expect(addressDecodeRes.people[i].name).assertEqual(expectedAny["people"][i]["name"]);
        for (let j = 0; j < addressDecodeRes.people[i].historyCallTime.length; j++) {
          const element = addressDecodeRes.people[i].historyCallTime[j];
          const cppElement: ESObject = expectedAny["people"][i]["historyCallTime"][j];
          expect(element).assertEqual(cppElement);
        }

        for (let j = 0; j < addressDecodeRes.people[i].phones.length; j++) {
          const element = addressDecodeRes.people[i].phones[j];
          const cppElement: ESObject = expectedAny["people"][i]["phones"][j];
          expect(element.number).assertEqual(cppElement["number"]);
          expect(element.type).assertEqual(cppElement["type"]);
        }
      }
      console.log('所有字段比较通过！反序列化数据与原数据一致');
    });

    // 功能2：arkts序列化，C++反序列化，并返回反序列化数据是否丢失
    it('AnySerializeToBinaryTest', 0, () => {

      const count = 10;
      const data = getAddressBookByCount(count, 0);
      if (!data) {
        console.error('Protobuf构造数据失败');
        expect(true).assertEqual(false);
        return;
      }

      let arktsData = new any.google.protobuf.Any();

      arktsData.typeUrl = camelCaseAndNoSendable_addressbook.tutorial.AddressBook.getTypeUrl();
      arktsData.value = new Uint8Array(data);
      console.log("测试数据构造完成");
      const encodeRes = any.google.protobuf.Any.encode(arktsData);
      if (!encodeRes) {
        console.error('Protobuf序列化失败');
        expect(true).assertEqual(false);
        return;
      }
      const cppDecodeRes1 = getAddressBookDecodeStr(data);
      const cppDecodeRes2 = GetAnyDecodeRes(encodeRes);

      expect(cppDecodeRes1).assertEqual(cppDecodeRes2);

    });
  });
}