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
import { loadData } from '../../utils/convert';
import { common } from '@kit.AbilityKit';
import { getUint8ArrayChecksum } from '../../utils/Compare';

const arkts_simple_test_pb2 = defaultPatternAndNoSendable_simple_test_pb2.simple_test_pb2;


export default function javaSimpleTestPb2ProtobufTest() {
  describe('javaSimpleTestPb2ProtobufTest', () => {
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
    it('SimplePb2ReadBinaryAndDeserializeTest', 0, () => {

      // 步骤1：C++序列化二进制

      let fileData: ArrayBuffer = loadData(getContext() as common.UIAbilityContext, "SimpleTestPb2Test.bin");

      // 步骤2：反序列化
      let deserializedSimple: defaultPatternAndNoSendable_simple_test_pb2.simple_test_pb2 | undefined;

      try {
        const object = arkts_simple_test_pb2.decode(fileData);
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

      if (!deserializedSimple) {
        expect(true).assertEqual(false);
        return;
      }


      // 步骤4：比较反序列化结果与预期值
      console.log('=== 开始数据比较 ===');

      // 1. 比较 int32 类型字段
      console.log('开始比较 int32 类型字段...');
      expect(deserializedSimple.singular_int32).assertEqual(100);
      expect(deserializedSimple.optional_int32).assertEqual(200);

      const deserializedRepeatedInt32 = deserializedSimple.repeated_int32 as number[];
      expect(deserializedRepeatedInt32[0]).assertEqual(300);
      expect(deserializedRepeatedInt32[1]).assertEqual(400);

      // 2. 比较 int64 类型字段
      console.log('开始比较 int64 类型字段...');

      expect(deserializedSimple.singular_int64.toString()).assertEqual("1000");
      expect(deserializedSimple.optional_int64.toString()).assertEqual('2000');
      expect(deserializedSimple.repeated_int64[0].toString()).assertEqual('3000');
      expect(deserializedSimple.repeated_int64[1].toString()).assertEqual('4000');


      let encodeRes: ArrayBuffer | undefined;
      try {
        encodeRes = arkts_simple_test_pb2.encode(deserializedSimple);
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
    });

  });
}