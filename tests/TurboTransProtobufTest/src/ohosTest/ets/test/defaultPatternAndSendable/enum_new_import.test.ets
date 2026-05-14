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
  defaultPatternAndSendable_enum_new_import1,
  defaultPatternAndSendable_enum_new_import2
} from '@hadss/turbotransprotobufcommon';

const arkts_enum_import_test = defaultPatternAndSendable_enum_new_import1.player;


export default function BinaryFileProtobufTest() {
  describe('EnumNewImportTestProtobufTest', () => {
    // 功能1：读取二进制文件并反序列化，然后比较是否正确
    it('EnumNewImportTestReadBinaryAndDeserializeTest', 0, () => {
      // 步骤1：序列化二进制
      let expectedSimple = new arkts_enum_import_test();
      expectedSimple.id = 1002;
      expectedSimple.nickname = "游戏玩家002";
      expectedSimple.color = defaultPatternAndSendable_enum_new_import2.Color.COLOR_BLUE;
      expectedSimple.avatar = "tiger";
      expectedSimple.age = defaultPatternAndSendable_enum_new_import2.Age.AGE_TEEN;

      let fileData: ArrayBuffer = arkts_enum_import_test.encode(expectedSimple)!;

      // 步骤2：反序列化
      let deserializedSimple = new arkts_enum_import_test();

      try {
        const object = arkts_enum_import_test.decode(fileData);
        if (object !== undefined) {
          deserializedSimple = object;
        } else {
          throw Error("Error: simple decode return undefined");
        }
        console.log('Protobuf deserialization successful');
      } catch (error) {
        console.error('Protobuf deserialization failed:', error);
        expect(true).assertEqual(false);
      }

      // 步骤3：比较反序列化结果与预期值
      console.log('=== Start data comparison ===');

      // 1. 比较 int32 类型字段
      console.log('Comparing int32-type fields...');
      expect(deserializedSimple.id).assertEqual(expectedSimple.id);

      // 2. 比较 enum 类型字段
      console.log('Comparing enum-type fields...');
      expect(deserializedSimple.color!.valueOf()).assertEqual(expectedSimple.color.valueOf());
      expect(deserializedSimple.age!.valueOf()).assertEqual(expectedSimple.age.valueOf());

      // 3. 比较 string 类型字段
      console.log('Comparing string-type fields...');
      expect(deserializedSimple.nickname as string).assertEqual(expectedSimple.nickname as string);
      expect(deserializedSimple.avatar as string).assertEqual(expectedSimple.avatar as string);

      console.log('All field comparisons passed! The deserialized data matches the original data');
    });

  });
}