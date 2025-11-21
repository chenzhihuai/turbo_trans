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
import { TJSON } from '@hadss/turbo-trans-json';
import { describe, expect, it } from '@ohos/hypium';
import {
  DataWithMultiDimensionalArray,
  UserWithMixedProperties,
  UserWithPlainValueArray,
  UserWithPlainValueObject
} from 'turbotransjsontest/ets/model/PlainValueModels';

export default function PlainValueTest() {
  describe('PlainValueTest', () => {
    /**
     * 测试场景1: 二维数组使用 @PlainValue - 正常情况
     * 验证：数组中所有元素都是数字时，直接使用原始数组
     */
    it('deserialize2DArrayWithPlainValue_allNumbers_shouldUseRawArray', 0, () => {
      const json = '{"id":"user123","favoriteRouteCoordinates":[[12.34,56.78],[90.12,34.56]]}';
      const user = TJSON.fromString<UserWithPlainValueArray>(json, UserWithPlainValueArray);

      // 验证基本属性
      expect(user.id).assertEqual('user123');
      expect(user.favoriteRouteCoordinates.length).assertEqual(2);

      // 验证数组内容
      expect(user.favoriteRouteCoordinates[0][0]).assertEqual(12.34);
      expect(user.favoriteRouteCoordinates[0][1]).assertEqual(56.78);
      expect(user.favoriteRouteCoordinates[1][0]).assertEqual(90.12);
      expect(user.favoriteRouteCoordinates[1][1]).assertEqual(34.56);
    });

    /**
     * 测试场景2: 二维数组使用 @PlainValue - 混合类型
     * 验证：由于使用 @PlainValue，JSON 中的字符串不会被转换，直接保留
     * 这是 @PlainValue 的核心行为：跳过类型转换
     */
    it('deserialize2DArrayWithPlainValue_mixedTypes_shouldKeepOriginalTypes', 0, () => {
      const json = '{"id":"user456","favoriteRouteCoordinates":[[12.34,56.78],["12.34","56.78"]]}';
      const user = TJSON.fromString<UserWithPlainValueArray>(json, UserWithPlainValueArray);

      // 第一组坐标是数字
      expect(user.favoriteRouteCoordinates[0][0]).assertEqual(12.34);
      expect(typeof user.favoriteRouteCoordinates[0][0]).assertEqual('number');

      // 第二组坐标是字符串（由于 @PlainValue，不会转换类型）
      expect(user.favoriteRouteCoordinates[1][0]).assertEqual('12.34');
      expect(typeof user.favoriteRouteCoordinates[1][0]).assertEqual('string');
    });

    /**
     * 测试场景3: 对象使用 @PlainValue
     * 验证：equipment 是简单对象，可以访问属性但不能调用方法
     */
    it('deserializeObjectWithPlainValue_shouldAccessPropertiesOnly', 0, () => {
      const json = '{"id":"user789","equipment":{"name":"sword","function":"attack"}}';
      const user = TJSON.fromString<UserWithPlainValueObject>(json, UserWithPlainValueObject);

      // 验证可以访问属性
      expect(user.id).assertEqual('user789');
      expect(user.equipment.name).assertEqual('sword');
      expect(user.equipment.function).assertEqual('attack');

      // 验证无法调用方法（由于使用了 @PlainValue，equipment 是简单对象）
      let exceptionThrown = false;
      try {
        user.equipment.use();
      } catch (e) {
        // 预期会抛出异常，因为简单对象没有 use() 方法
        exceptionThrown = true;
      }
      expect(exceptionThrown).assertTrue();
    });

    /**
     * 测试场景4: 混合使用 @PlainValue
     * 验证：部分属性正常序列化，部分属性使用 PlainValue
     */
    it('deserializeMixedProperties_shouldHandleCorrectly', 0, () => {
      const json = `{
        "id":"mixed123",
        "primaryEquipment":{"name":"shield","function":"defend"},
        "skillMatrix":[[1,2,3],[4,5,6]],
        "secondaryEquipment":{"name":"bow","function":"ranged"}
      }`;
      const user = TJSON.fromString<UserWithMixedProperties>(json, UserWithMixedProperties);

      // 验证基本属性
      expect(user.id).assertEqual('mixed123');

      // 验证正常序列化的对象（可以调用方法）
      expect(user.primaryEquipment.name).assertEqual('shield');
      expect(user.primaryEquipment.use()).assertEqual('Using shield for defend');

      // 验证 PlainValue 数组
      expect(user.skillMatrix[0][0]).assertEqual(1);
      expect(user.skillMatrix[1][2]).assertEqual(6);

      // 验证 PlainValue 对象（只能访问属性）
      expect(user.secondaryEquipment.name).assertEqual('bow');
      expect(user.secondaryEquipment.function).assertEqual('ranged');
    });

    /**
     * 测试场景5: 三维数组使用 @PlainValue
     * 验证：多维嵌套数组的性能优化场景
     */
    it('deserialize3DArrayWithPlainValue_shouldPreserveStructure', 0, () => {
      const json = '{"name":"spatial","spatialData":[[[1,2],[3,4]],[[5,6],[7,8]]]}';
      const data = TJSON.fromString<DataWithMultiDimensionalArray>(json, DataWithMultiDimensionalArray);

      expect(data.name).assertEqual('spatial');
      expect(data.spatialData.length).assertEqual(2);
      expect(data.spatialData[0][0][0]).assertEqual(1);
      expect(data.spatialData[0][0][1]).assertEqual(2);
      expect(data.spatialData[1][1][0]).assertEqual(7);
      expect(data.spatialData[1][1][1]).assertEqual(8);
    });

    /**
     * 测试场景6: 空数组使用 @PlainValue
     * 验证：边界情况处理
     */
    it('deserializeEmptyArrayWithPlainValue_shouldHandleCorrectly', 0, () => {
      const json = '{"id":"empty","favoriteRouteCoordinates":[]}';
      const user = TJSON.fromString<UserWithPlainValueArray>(json, UserWithPlainValueArray);

      expect(user.id).assertEqual('empty');
      expect(user.favoriteRouteCoordinates.length).assertEqual(0);
    });

    /**
     * 测试场景7: 序列化测试 - @PlainValue 不影响序列化
     * 验证：@PlainValue 只影响反序列化，序列化保持正常
     */
    it('serializeWithPlainValue_shouldWorkNormally', 0, () => {
      const user = new UserWithPlainValueArray('serialize123', [[1.1, 2.2], [3.3, 4.4]]);
      const json = TJSON.toString(user);

      expect(json).assertEqual('{"id":"serialize123","favoriteRouteCoordinates":[[1.1,2.2],[3.3,4.4]]}');
    });

    /**
     * 测试场景8: 往返测试（序列化 -> 反序列化）
     * 验证：完整的序列化和反序列化流程
     */
    it('roundTripWithPlainValue_shouldPreserveData', 0, () => {
      const original = new UserWithPlainValueArray('roundtrip', [[10.5, 20.5], [30.5, 40.5]]);
      const json = TJSON.toString(original);
      const deserialized = TJSON.fromString<UserWithPlainValueArray>(json, UserWithPlainValueArray);

      expect(deserialized.id).assertEqual(original.id);
      expect(deserialized.favoriteRouteCoordinates.length).assertEqual(original.favoriteRouteCoordinates.length);
      expect(deserialized.favoriteRouteCoordinates[0][0]).assertEqual(original.favoriteRouteCoordinates[0][0]);
      expect(deserialized.favoriteRouteCoordinates[1][1]).assertEqual(original.favoriteRouteCoordinates[1][1]);
    });

    /**
     * 测试场景9: undefined 值处理
     * 验证：当属性值为 undefined 时的处理
     */
    it('deserializeUndefinedWithPlainValue_shouldHandleCorrectly', 0, () => {
      const json = '{"id":"undefined_test"}';
      const user = TJSON.fromString<UserWithPlainValueArray>(json, UserWithPlainValueArray);

      expect(user.id).assertEqual('undefined_test');
      // favoriteRouteCoordinates 应该使用默认值
      expect(user.favoriteRouteCoordinates.length).assertEqual(0);
    });

    /**
     * 测试场景10: 大数组性能测试（概念验证）
     * 验证：@PlainValue 对大数组的处理
     */
    it('deserializeLargeArrayWithPlainValue_shouldWork', 0, () => {
      // 构造一个较大的数组 JSON
      const coordinates: string[] = [];
      for (let i = 0; i < 100; i++) {
        coordinates.push(`[${i},${i + 1}]`);
      }
      const json = `{"id":"large","favoriteRouteCoordinates":[${coordinates.join(',')}]}`;

      const user = TJSON.fromString<UserWithPlainValueArray>(json, UserWithPlainValueArray);

      expect(user.id).assertEqual('large');
      expect(user.favoriteRouteCoordinates.length).assertEqual(100);
      expect(user.favoriteRouteCoordinates[0][0]).assertEqual(0);
      expect(user.favoriteRouteCoordinates[99][0]).assertEqual(99);
    });
  });
}
