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

import { SerializationError, SerializationErrorCodes } from '@hadss/hmserialization-core';
import { HMJSON } from '@hadss/hmserialization-json';
import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it } from '@ohos/hypium';
import { GroupOwner } from 'sampleentry/ets/model/GroupOwner';
import { Person } from 'sampleentry/ets/model/Person';
import { PersonWithDefaults } from 'sampleentry/ets/model/PersonWithDefaults';
import { Place } from 'sampleentry/ets/model/Place';

export default function GenericSerialization() {
  describe('GenericSerialization', () => {
    const hmjson = HMJSON;
    const toEncode = createToEncode();
    const toDecode = getToDecode();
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

    it('encodeToEncode_withoutTypeInfo_throwTypeInfoIncompleteError', 0, () => {
      try {
        hmjson.encodeToString<GroupOwner<PersonWithDefaults, Person>>(toEncode);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.TYPE_INFO_INCOMPLETE);
        expect(e.message).assertContain(`requires 2 serializer parameter(s)`);
        expect(e.message).assertContain(`but got 0`);
      }
    });

    it('encodeToEncode_withoutGenericTypeInfo_throwTypeInfoIncompleteError', 0, () => {
      try {
        hmjson.encodeToString<GroupOwner<PersonWithDefaults, Person>>(toEncode, GroupOwner);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.TYPE_INFO_INCOMPLETE);
        expect(e.message).assertContain(`requires 2 serializer parameter(s)`);
        expect(e.message).assertContain(`but got 0`);
      }
    });

    it('encodeToEncode_with1GenericTypeInfo_throwTypeInfoIncompleteError', 0, () => {
      try {
        hmjson.encodeToString<GroupOwner<PersonWithDefaults, Person>>(toEncode,
          { classKey: GroupOwner, genericTypes: [PersonWithDefaults] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.TYPE_INFO_INCOMPLETE);
        expect(e.message).assertContain(`requires 2 serializer parameter(s)`);
        expect(e.message).assertContain(`but got 1`);
      }
    });

    it('encodeToEncode_with2GenericTypeInfo_success', 0, () => {
      const encoded = hmjson.encodeToString<GroupOwner<PersonWithDefaults, Person>>(
        toEncode, { classKey: GroupOwner, genericTypes: [PersonWithDefaults, Person] });
      expect(encoded).assertContain('"owner":{"gender":true,"age":32,"name":"Team Leader","money":888888888}');
      expect(encoded).assertContain('"group":[' +
        '{"gender":true,"age":28,"name":"Member 1","money":100000},' +
        '{"gender":false,"age":48,"name":"EliteMember 4","money":1000000000}' +
        ']');
      expect(encoded).assertContain('"group2":[' +
        '{"gender":true,"age":28,"name":"Member 1","money":100000},' +
        '{"gender":false,"age":48,"name":"EliteMember 4","money":1000000000}' +
        ']');
      expect(encoded).assertContain('"bar":[' +
        '{"gender":true,"age":8,"name":"Friend 1","money":5},' +
        '{"gender":true,"age":8,"name":"Friend 1","money":5}' +
        ']');
      expect(encoded).assertContain('"foo":{' +
        '"chongqing":{"country":"中国","province":"","city":"重庆"},' +
        '"wuhan":{"country":"中国","province":"湖北","city":"武汉"},' +
        '"nyc":{"country":"USA","province":"State of New York","city":"New York City"}' +
        '}');
    });

    it('decodeToDecode_withoutTypeInfo_throwTypeInfoIncompleteError', 0, () => {
      try {
        hmjson.decodeFromString<GroupOwner<PersonWithDefaults, Person>>(toDecode, GroupOwner);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.TYPE_INFO_INCOMPLETE);
        expect(e.message).assertContain(`requires 2 serializer parameter(s)`);
        expect(e.message).assertContain(`but got 0`);
      }
    });

    it('decodeToDecode_with1TypeInfo_throwTypeInfoIncompleteError', 0, () => {
      try {
        hmjson.decodeFromString<GroupOwner<PersonWithDefaults, Person>>(
          toDecode, { classKey: GroupOwner, genericTypes: [PersonWithDefaults] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.TYPE_INFO_INCOMPLETE);
        expect(e.message).assertContain(`requires 2 serializer parameter(s)`);
        expect(e.message).assertContain(`but got 1`);
      }
    });

    it('decodeToDecode_with2GenericTypeInfo_success', 0, () => {
      const decoded = hmjson.decodeFromString<GroupOwner<PersonWithDefaults, Person>>(
        toDecode, { classKey: GroupOwner, genericTypes: [PersonWithDefaults, Person] }
      );
      expect(decoded.owner.gender).assertEqual(true);
      expect(decoded.owner.age).assertEqual(5);
      expect(decoded.owner.name).assertEqual('Boss');
      expect(decoded.owner.money).assertEqual(50n);
      expect(decoded.group.length).assertEqual(1);
      expect(decoded.group[0].gender).assertEqual(true);
      expect(decoded.group[0].age).assertEqual(1);
      expect(decoded.group[0].name).assertEqual('Minion 1');
      expect(decoded.group[0].money).assertEqual(5n);
      expect(decoded.group2.length).assertEqual(1);
      expect(decoded.group2[0].gender).assertEqual(false);
      expect(decoded.group2[0].age).assertEqual(2);
      expect(decoded.group2[0].name).assertEqual('Stronger minion 2');
      expect(decoded.group2[0].money).assertEqual(10n);
      expect(decoded.bar.size).assertEqual(2);
      for (const barItem of decoded.bar) {
        expect(barItem.gender).assertEqual(true);
        expect(barItem.age).assertEqual(45);
        expect(barItem.name).assertEqual('Father');
        expect(barItem.money).assertEqual(500_000n);
      }
      expect(decoded.foo.size).assertEqual(2);
      for (const fooItem of decoded.foo) {
        switch (fooItem[0]) {
          case 'dungeon':
            expect(fooItem[1].country).assertEqual('');
            expect(fooItem[1].province).assertEqual('');
            expect(fooItem[1].city).assertEqual('dungeon');
            break;
          case 'castle':
            expect(fooItem[1].country).assertEqual('magic world');
            expect(fooItem[1].province).assertEqual('magic land');
            expect(fooItem[1].city).assertEqual('magic castle');
            break;
          default:
            expect().assertFail();
            break;
        }
      }
    });
  });
}

function createToEncode(): GroupOwner<PersonWithDefaults, Person> {
  const owner = new PersonWithDefaults();
  owner.name = 'Team Leader';
  owner.age = 32;
  owner.money = 888_888_888n;
  owner.gender = true;
  const group = [
    new Person(true, 28, 'Member 1', 100_000n),
    new Person(false, 48, 'EliteMember 4', 1_000_000_000n),
  ];
  const bar = createToEncodeBar();
  const foo = createToEncodeFoo();
  return new GroupOwner(owner, group, group, bar, foo);
}

function createToEncodeBar(): Set<Person> {
  const bar = new Set<Person>();
  bar.add(new Person(true, 8, 'Friend 1', 5n));
  bar.add(new Person(true, 8, 'Friend 1', 5n));
  return bar;
}

function createToEncodeFoo(): Map<string, Place> {
  const foo = new Map<string, Place>();
  foo.set('chongqing', new Place('重庆'));

  const wuhan = new Place('武汉');
  wuhan.province = '湖北';
  foo.set('wuhan', wuhan);

  const nyc = new Place('New York City');
  nyc.country = 'USA';
  nyc.province = 'State of New York';

  foo.set('nyc', nyc);
  return foo;
}

function getToDecode(): string {
  return '{"owner":{"gender":true,"age":5,"name":"Boss","money":50},"group":[{"gender":true,"age":1,"name":"Minion 1","money":5}],"group2":[{"gender":false,"age":2,"name":"Stronger minion 2","money":10}],"bar":[{"gender":true,"age":45,"name":"Father","money":500000},{"gender":true,"age":45,"name":"Father","money":500000}],"foo":{"dungeon":{"city":"dungeon","country":""},"castle":{"city":"magic castle","province":"magic land","country":"magic world"}}}';
}