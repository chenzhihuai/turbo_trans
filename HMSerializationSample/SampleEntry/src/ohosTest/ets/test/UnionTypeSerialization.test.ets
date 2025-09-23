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

import {
  serializersModule, UnionTypeKey
} from '@hadss/hmserialization-core';
import { json } from '@hadss/hmserialization-json';
import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it } from '@ohos/hypium';
import { Person } from 'sampleentry/ets/model/Person';
import { Child } from 'sampleentry/ets/model/polymorphic/Child';
import {
  ChildWithAdditionalGenericParameter
} from 'sampleentry/ets/model/polymorphic/ChildWithAdditionalGenericParameter';
import { Grandchild } from 'sampleentry/ets/model/polymorphic/Grandchild';
import {
  GrandchildThatRemovedGenericParameter
} from 'sampleentry/ets/model/polymorphic/GrandchildThatRemovedGenericParameter';
import { Root } from 'sampleentry/ets/model/polymorphic/Root';

type PurePrimitiveUnionType = undefined | null | boolean | number | string | bigint;
const purePrimitiveUnionTypeKey: UnionTypeKey<PurePrimitiveUnionType> =
  ['undefined', 'null', 'boolean', 'number', 'string', 'bigint'];
type PureClassUnionType = Person | Root;
const pureClassUnionTypeKey = [Person, Root];
type MixedUnionType = PurePrimitiveUnionType | PureClassUnionType;
const mixedUnionTypeKey = [...purePrimitiveUnionTypeKey, ...pureClassUnionTypeKey];

export default function UnionTypeSerialization() {
  describe('UnionTypeSerialization', () => {
    const hmjson = json({
      serializersModule: serializersModule(builder => {
        builder.polymorphic<Root, Child>(Root, Child);
      })
    });
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    });
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    });
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    });
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    });

    it('codecUndefined_viaPurePrimitiveUnionType', 0, () => {
      const encoded = hmjson.encodeToString<PurePrimitiveUnionType>(undefined, purePrimitiveUnionTypeKey);
      expect(encoded).assertEqual('null');

      const decoded = hmjson.decodeFromString<PurePrimitiveUnionType>(encoded, purePrimitiveUnionTypeKey);
      expect(decoded).assertEqual(null); // This is tricky!
    });

    it('codecNull_viaPurePrimitiveUnionType', 0, () => {
      const encoded = hmjson.encodeToString<PurePrimitiveUnionType>(null, purePrimitiveUnionTypeKey);
      expect(encoded).assertEqual('null');

      const decoded = hmjson.decodeFromString<PurePrimitiveUnionType>(encoded, purePrimitiveUnionTypeKey);
      expect(decoded).assertEqual(null);
    });

    it('codecBoolean_viaPurePrimitiveUnionType', 0, () => {
      const encoded = hmjson.encodeToString<PurePrimitiveUnionType>(true, purePrimitiveUnionTypeKey);
      expect(encoded).assertEqual('true');

      const decoded = hmjson.decodeFromString<PurePrimitiveUnionType>(encoded, purePrimitiveUnionTypeKey);
      expect(decoded).assertEqual(true);
    });

    it('codecNumber_viaPurePrimitiveUnionType', 0, () => {
      const encoded = hmjson.encodeToString<PurePrimitiveUnionType>(666, purePrimitiveUnionTypeKey);
      expect(encoded).assertEqual('666');

      const decoded = hmjson.decodeFromString<PurePrimitiveUnionType>(encoded, purePrimitiveUnionTypeKey);
      expect(decoded).assertEqual(666n); // This is tricky!
    });

    it('codecString_viaPurePrimitiveUnionType', 0, () => {
      const encoded = hmjson.encodeToString<PurePrimitiveUnionType>('Hello World', purePrimitiveUnionTypeKey);
      expect(encoded).assertEqual('"Hello World"');

      const decoded = hmjson.decodeFromString<PurePrimitiveUnionType>(encoded, purePrimitiveUnionTypeKey);
      expect(decoded).assertEqual('Hello World');
    });

    it('codecBigint_viaPurePrimitiveUnionType', 0, () => {
      const encoded = hmjson.encodeToString<PurePrimitiveUnionType>(888n, purePrimitiveUnionTypeKey);
      expect(encoded).assertEqual('888');

      const decoded = hmjson.decodeFromString<PurePrimitiveUnionType>(encoded, purePrimitiveUnionTypeKey);
      expect(decoded).assertEqual(888n);
    });

    it('codecPerson_viaPureClassUnionType', 0, () => {
      const encoded =
        hmjson.encodeToString<PureClassUnionType>(new Person(true, 16, 'Hu Tao', 1_000_000n), pureClassUnionTypeKey);
      expect(encoded).assertContain('"gender":true');
      expect(encoded).assertContain('"age":16');
      expect(encoded).assertContain('"name":"Hu Tao"');
      expect(encoded).assertContain('"money":1000000');
      expect(encoded).assertContain('"union_type":"sampleentry/ets/model/Person.ets/Person.class"');

      const decoded = hmjson.decodeFromString<PureClassUnionType>(encoded, pureClassUnionTypeKey);
      expect(decoded instanceof Person).assertEqual(true);
      const decodedPerson = decoded as Person;
      expect(decodedPerson.gender).assertEqual(true);
      expect(decodedPerson.age).assertEqual(16);
      expect(decodedPerson.name).assertEqual('Hu Tao');
      expect(decodedPerson.money).assertEqual(1_000_000n);
    });

    it('codecRoot_viaPureClassUnionType', 0, () => {
      const encoded =
        hmjson.encodeToString<PureClassUnionType>(new Root(true), pureClassUnionTypeKey);
      expect(encoded).assertContain('"rootProperty":true');
      expect(encoded).assertContain('"union_type":"sampleentry/ets/model/polymorphic/Root.ets/Root.class"');
      expect(encoded).assertContain('"polymorphic_type":"sampleentry/ets/model/polymorphic/Root.ets/Root.class"');

      const decoded = hmjson.decodeFromString<PureClassUnionType>(encoded, pureClassUnionTypeKey);
      expect(decoded instanceof Root).assertEqual(true);
      const decodedPerson = decoded as Root;
      expect(decodedPerson.rootProperty).assertEqual(true);
    });

    it('codecChild_viaPureClassUnionType', 0, () => {
      const encoded = hmjson.encodeToString<PureClassUnionType>(new Child(true, 16), pureClassUnionTypeKey);
      expect(encoded).assertContain('"rootProperty":true');
      expect(encoded).assertContain('"childProperty":16');
      expect(encoded).assertContain('"union_type":"sampleentry/ets/model/polymorphic/Root.ets/Root.class"');
      expect(encoded).assertContain('"polymorphic_type":"sampleentry/ets/model/polymorphic/Child.ets/Child.class"');

      const decoded = hmjson.decodeFromString<PureClassUnionType>(encoded, pureClassUnionTypeKey);
      expect(decoded instanceof Child).assertEqual(true);
      const decodedPerson = decoded as Child;
      expect(decodedPerson.rootProperty).assertEqual(true);
      expect(decodedPerson.childProperty).assertEqual(16);
    });

    it('codecUndefined_viaMixedUnionType', 0, () => {
      const encoded = hmjson.encodeToString<MixedUnionType>(undefined, mixedUnionTypeKey);
      expect(encoded).assertContain('null');

      const decoded = hmjson.decodeFromString<MixedUnionType>(encoded, mixedUnionTypeKey);
      expect(decoded).assertEqual(null); // This is tricky!
    });

    it('codecNull_viaMixedUnionType', 0, () => {
      const encoded = hmjson.encodeToString<MixedUnionType>(null, mixedUnionTypeKey);
      expect(encoded).assertContain('null');

      const decoded = hmjson.decodeFromString<MixedUnionType>(encoded, mixedUnionTypeKey);
      expect(decoded).assertEqual(null);
    });

    it('codecBoolean_viaMixedUnionType', 0, () => {
      const encoded = hmjson.encodeToString<MixedUnionType>(true, mixedUnionTypeKey);
      expect(encoded).assertContain('true');

      const decoded = hmjson.decodeFromString<MixedUnionType>(encoded, mixedUnionTypeKey);
      expect(decoded).assertEqual(true);
    });

    it('codecNumber_viaMixedUnionType', 0, () => {
      const encoded = hmjson.encodeToString<MixedUnionType>(666, mixedUnionTypeKey);
      expect(encoded).assertContain('666');

      const decoded = hmjson.decodeFromString<MixedUnionType>(encoded, mixedUnionTypeKey);
      expect(decoded).assertEqual(666n); // This is tricky.
    });

    it('codecString_viaMixedUnionType', 0, () => {
      const encoded = hmjson.encodeToString<MixedUnionType>('Hello World', mixedUnionTypeKey);
      expect(encoded).assertContain('"Hello World"');

      const decoded = hmjson.decodeFromString<MixedUnionType>(encoded, mixedUnionTypeKey);
      expect(decoded).assertEqual('Hello World');
    });

    it('codecBigint_viaMixedUnionType', 0, () => {
      const encoded = hmjson.encodeToString<MixedUnionType>(888n, mixedUnionTypeKey);
      expect(encoded).assertContain('888');

      const decoded = hmjson.decodeFromString<MixedUnionType>(encoded, mixedUnionTypeKey);
      expect(decoded).assertEqual(888n);
    });

    it('codecPerson_viaMixedUnionType', 0, () => {
      const encoded =
        hmjson.encodeToString<MixedUnionType>(new Person(true, 16, 'Hu Tao', 1_000_000n), mixedUnionTypeKey);
      expect(encoded).assertContain('"gender":true');
      expect(encoded).assertContain('"age":16');
      expect(encoded).assertContain('"name":"Hu Tao"');
      expect(encoded).assertContain('"money":1000000');
      expect(encoded).assertContain('"union_type":"sampleentry/ets/model/Person.ets/Person.class"');

      const decoded = hmjson.decodeFromString<MixedUnionType>(encoded, mixedUnionTypeKey);
      expect(decoded instanceof Person).assertEqual(true);
      const decodedPerson = decoded as Person;
      expect(decodedPerson.gender).assertEqual(true);
      expect(decodedPerson.age).assertEqual(16);
      expect(decodedPerson.name).assertEqual('Hu Tao');
      expect(decodedPerson.money).assertEqual(1_000_000n);
    });

    it('codecRoot_viaMixedUnionType', 0, () => {
      const encoded = hmjson.encodeToString<MixedUnionType>(new Root(true), mixedUnionTypeKey);
      expect(encoded).assertContain('"rootProperty":true');
      expect(encoded).assertContain('"union_type":"sampleentry/ets/model/polymorphic/Root.ets/Root.class"');
      expect(encoded).assertContain('"polymorphic_type":"sampleentry/ets/model/polymorphic/Root.ets/Root.class"');

      const decoded = hmjson.decodeFromString<MixedUnionType>(encoded, mixedUnionTypeKey);
      expect(decoded instanceof Root).assertEqual(true);
      const decodedPerson = decoded as Root;
      expect(decodedPerson.rootProperty).assertEqual(true);
    });

    it('codecChild_viaMixedUnionType', 0, () => {
      const encoded = hmjson.encodeToString<MixedUnionType>(new Child(true, 16), mixedUnionTypeKey);
      expect(encoded).assertContain('"rootProperty":true');
      expect(encoded).assertContain('"childProperty":16');
      expect(encoded).assertContain('"union_type":"sampleentry/ets/model/polymorphic/Root.ets/Root.class"');
      expect(encoded).assertContain('"polymorphic_type":"sampleentry/ets/model/polymorphic/Child.ets/Child.class"');

      const decoded = hmjson.decodeFromString<MixedUnionType>(encoded, mixedUnionTypeKey);
      expect(decoded instanceof Child).assertEqual(true);
      const decodedPerson = decoded as Child;
      expect(decodedPerson.rootProperty).assertEqual(true);
      expect(decodedPerson.childProperty).assertEqual(16);
    });
  });
}