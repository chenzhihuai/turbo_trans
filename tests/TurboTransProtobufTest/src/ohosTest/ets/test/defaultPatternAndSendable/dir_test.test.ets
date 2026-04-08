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

import { describe, it, expect } from '@ohos/hypium';
import {
  defaultPatternAndSendable_dir_test1,
  defaultPatternAndSendable_dir_test2,
  defaultPatternAndSendable_dir_test3
} from '@hadss/turbotransprotobufcommon';

const arkts_dir_test1 = defaultPatternAndSendable_dir_test1.playerProfile;
const arkts_dir_test2 = defaultPatternAndSendable_dir_test2.GameRole;
const arkts_dir_test3 = defaultPatternAndSendable_dir_test3.ItemInfo;

export default function BinaryFileProtobufTest() {
  describe('DirTestProtobufTest', () => {
    // 功能1：读取二进制文件并反序列化，然后比较是否正确
    it('DirTestReadBinaryAndDeserializeTest', 0, () => {
      // 步骤1：序列化二进制
      let roleInfo = new arkts_dir_test2();
      roleInfo.level = 88;
      roleInfo.job = 'Warrior'
      roleInfo.power = 300;

      let itemObj = new arkts_dir_test3();
      itemObj.item_id = 1007;
      itemObj.item_name = "MagicSword";
      itemObj.count = 1;

      let expectedSimple = new arkts_dir_test1();
      expectedSimple.id = 2007;
      expectedSimple.nickname = 'Lisa';
      expectedSimple.gameRole = roleInfo;
      expectedSimple.itemInfo = itemObj;

      let fileData: ArrayBuffer = arkts_dir_test1.encode(expectedSimple)!;

      // 步骤2：反序列化
      let deserializedSimple = new arkts_dir_test1();

      try {
        const object = arkts_dir_test1.decode(fileData);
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
      expect(deserializedSimple.id).assertEqual(expectedSimple.id);
      expect(deserializedSimple.gameRole?.level).assertEqual(expectedSimple.gameRole.level);
      expect(deserializedSimple.gameRole?.power).assertEqual(expectedSimple.gameRole.power);
      expect(deserializedSimple.itemInfo?.item_id).assertEqual(expectedSimple.itemInfo.item_id);
      expect(deserializedSimple.itemInfo?.count).assertEqual(expectedSimple.itemInfo.count);

      // 2. 比较 string 类型字段
      console.log('开始比较 string 类型字段...');
      expect(deserializedSimple.nickname as string).assertEqual(expectedSimple.nickname as string);
      expect(deserializedSimple.profession as string).assertEqual(expectedSimple.profession as string);
      expect(deserializedSimple.gameRole?.job as string).assertEqual(expectedSimple.gameRole.job as string);
      expect(deserializedSimple.itemInfo?.item_name as string).assertEqual(expectedSimple.itemInfo.item_name as string);

      console.log('所有字段比较通过！反序列化数据与原数据一致');
    });

  });
}