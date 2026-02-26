/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
  defaultPatternAndNoSendable_namespace_test_pb1,
  defaultPatternAndNoSendable_namespace_test_pb2,
  defaultPatternAndNoSendable_namespace_test_pb3
} from '@hadss/turbotransprotobufcommon';

const arkts_namespace_test_pb1 = defaultPatternAndNoSendable_namespace_test_pb1.outermost_layer.bullet;

export default function BinaryFileProtobufTest() {
  describe('NamespaceTestPb1ProtobufTest', () => {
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
    it('NamespaceTestPb1tReadBinaryAndDeserializeTest', 0, () => {

      // 步骤1：序列化二进制
      // 实例化嵌套的 userInfo 对象
      let userInfoObj = new defaultPatternAndNoSendable_namespace_test_pb2.test1.test2.userInfo();
      userInfoObj.nickname = "张三";
      userInfoObj.avatar_url = "http://example.com/avatar.png";
      userInfoObj.vip_level = 5;
      userInfoObj.is_admin = false;
      // 实例化嵌套的 bulletBatch 对象
      let batchObj = new defaultPatternAndNoSendable_namespace_test_pb3.test3.bulletBatch();
      batchObj.room_id = "002";
      batchObj.batch_time = 20260225;
      batchObj.total_count = 100;
      batchObj.has_more = true;
      // 实例化最外层的 bullet 对象
      let expectedSimple = new arkts_namespace_test_pb1();
      expectedSimple.bullet_id = '001';
      expectedSimple.room_id = '002';
      expectedSimple.user_id = '003';
      expectedSimple.send_time = 20260225;
      expectedSimple.content = '666';
      expectedSimple.bullet_userInfo = userInfoObj;
      expectedSimple.bullet_Batch = batchObj;

      let fileData: ArrayBuffer = arkts_namespace_test_pb1.encode(expectedSimple)!;

      // 步骤2：反序列化
      let deserializedSimple = new arkts_namespace_test_pb1();

      try {
        const object = arkts_namespace_test_pb1.decode(fileData);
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

      // 步骤3：比较反序列化结果与预期值
      console.log('=== 开始数据比较 ===');

      // 1. 比较 int32 类型字段
      console.log('开始比较 int32 类型字段...');
      expect(deserializedSimple.bullet_userInfo?.vip_level).assertEqual(expectedSimple.bullet_userInfo?.vip_level);
      expect(deserializedSimple.bullet_Batch?.total_count).assertEqual(expectedSimple.bullet_Batch?.total_count);


      // 2. 比较 int64 类型字段
      console.log('开始比较 int64 类型字段...');
      expect(deserializedSimple.send_time!.toString()).assertEqual(BigInt(expectedSimple.send_time)?.toString());
      expect(deserializedSimple.bullet_Batch!.batch_time!.toString()).assertEqual(BigInt(expectedSimple.bullet_Batch?.batch_time)?.toString());

      // 3. 比较 bool 类型字段
      console.log('开始比较 bool 类型字段...');
      expect(deserializedSimple.bullet_userInfo?.is_admin as boolean).assertEqual(expectedSimple.bullet_userInfo?.is_admin as boolean);
      expect(deserializedSimple.bullet_Batch?.has_more as boolean).assertEqual(expectedSimple.bullet_Batch?.has_more as boolean);


      // 4. 比较 string 类型字段
      console.log('开始比较 string 类型字段...');
      expect(deserializedSimple.bullet_id as string).assertEqual(expectedSimple.bullet_id as string);
      expect(deserializedSimple.room_id as string).assertEqual(expectedSimple.room_id as string);
      expect(deserializedSimple.user_id as string).assertEqual(expectedSimple.user_id as string);
      expect(deserializedSimple.content as string).assertEqual(expectedSimple.content as string);
      expect(deserializedSimple.bullet_userInfo?.nickname as string).assertEqual(expectedSimple.bullet_userInfo?.nickname as string);
      expect(deserializedSimple.bullet_userInfo?.avatar_url as string).assertEqual(expectedSimple.bullet_userInfo?.avatar_url as string);
      expect(deserializedSimple.bullet_Batch?.room_id as string).assertEqual(expectedSimple.bullet_Batch?.room_id as string);

      console.log('所有字段比较通过！反序列化数据与原数据一致');
    });

  });
}