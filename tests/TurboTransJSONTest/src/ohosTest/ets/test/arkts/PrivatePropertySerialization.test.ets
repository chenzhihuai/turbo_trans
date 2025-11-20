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

import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it, TestType } from '@ohos/hypium';
import { TJSON } from '@hadss/turbo-trans-json';

// Scenario 1: Simple Private
import {
  SimplePrivate
} from 'turbotransjsontest/ets/private_property_test_model/scenario1_simple_private/SimplePrivate';
// Scenario 2: Complex Private
import {
  ComplexPrivate
} from 'turbotransjsontest/ets/private_property_test_model/scenario2_complex_private/ComplexPrivate';
// Scenario 3: Single Generic
import { GenericBox } from 'turbotransjsontest/ets/private_property_test_model/scenario3_single_generic/GenericBox';
// Scenario 4: Multi Generic
import { Pair } from 'turbotransjsontest/ets/private_property_test_model/scenario4_multi_generic/Pair';
// Scenario 5: Simple Inheritance
import { UserEntity } from 'turbotransjsontest/ets/private_property_test_model/scenario5_simple_inheritance/UserEntity';
// Scenario 6: Concrete Generic Inheritance
import {
  StringContainer
} from 'turbotransjsontest/ets/private_property_test_model/scenario6_concrete_generic_inheritance/StringContainer';
// Scenario 7: Partial Generic Inheritance
import {
  NumberKeyStorage
} from 'turbotransjsontest/ets/private_property_test_model/scenario7_partial_generic_inheritance/NumberKeyStorage';
// Scenario 8: New Generic Param
import {
  PagedResult
} from 'turbotransjsontest/ets/private_property_test_model/scenario8_new_generic_param/PagedResult';
// Scenario 9: Multi Level Inheritance
import { Dog } from 'turbotransjsontest/ets/private_property_test_model/scenario9_multi_level_inheritance/Dog';
// Scenario 10: Complex Generic Chain
import {
  UserRepository
} from 'turbotransjsontest/ets/private_property_test_model/scenario10_complex_generic_chain/UserRepository';
// Scenario 11: Nested Generic
import {
  NestedGeneric
} from 'turbotransjsontest/ets/private_property_test_model/scenario11_nested_generic/NestedGeneric';
// Scenario 12: Mixed Visibility
import {
  MixedVisibility
} from 'turbotransjsontest/ets/private_property_test_model/scenario12_mixed_visibility/MixedVisibility';

export default function PrivatePropertySerializationTest() {
  describe('PrivatePropertySerializationTest', () => {
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
    });
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
    });
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
    });
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
    });

    /**
     * 测试场景1: 简单类 - 仅包含私有成员
     * 验证: 私有成员的基础类型序列化
     */
    it('Scenario1_SimplePrivateTest', TestType.FUNCTION, () => {
      const obj = new SimplePrivate('John', 30, 'my-secret', 12345);

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, SimplePrivate);
      expect(jsonStr).assertContain('"name":"John"');
      expect(jsonStr).assertContain('"age":30');
      expect(jsonStr).assertContain('"secret":"my-secret"');
      expect(jsonStr).assertContain('"code":12345');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<SimplePrivate>(jsonStr, SimplePrivate);
      expect(deserialized.name).assertEqual('John');
      expect(deserialized.age).assertEqual(30);

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, SimplePrivate);
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景2: 混合类型私有成员
     * 验证: 私有成员包含复杂类型(对象、数组等)
     */
    it('Scenario2_ComplexPrivateTest', TestType.FUNCTION, () => {
      const metadata = new Map<string, string>();
      metadata.set('key1', 'value1');
      metadata.set('key2', 'value2');

      const obj = new ComplexPrivate(
        1,
        ['tag1', 'tag2', 'tag3'],
        metadata,
        true,
        BigInt(9007199254740991)
      );

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, ComplexPrivate);
      expect(jsonStr).assertContain('"id":1');
      expect(jsonStr).assertContain('"tags"');
      expect(jsonStr).assertContain('"tag1"');
      expect(jsonStr).assertContain('"tag2"');
      expect(jsonStr).assertContain('"tag3"');
      expect(jsonStr).assertContain('"metadata"');
      expect(jsonStr).assertContain('"flag":true');
      expect(jsonStr).assertContain('"amount"');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<ComplexPrivate>(jsonStr, ComplexPrivate);
      expect(deserialized.id).assertEqual(1);

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, ComplexPrivate);
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景3: 泛型类 - 单个泛型参数
     * 验证: 泛型参数作为私有成员类型
     */
    it('Scenario3_SingleGenericTest', TestType.FUNCTION, () => {
      const obj = new GenericBox<string>('StringBox', 'main-value', 'backup-value');

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, { classKey: GenericBox, genericTypes: ['string'] });
      expect(jsonStr).assertContain('"label":"StringBox"');
      expect(jsonStr).assertContain('"value":"main-value"');
      expect(jsonStr).assertContain('"backup":"backup-value"');

      // Deserialize from JSON
      const deserialized =
        TJSON.fromString<GenericBox<string>>(jsonStr, { classKey: GenericBox, genericTypes: ['string'] });
      expect(deserialized.label).assertEqual('StringBox');

      // Test with number type
      const numBox = new GenericBox<number>('NumberBox', 42, 100);
      const numJsonStr = TJSON.toString(numBox, { classKey: GenericBox, genericTypes: ['string'] });
      expect(numJsonStr).assertContain('"value":42');
      expect(numJsonStr).assertContain('"backup":100');

      const numDeserialized =
        TJSON.fromString<GenericBox<number>>(numJsonStr, { classKey: GenericBox, genericTypes: ['string'] });
      expect(numDeserialized.label).assertEqual('NumberBox');
    });

    /**
     * 测试场景4: 多泛型参数类
     * 验证: 多个泛型参数在私有成员中的使用
     */
    it('Scenario4_MultiGenericTest', TestType.FUNCTION, () => {
      const obj = new Pair<string, number>(1, 'key1', 100, [100, 200, 300]);

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, { classKey: Pair, genericTypes: ['string', 'number'] });
      expect(jsonStr).assertContain('"id":1');
      expect(jsonStr).assertContain('"key":"key1"');
      expect(jsonStr).assertContain('"value":100');
      expect(jsonStr).assertContain('"history"');
      expect(jsonStr).assertContain('100');
      expect(jsonStr).assertContain('200');
      expect(jsonStr).assertContain('300');

      // Deserialize from JSON
      const deserialized =
        TJSON.fromString<Pair<string, number>>(jsonStr, { classKey: Pair, genericTypes: ['string', 'number'] });
      expect(deserialized.id).assertEqual(1);

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, { classKey: Pair, genericTypes: ['string', 'number'] });
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景5: 简单继承 - 父类无泛型
     * 验证: 子类能访问父类私有成员
     */
    it('Scenario5_SimpleInheritanceTest', TestType.FUNCTION, () => {
      const obj = new UserEntity(
        1,
        1609459200000,
        1609545600000,
        'john_doe',
        'hashed_password_123',
        'random_salt_456'
      );

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, UserEntity);
      expect(jsonStr).assertContain('"id":1');
      expect(jsonStr).assertContain('"createdAt":1609459200000');
      expect(jsonStr).assertContain('"updatedAt":1609545600000');
      expect(jsonStr).assertContain('"username":"john_doe"');
      expect(jsonStr).assertContain('"password":"hashed_password_123"');
      expect(jsonStr).assertContain('"salt":"random_salt_456"');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<UserEntity>(jsonStr, UserEntity);
      expect(deserialized.id).assertEqual(1);
      expect(deserialized.username).assertEqual('john_doe');

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, UserEntity);
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景6: 泛型继承 - 父类有泛型,子类具体化
     * 验证: 子类完全具体化父类泛型参数
     */
    it('Scenario6_ConcreteGenericInheritanceTest', TestType.FUNCTION, () => {
      const obj = new StringContainer('MyContainer', 'data-value', 'cache-value', 'UTF-8');

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, StringContainer);
      expect(jsonStr).assertContain('"name":"MyContainer"');
      expect(jsonStr).assertContain('"data":"data-value"');
      expect(jsonStr).assertContain('"cache":"cache-value"');
      expect(jsonStr).assertContain('"encoding":"UTF-8"');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<StringContainer>(jsonStr, StringContainer);
      expect(deserialized.name).assertEqual('MyContainer');

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, StringContainer);
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景7: 泛型继承 - 父类有泛型,子类部分具体化
     * 验证: 子类保留部分泛型参数,具体化部分参数
     */
    it('Scenario7_PartialGenericInheritanceTest', TestType.FUNCTION, () => {
      const items = new Map<number, string>();
      items.set(1, 'value1');
      items.set(2, 'value2');

      const obj = new NumberKeyStorage<string>(100, items, 'default', true);

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, { classKey: NumberKeyStorage, genericTypes: ['string'] });
      expect(jsonStr).assertContain('"capacity":100');
      expect(jsonStr).assertContain('"items"');
      expect(jsonStr).assertContain('"defaultValue":"default"');
      expect(jsonStr).assertContain('"compression":true');

      // Deserialize from JSON
      const deserialized =
        TJSON.fromString<NumberKeyStorage<string>>(jsonStr, { classKey: NumberKeyStorage, genericTypes: ['string'] });
      expect(deserialized.capacity).assertEqual(100);

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, { classKey: NumberKeyStorage, genericTypes: ['string'] });
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景8: 泛型继承 - 子类新增泛型参数
     * 验证: 子类有自己的泛型参数,同时继承父类泛型
     */
    it('Scenario8_NewGenericParamTest', TestType.FUNCTION, () => {
      const metadata: bigint = 50n;
      const obj = new PagedResult<string, bigint>(
        true,
        ['item1', 'item2', 'item3'],
        1609459200000,
        metadata,
        20
      );

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, { classKey: PagedResult, genericTypes: ['string', 'bigint'] });
      expect(jsonStr).assertContain('"success":true');
      expect(jsonStr).assertContain('"data"');
      expect(jsonStr).assertContain('"item1"');
      expect(jsonStr).assertContain('"item2"');
      expect(jsonStr).assertContain('"item3"');
      expect(jsonStr).assertContain('"timestamp":1609459200000');
      expect(jsonStr).assertContain('"metadata"');
      expect(jsonStr).assertContain('"pageSize":20');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<PagedResult<string, bigint>>(jsonStr,
        { classKey: PagedResult, genericTypes: ['string', 'bigint'] });
      expect(deserialized.success).assertTrue();

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, { classKey: PagedResult, genericTypes: ['string', 'bigint'] });
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景9: 多层继承
     * 验证: 三层继承关系,每层都有私有成员
     */
    it('Scenario9_MultiLevelInheritanceTest', TestType.FUNCTION, () => {
      const obj = new Dog(
        'Buddy',
        'ACGT1234',
        true,
        'whole',
        'Golden Retriever',
        'CHIP-98765'
      );

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, Dog);
      expect(jsonStr).assertContain('"name":"Buddy"');
      expect(jsonStr).assertContain('"dna":"ACGT1234"');
      expect(jsonStr).assertContain('"warmBlooded":true');
      expect(jsonStr).assertContain('"milkType":"whole"');
      expect(jsonStr).assertContain('"breed":"Golden Retriever"');
      expect(jsonStr).assertContain('"chipId":"CHIP-98765"');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<Dog>(jsonStr, Dog);
      expect(deserialized.name).assertEqual('Buddy');
      expect(deserialized.warmBlooded).assertTrue();
      expect(deserialized.breed).assertEqual('Golden Retriever');

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, Dog);
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景10: 复杂泛型继承链
     * 验证: 多层泛型继承,泛型参数的传递和具体化
     */
    it('Scenario10_ComplexGenericChainTest', TestType.FUNCTION, () => {
      const user1 = new UserEntity(1, 1609459200000, 1609545600000, 'user1', 'pass1', 'salt1');
      const user2 = new UserEntity(2, 1609459200000, 1609545600000, 'user2', 'pass2', 'salt2');

      const cache = new Map<number, UserEntity>();
      cache.set(1, user1);
      cache.set(2, user2);

      const indexByUsername = new Map<string, number>();
      indexByUsername.set('user1', 1);
      indexByUsername.set('user2', 2);

      const obj = new UserRepository('UserRepo', cache, 3, indexByUsername);

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, UserRepository);
      expect(jsonStr).assertContain('"name":"UserRepo"');
      expect(jsonStr).assertContain('"cache"');
      expect(jsonStr).assertContain('"autoIncrement":3');
      expect(jsonStr).assertContain('"indexByUsername"');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<UserRepository>(jsonStr, UserRepository);
      expect(deserialized.name).assertEqual('UserRepo');

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, UserRepository);
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景11: 嵌套泛型私有成员
     * 验证: 私有成员类型为嵌套泛型(如 Array<Map<K, V>>)
     */
    it('Scenario11_NestedGenericTest', TestType.FUNCTION, () => {
      const map1 = new Map<string, number>();
      map1.set('a', 1);
      map1.set('b', 2);

      const map2 = new Map<string, number>();
      map2.set('c', 3);
      map2.set('d', 4);

      const groups = [map1, map2];

      const lookup = new Map<string, Array<number>>();
      lookup.set('key1', [1, 2, 3]);
      lookup.set('key2', [4, 5, 6]);

      const obj = new NestedGeneric<string, number>('nested-test', groups, lookup);

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, { classKey: NestedGeneric, genericTypes: ['string', 'number'] });
      expect(jsonStr).assertContain('"id":"nested-test"');
      expect(jsonStr).assertContain('"groups"');
      expect(jsonStr).assertContain('"lookup"');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<NestedGeneric<string, number>>(jsonStr,
        { classKey: NestedGeneric, genericTypes: ['string', 'number'] });
      expect(deserialized.id).assertEqual('nested-test');

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, { classKey: NestedGeneric, genericTypes: ['string', 'number'] });
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 测试场景12: 混合公共和私有成员
     * 验证: 大量属性混合,确保顺序和索引正确
     */
    it('Scenario12_MixedVisibilityTest', TestType.FUNCTION, () => {
      const field7 = new Map<string, number>();
      field7.set('x', 10);
      field7.set('y', 20);

      const obj = new MixedVisibility(
        'field1-value',
        42,
        true,
        'field4-value',
        99,
        ['item1', 'item2'],
        field7,
        BigInt(123456789)
      );

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, MixedVisibility);
      expect(jsonStr).assertContain('"field1":"field1-value"');
      expect(jsonStr).assertContain('"field2":42');
      expect(jsonStr).assertContain('"field3":true');
      expect(jsonStr).assertContain('"field4":"field4-value"');
      expect(jsonStr).assertContain('"field5":99');
      expect(jsonStr).assertContain('"field6"');
      expect(jsonStr).assertContain('"item1"');
      expect(jsonStr).assertContain('"item2"');
      expect(jsonStr).assertContain('"field7"');
      expect(jsonStr).assertContain('"field8"');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<MixedVisibility>(jsonStr, MixedVisibility);
      expect(deserialized.field1).assertEqual('field1-value');
      expect(deserialized.field3).assertTrue();
      expect(deserialized.field5).assertEqual(99);

      // Verify round-trip
      const jsonStr2 = TJSON.toString(deserialized, MixedVisibility);
      expect(jsonStr2).assertEqual(jsonStr);
    });

    /**
     * 边界测试: 私有成员为null的情况
     */
    it('PrivatePropertyWithNullTest', TestType.FUNCTION, () => {
      const obj = new SimplePrivate('Test', 0, '', 0);

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, SimplePrivate);
      expect(jsonStr).assertContain('"name":"Test"');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<SimplePrivate>(jsonStr, SimplePrivate);
      expect(deserialized.name).assertEqual('Test');
      expect(deserialized.age).assertEqual(0);
    });

    /**
     * 边界测试: 私有成员包含空数组和空Map
     */
    it('PrivatePropertyWithEmptyCollectionsTest', TestType.FUNCTION, () => {
      const emptyMap = new Map<string, string>();
      const obj = new ComplexPrivate(0, [], emptyMap, false, BigInt(0));

      // Serialize to JSON
      const jsonStr = TJSON.toString(obj, ComplexPrivate);
      expect(jsonStr).assertContain('"id":0');
      expect(jsonStr).assertContain('"tags":[]');
      expect(jsonStr).assertContain('"flag":false');

      // Deserialize from JSON
      const deserialized = TJSON.fromString<ComplexPrivate>(jsonStr, ComplexPrivate);
      expect(deserialized.id).assertEqual(0);
      expect((deserialized as ESObject).flag).assertFalse();
    });
  });
}