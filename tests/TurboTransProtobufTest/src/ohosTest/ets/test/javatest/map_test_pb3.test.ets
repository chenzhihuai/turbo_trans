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
import {
  defaultPatternAndNoSendable_enum_test_pb3,
  defaultPatternAndNoSendable_map_test_pb3
} from '@hadss/turbotransprotobufcommon';
import { GetMapTestPb3EncodeRes, GetMapTestPb3DecodeRes } from 'libturbotransprotobuftest.so';
import { loadData } from '../../utils/convert';
import { getUint8ArrayChecksum, IsDoubleEqual, IsFloatEqual } from '../../utils/Compare';
import { common } from '@kit.AbilityKit';

const arkts_map_test_pb3 = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3;


export default function javaMapTestPb3ProtobufTest() {
  describe('javaMapTestPb3ProtobufTest', () => {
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
      let fileData: ArrayBuffer = loadData(getContext() as common.UIAbilityContext, "MapTestPb3Test.bin");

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

      expect(deserializedMap.map_int32_int32.get(1))
        .assertEqual(100);
      expect(deserializedMap.map_int32_int32.get(2))
        .assertEqual(200);
      expect(deserializedMap.map_int64_int64.get(1000))
        .assertEqual(10000);
      expect(deserializedMap.map_int64_int64.get(2000))
        .assertEqual(20000);
      expect(deserializedMap.map_uint32_uint32.get(10))
        .assertEqual(100);
      expect(deserializedMap.map_uint32_uint32.get(20))
        .assertEqual(200);
      expect(deserializedMap.map_uint64_uint64.get(100))
        .assertEqual(1000);
      expect(deserializedMap.map_uint64_uint64.get(200))
        .assertEqual(2000);
      expect(deserializedMap.map_sint32_sint32.get(-1))
        .assertEqual(-10);
      expect(deserializedMap.map_sint32_sint32.get(-2))
        .assertEqual(-20);
      expect(deserializedMap.map_sint64_sint64.get(-100))
        .assertEqual(-1000);
      expect(deserializedMap.map_sint64_sint64.get(-200))
        .assertEqual(-2000);
      expect(deserializedMap.map_fixed32_fixed32.get(1000))
        .assertEqual(10000);
      expect(deserializedMap.map_fixed32_fixed32.get(2000))
        .assertEqual(20000);
      expect(deserializedMap.map_fixed64_fixed64.get(10000))
        .assertEqual(100000);
      expect(deserializedMap.map_fixed64_fixed64.get(20000))
        .assertEqual(200000);
      expect(deserializedMap.map_sfixed32_sfixed32.get(-1000))
        .assertEqual(-10000);
      expect(deserializedMap.map_sfixed32_sfixed32.get(-2000))
        .assertEqual(-20000);
      expect(deserializedMap.map_sfixed64_sfixed64.get(-10000))
        .assertEqual(-100000);
      expect(deserializedMap.map_sfixed64_sfixed64.get(-20000))
        .assertEqual(-200000);

      expect(deserializedMap.map_bool_bool.get(true))
        .assertEqual(false);
      expect(deserializedMap.map_bool_bool.get(false))
        .assertEqual(true);

      expect(deserializedMap.map_string_string.get("key1"))
        .assertEqual("value1");
      expect(deserializedMap.map_string_string.get("key2"))
        .assertEqual("value2");

      let map_string_float_float_key1_value = deserializedMap.map_string_float.get("float_key1");
      if (!map_string_float_float_key1_value) {
        console.log("can not find float_key1");
        expect(true)
          .assertEqual(false);
        return;
      }
      expect(IsFloatEqual(map_string_float_float_key1_value, 1.1))
        .assertEqual(true);
      const map_string_float_value_float_key2 = deserializedMap.map_string_float.get("float_key2");
      if (!map_string_float_value_float_key2) {
        console.log("can not find float_key1");
        expect(true)
          .assertEqual(false);
        return;
      }
      expect(IsFloatEqual(map_string_float_value_float_key2, 2.2))
        .assertEqual(true);

      const map_string_double_double_key1 = deserializedMap.map_string_double.get("double_key1");
      if (!map_string_double_double_key1) {
        console.log("can not find map_string_double_double_key1");
        expect(true)
          .assertEqual(false);
        return;
      }
      expect(IsDoubleEqual(map_string_double_double_key1, 11.11))
        .assertEqual(true);

      const map_string_double_double_key2 = deserializedMap.map_string_double.get("double_key2");
      if (!map_string_double_double_key2) {
        console.log("can not find map_string_double_double_key2");
        expect(true)
          .assertEqual(false);
        return;
      }
      expect(IsDoubleEqual(map_string_double_double_key2, 22.22))
        .assertEqual(true);
      let encodeRes: ArrayBuffer | undefined;
      try {
        encodeRes = arkts_map_test_pb3.encode(deserializedMap);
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