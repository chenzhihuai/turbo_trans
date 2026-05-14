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
  defaultPatternAndNoSendable_stackoverflow_test
} from '@hadss/turbotransprotobufcommon';

const arkts_stackoverflow_test = defaultPatternAndNoSendable_stackoverflow_test.location.Place;

export default function BinaryFileProtobufTest() {
  describe('StackoverflowTestProtobufTest', () => {
    // 功能1：读取二进制文件并反序列化，然后比较是否正确
    it('StackoverflowTestReadBinaryAndDeserializeTest', 0, () => {

      // 步骤1：序列化二进制
      let subCondition_first = new defaultPatternAndNoSendable_stackoverflow_test.location.Condition();
      subCondition_first.condition_name = "温度大于25摄氏度";
      subCondition_first.sub_conditions = [];
      subCondition_first.is_effective = true;

      let subCondition_second = new defaultPatternAndNoSendable_stackoverflow_test.location.Condition();
      subCondition_second.condition_name = "湿度小于百分之六十";
      subCondition_second.sub_conditions = [];
      subCondition_second.is_effective = false;

      let conditionRule = new defaultPatternAndNoSendable_stackoverflow_test.location.Condition();
      conditionRule.condition_name = "地方生效条件";
      conditionRule.sub_conditions = [subCondition_first, subCondition_second];
      conditionRule.is_effective = true;

      let expectedSimple = new arkts_stackoverflow_test();
      expectedSimple.place_name = "地方";
      expectedSimple.condition_rule = conditionRule;
      expectedSimple.is_enabled = true;
      expectedSimple.priority = 10;
      expectedSimple.region_code = "112233";

      let fileData: ArrayBuffer = arkts_stackoverflow_test.encode(expectedSimple)!;

      // 步骤2：反序列化
      let deserializedSimple = new arkts_stackoverflow_test();

      try {
        const object = arkts_stackoverflow_test.decode(fileData);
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
      expect(deserializedSimple.priority).assertEqual(expectedSimple.priority);

      // 2. 比较 bool 类型字段
      console.log('Comparing bool-type fields...');
      expect(deserializedSimple.is_enabled as boolean).assertEqual(expectedSimple.is_enabled as boolean);
      expect(deserializedSimple.condition_rule?.is_effective as boolean).assertEqual(expectedSimple.condition_rule?.is_effective as boolean);
      expect(deserializedSimple.condition_rule?.sub_conditions[0].is_effective as boolean).assertEqual(expectedSimple.condition_rule?.sub_conditions[0].is_effective as boolean);
      expect(deserializedSimple.condition_rule?.sub_conditions[1].is_effective as boolean).assertEqual(expectedSimple.condition_rule?.sub_conditions[1].is_effective as boolean);

      // 3. 比较 string 类型字段
      console.log('Comparing string-type fields...');
      expect(deserializedSimple.place_name as string).assertEqual(expectedSimple.place_name as string);
      expect(deserializedSimple.region_code as string).assertEqual(expectedSimple.region_code as string);
      expect(deserializedSimple.condition_rule?.condition_name as string).assertEqual(expectedSimple.condition_rule?.condition_name as string);
      expect(deserializedSimple.condition_rule?.sub_conditions[0].condition_name as string).assertEqual(expectedSimple.condition_rule?.sub_conditions[0].condition_name as string);
      expect(deserializedSimple.condition_rule?.sub_conditions[1].condition_name as string).assertEqual(expectedSimple.condition_rule?.sub_conditions[1].condition_name as string);

      console.log('All field comparisons passed! The deserialized data matches the original data');
    });

  });
}