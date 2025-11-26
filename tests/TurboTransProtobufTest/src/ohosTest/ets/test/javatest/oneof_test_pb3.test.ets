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
import { loadData } from '../../utils/convert';
import { common } from '@kit.AbilityKit';
import { getUint8ArrayChecksum } from '../../utils/Compare';

const arkts_oneof_test_pb3 = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3;
const arkts_oneof_test_pb3_message = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_message;
const arkts_oneof_test_pb3_enum = defaultPatternAndNoSendable_oneof_test_pb3.oneof_test_pb3_enum;


export default function javaOneofTestPb3ProtobufTest() {
  describe('javaOneofTestPb3ProtobufTest', () => {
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
    it('OneofPb3ReadBinaryAndDeserializeTest', 0, () => {

      // 步骤1：C++序列化二进制
      let fileData: ArrayBuffer = loadData(getContext() as common.UIAbilityContext, "OneofTestPb3Test.bin");

      // 步骤2：反序列化
      let deserializedOneof = new arkts_oneof_test_pb3();

      try {
        const object = arkts_oneof_test_pb3.decode(fileData);
        if(object !== undefined){
          deserializedOneof = object;
        } else {
          throw Error("Error: oneof decode return undefined");
        }
        console.log('Protobuf 反序列化成功');
      } catch (error) {
        console.error('Protobuf 反序列化失败:', error);
        expect(true).assertEqual(false);
      }

      expect(deserializedOneof.string_int32)
        .assertEqual(123);
      let encodeRes: ArrayBuffer | undefined;
      try {
        encodeRes = arkts_oneof_test_pb3.encode(deserializedOneof);
      } catch (error) {
        console.error('Protobuf 序列化失败:', error);
        expect(true).assertEqual(false);
      }
      if (!encodeRes) {
        console.error('Protobuf 序列化失败 encode is undefined');
        expect(true).assertEqual(false);
        return;
      }
      expect(getUint8ArrayChecksum(new Uint8Array(encodeRes)))
        .assertEqual(getUint8ArrayChecksum(new Uint8Array(fileData)));

    })


  })
}