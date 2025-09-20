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
import { describe, expect, it } from '@ohos/hypium';
import { Trophy } from 'sampleentry/ets/model/Trophy';
import { UndefinedKindModel } from 'sampleentry/ets/model/primitivekind/UndefinedKindModel';
import { NullKindModel } from 'sampleentry/ets/model/primitivekind/NullKindModel';
import { BooleanKindModel } from 'sampleentry/ets/model/primitivekind/BooleanKindModel';
import { NumberKindModel } from 'sampleentry/ets/model/primitivekind/NumberKindModel';
import { StringKindModel } from 'sampleentry/ets/model/primitivekind/StringKindModel';
import { BigintKindModel } from 'sampleentry/ets/model/primitivekind/BigintKindModel';

export default function BuiltInSerializer() {
  describe('BuiltInSerializer', () => {
    // -------------------------------- Map --------------------------------
    it('transMap_withUndefinedKey', 0, () => {
      const map = new Map<undefined, string>();
      map.set(undefined, 'value');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
      expect(encoded).assertEqual('{"undefined":"value"}');

      const decoded = HMJSON.decodeFromString<Map<undefined, string>>(
        encoded, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
      expect(decoded.get(undefined)).assertEqual('value');
    });
    it('decodeMap_withInvalidUndefinedKey', 0, () => {
      const encoded1 = '{undefined:"value"}';
      try {
        const decoded1 = HMJSON.decodeFromString<Map<undefined, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"null":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<undefined, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`undefined`');
        expect(e.message).assertContain('`null`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = HMJSON.decodeFromString<Map<undefined, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`undefined`');
        expect(e.message).assertContain('`abc`');
      }
    });
    it('transMap_withUndefinedKindKey', 0, () => {
      const map = new Map<UndefinedKindModel, string>();
      map.set(new UndefinedKindModel('k0'), 'v0');
      map.set(new UndefinedKindModel('k1'), 'v1');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: [UndefinedKindModel, 'string'] });
      expect(encoded).assertEqual('{"undefined":"v1"}');

      const decoded = HMJSON.decodeFromString<Map<UndefinedKindModel, string>>(
        encoded, { classKey: 'Map', genericTypes: [UndefinedKindModel, 'string'] });
      expect(decoded.size).assertEqual(1);
      const entry: [UndefinedKindModel, string] = decoded.entries().next().value;
      expect(entry[0].p0).assertEqual('I like undefined');
      expect(entry[1]).assertEqual('v1');
    });
    it('transMap_withNullKey', 0, () => {
      const map = new Map<null, string>();
      map.set(null, 'value');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['null', 'string'] });
      expect(encoded).assertEqual('{"null":"value"}');

      const decoded = HMJSON.decodeFromString<Map<null, string>>(
        encoded, { classKey: 'Map', genericTypes: ['null', 'string'] });
      expect(decoded.get(null)).assertEqual('value');
    });
    it('decodeMap_withInvalidNullKey', 0, () => {
      const encoded1 = '{null:"value"}';
      try {
        const decoded1 = HMJSON.decodeFromString<Map<null, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"undefined":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<null, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`null`');
        expect(e.message).assertContain('`undefined`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = HMJSON.decodeFromString<Map<null, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`null`');
        expect(e.message).assertContain('`abc`');
      }
    });
    it('transMap_withNullKindKey', 0, () => {
      const map = new Map<NullKindModel, string>();
      map.set(new NullKindModel('k0'), 'v0');
      map.set(new NullKindModel('k1'), 'v1');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: [NullKindModel, 'string'] });
      expect(encoded).assertEqual('{"null":"v1"}');

      const decoded = HMJSON.decodeFromString<Map<NullKindModel, string>>(
        encoded, { classKey: 'Map', genericTypes: [NullKindModel, 'string'] });
      expect(decoded.size).assertEqual(1);
      const entry1: [NullKindModel, string] = decoded.entries().next().value;
      expect(entry1[0].p0).assertEqual('I like null');
      expect(entry1[1]).assertEqual('v1');
    });
    it('transMap_withBooleanKey', 0, () => {
      const map = new Map<boolean, string>();
      map.set(true, 'true_value');
      map.set(false, 'false_value');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
      expect(encoded).assertEqual('{"true":"true_value","false":"false_value"}');

      const decoded = HMJSON.decodeFromString<Map<boolean, string>>(
        encoded, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
      expect(decoded.get(true)).assertEqual('true_value');
      expect(decoded.get(false)).assertEqual('false_value');
    });
    it('decodeMap_withInvalidBooleanKey', 0, () => {
      const encoded1 = '{true:"value"}';
      try {
        const decoded1 = HMJSON.decodeFromString<Map<boolean, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"TRUE":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<boolean, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`boolean`');
        expect(e.message).assertContain('`TRUE`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = HMJSON.decodeFromString<Map<boolean, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`boolean`');
        expect(e.message).assertContain('`abc`');
      }
    });
    it('transMap_withBooleanKindKey', 0, () => {
      const map = new Map<BooleanKindModel, string>();
      map.set(new BooleanKindModel(true), 'v0');
      map.set(new BooleanKindModel(false), 'v1');
      map.set(new BooleanKindModel(true), 'v2');
      map.set(new BooleanKindModel(false), 'v3');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: [BooleanKindModel, 'string'] });
      expect(encoded).not().assertContain('"true":"v0"');
      expect(encoded).not().assertContain('"true":"v1"');
      expect(encoded).assertContain('"true":"v2"');
      expect(encoded).assertContain('"false":"v3"');

      const decoded = HMJSON.decodeFromString<Map<BooleanKindModel, string>>(
        encoded, { classKey: 'Map', genericTypes: [BooleanKindModel, 'string'] });
      expect(decoded.size).assertEqual(2);
      decoded.forEach((value, key) => {
        if (key.value === true) {
          expect(value === 'v2');
        } else {
          expect(value === 'v3');
        }
      });
    });
    it('transMap_withNumberKey', 0, () => {
      const map = new Map<number, string>();
      map.set(-1, '-1_value');
      map.set(-1.0, '-1.0_value');
      map.set(-0, '-0_value');
      map.set(0, '0_value');
      map.set(1, '1_value');
      map.set(1.0, '1.0_value');
      map.set(2, '2_value');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['number', 'string'] });
      expect(encoded).assertContain('"-1":"-1.0_value"');
      expect(encoded).not().assertContain('"-1.0"');
      expect(encoded).not().assertContain('"-0"');
      expect(encoded).assertContain('"0":"0_value"');
      expect(encoded).assertContain('"1":"1.0_value"');
      expect(encoded).not().assertContain('"1.0"');
      expect(encoded).assertContain('"2":"2_value"');

      const decoded = HMJSON.decodeFromString<Map<number, string>>(
        encoded, { classKey: 'Map', genericTypes: ['number', 'string'] });
      expect(decoded.get(-1)).assertEqual('-1.0_value');
      expect(decoded.get(-1.0)).assertEqual('-1.0_value');
      expect(decoded.get(-0)).assertEqual('0_value');
      expect(decoded.get(0)).assertEqual('0_value');
      expect(decoded.get(1)).assertEqual('1.0_value');
      expect(decoded.get(1.0)).assertEqual('1.0_value');
      expect(decoded.get(2)).assertEqual('2_value');
    });
    it('decodeMap_withInvalidNumberKey', 0, () => {
      const encoded1 = '{123.0:"value"}';
      try {
        const decoded1 = HMJSON.decodeFromString<Map<number, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"NaN":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<number, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`number`');
        expect(e.message).assertContain('`NaN`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = HMJSON.decodeFromString<Map<number, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`number`');
        expect(e.message).assertContain('`abc`');
      }
    });
    it('transMap_withNumberKindKey', 0, () => {
      const map = new Map<NumberKindModel, string>();
      map.set(new NumberKindModel(0), 'v0');
      map.set(new NumberKindModel(0.0), 'v0.0');
      map.set(new NumberKindModel(-0.0), '-v0.0');
      map.set(new NumberKindModel(1), 'v1');
      map.set(new NumberKindModel(1.0), 'v1.0');
      map.set(new NumberKindModel(2), 'v2');
      map.set(new NumberKindModel(2.0), 'v2.0');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: [NumberKindModel, 'string'] });
      expect(encoded).assertContain('"0":"-v0.0"');
      expect(encoded).not().assertContain('"0.0":');
      expect(encoded).not().assertContain('"-0.0":');
      expect(encoded).assertContain('"1":"v1.0"');
      expect(encoded).not().assertContain('"1.0":');
      expect(encoded).assertContain('"2":"v2.0"');
      expect(encoded).not().assertContain('"2.0":');

      const decoded = HMJSON.decodeFromString<Map<NumberKindModel, string>>(
        encoded, { classKey: 'Map', genericTypes: [NumberKindModel, 'string'] });
      expect(decoded.size).assertEqual(3);
      decoded.forEach((value, key) => {
        switch (key.value) {
          case 0:
            expect(value).assertEqual('-v0.0');
            break;
          case 1:
            expect(value).assertEqual('v1.0');
            break;
          case 2:
            expect(value).assertEqual('v2.0');
            break;
          default:
            expect().assertFail();
            break;
        }
      });
    });
    it('transMap_withStringKey', 0, () => {
      const map = new Map<string, string>();
      map.set('key1', 'value1');
      map.set('key2', 'value2');
      map.set('key3', 'value3');
      map.set('1', 'value1');
      map.set('2', 'value2');
      map.set('3', 'value3');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['string', 'string'] });
      expect(encoded).assertContain('"key1":"value1"');
      expect(encoded).assertContain('"key2":"value2"');
      expect(encoded).assertContain('"key3":"value3"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded =
        HMJSON.decodeFromString<Map<string, string>>(encoded, { classKey: 'Map', genericTypes: ['string', 'string'] });
      expect(decoded.get('key1')).assertEqual('value1');
      expect(decoded.get('key2')).assertEqual('value2');
      expect(decoded.get('key3')).assertEqual('value3');
      expect(decoded.get('1')).assertEqual('value1');
      expect(decoded.get('2')).assertEqual('value2');
      expect(decoded.get('3')).assertEqual('value3');
    });
    it('decodeMap_withInvalidStringKey', 0, () => {
      const encoded1 = '{abc:"value"}';
      try {
        const decoded1 = HMJSON.decodeFromString<Map<string, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['string', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }
    });
    it('transMap_withStringKindKey', 0, () => {
      const map = new Map<StringKindModel, string>();
      map.set(new StringKindModel('good'), 'v_good');
      map.set(new StringKindModel('bad'), 'v_bad');
      map.set(new StringKindModel('god'), 'v_god');
      map.set(new StringKindModel('good'), 'v_good_2');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: [StringKindModel, 'string'] });
      expect(encoded).assertContain('"good":"v_good_2"');
      expect(encoded).assertContain('"bad":"v_bad"');
      expect(encoded).assertContain('"god":"v_god"');

      const decoded = HMJSON.decodeFromString<Map<StringKindModel, string>>(
        encoded, { classKey: 'Map', genericTypes: [StringKindModel, 'string'] });
      expect(decoded.size).assertEqual(3);
      decoded.forEach((value, key) => {
        switch (key.content) {
          case 'good':
            expect(value).assertEqual('v_good_2');
            break;
          case 'bad':
            expect(value).assertEqual('v_bad');
            break;
          case 'god':
            expect(value).assertEqual('v_god');
            break;
          default:
            expect().assertFail();
            break;
        }
      });
    });
    it('transMap_withBigintKey', 0, () => {
      const map = new Map<bigint, string>();
      map.set(-1n, '-1n_value');
      map.set(-0n, '-0n_value');
      map.set(0n, '0n_value');
      map.set(1n, '1n_value');
      map.set(2n, '2n_value');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
      expect(encoded).assertContain('"-1":"-1n_value"');
      expect(encoded).not().assertContain('"-0"');
      expect(encoded).assertContain('"0":"0n_value"');
      expect(encoded).assertContain('"1":"1n_value"');
      expect(encoded).assertContain('"2":"2n_value"');

      const decoded = HMJSON.decodeFromString<Map<bigint, string>>(
        encoded, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
      expect(decoded.get(-1n)).assertEqual('-1n_value');
      expect(decoded.get(-0n)).assertEqual('0n_value');
      expect(decoded.get(0n)).assertEqual('0n_value');
      expect(decoded.get(1n)).assertEqual('1n_value');
      expect(decoded.get(2n)).assertEqual('2n_value');
    });
    it('decodeMap_withInvalidBigintKey', 0, () => {
      const encoded1 = '{123:"value"}';
      try {
        const decoded1 = HMJSON.decodeFromString<Map<bigint, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"123n":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<bigint, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`bigint`');
        expect(e.message).assertContain('`123n`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = HMJSON.decodeFromString<Map<bigint, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`bigint`');
        expect(e.message).assertContain('`abc`');
      }
    });
    it('transMap_withBigintKindKey', 0, () => {
      const map = new Map<BigintKindModel, string>();
      map.set(new BigintKindModel(1n), 'v1');
      map.set(new BigintKindModel(12n), 'v12');
      map.set(new BigintKindModel(123n), 'v123');
      map.set(new BigintKindModel(1n), 'v1_2');
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: [BigintKindModel, 'string'] });
      expect(encoded).assertContain('"1":"v1_2"');
      expect(encoded).assertContain('"12":"v12"');
      expect(encoded).assertContain('"123":"v123"');

      const decoded = HMJSON.decodeFromString<Map<BigintKindModel, string>>(
        encoded, { classKey: 'Map', genericTypes: [BigintKindModel, 'string'] });
      expect(decoded.size).assertEqual(3);
      decoded.forEach((value, key) => {
        switch (key.value) {
          case 1n:
            expect(value).assertEqual('v1_2');
            break;
          case 12n:
            expect(value).assertEqual('v12');
            break;
          case 123n:
            expect(value).assertEqual('v123');
            break;
          default:
            expect().assertFail();
            break;
        }
      });
    });
    it('transMap_withSerializableValue', 0, () => {
      const map = new Map<string, Trophy>();
      map.set('0', new Trophy('Trophy0'));
      map.set('1', new Trophy('Trophy1'));
      map.set('2', new Trophy('Trophy2'));
      map.set('3', new Trophy('Trophy3'));
      const encoded = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['string', Trophy] });
      expect(encoded).assertContain('"0":{"name":"Trophy0"}');
      expect(encoded).assertContain('"1":{"name":"Trophy1"}');
      expect(encoded).assertContain('"2":{"name":"Trophy2"}');
      expect(encoded).assertContain('"3":{"name":"Trophy3"}');

      const decoded = HMJSON.decodeFromString<Map<string, Trophy>>(
        encoded, { classKey: 'Map', genericTypes: ['string', Trophy] });
      expect(decoded.get('0')?.name).assertEqual('Trophy0');
      expect(decoded.get('1')?.name).assertEqual('Trophy1');
      expect(decoded.get('2')?.name).assertEqual('Trophy2');
      expect(decoded.get('3')?.name).assertEqual('Trophy3');
    });

    // -------------------------------- Record --------------------------------

    it('transRecord_withNumberKey', 0, () => {
      const r: Record<number, string> = {
        0: 'value0',
        1: 'value1',
        2: 'value2',
        3: 'value3'
      };
      const encoded = HMJSON.encodeToString(r, { classKey: 'Record', genericTypes: ['number', 'string'] });
      expect(encoded).assertContain('"0":"value0"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded = HMJSON.decodeFromString<Record<number, string>>(
        encoded, { classKey: 'Record', genericTypes: ['number', 'string'] });
      expect(decoded[0]).assertEqual('value0');
      expect(decoded[1]).assertEqual('value1');
      expect(decoded[2]).assertEqual('value2');
      expect(decoded[3]).assertEqual('value3');
    });
    it('transRecord_withStringKey', 0, () => {
      const r: Record<string, string> = {
        '0': 'value0',
        '1': 'value1',
        '2': 'value2',
        '3': 'value3'
      };
      const encoded = HMJSON.encodeToString(r, { classKey: 'Record', genericTypes: ['string', 'string'] });
      expect(encoded).assertContain('"0":"value0"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded = HMJSON.decodeFromString<Record<string, string>>(
        encoded, { classKey: 'Record', genericTypes: ['string', 'string'] });
      expect(decoded[0]).assertEqual('value0');
      expect(decoded[1]).assertEqual('value1');
      expect(decoded[2]).assertEqual('value2');
      expect(decoded[3]).assertEqual('value3');
    });
    it('transRecord_withNumberOrStringKey', 0, () => {
      const r: Record<number | string, string> = {
        0: 'value0',
        // '0': 'value0', // Duplicate key is not allowed.
        '1': 'value1',
        2: 'value2',
        '3': 'value3'
      };
      const encoded = HMJSON.encodeToString(r, {
        classKey: 'Record',
        genericTypes: [['number', 'string'], 'string']
      });
      expect(encoded).assertContain('"0":"value0"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded = HMJSON.decodeFromString<Record<number | string, string>>(encoded, {
        classKey: 'Record',
        genericTypes: [['number', 'string'], 'string']
      });
      expect(decoded[0]).assertEqual('value0');
      expect(decoded['0']).assertEqual('value0');
      expect(decoded[1]).assertEqual('value1');
      expect(decoded['1']).assertEqual('value1');
      expect(decoded[2]).assertEqual('value2');
      expect(decoded['2']).assertEqual('value2');
      expect(decoded[3]).assertEqual('value3');
      expect(decoded['3']).assertEqual('value3');
    });
    it('decodeRecord_withInvalidNumberOrStringKey', 0, () => {
      const encoded1 = '{0:"value1","0":"value2"}';
      try {
        const decoded1 = HMJSON.decodeFromString<Record<number | string, string>>(encoded1, {
          classKey: 'Record',
          genericTypes: [['number', 'string'], 'string']
        });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"0":"value1","0":"value2"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Record<number | string, string>>(encoded2, {
          classKey: 'Record',
          genericTypes: [['number', 'string'], 'string']
        });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('duplicate');
      }
    });
    it('transRecord_withSerializableValue', 0, () => {
      const r: Record<string, Trophy> = {
        '0': new Trophy('Trophy0'),
        '1': new Trophy('Trophy1'),
        '2': new Trophy('Trophy2'),
        '3': new Trophy('Trophy3')
      };
      const encoded = HMJSON.encodeToString(r, { classKey: 'Record', genericTypes: ['string', Trophy] });
      expect(encoded).assertContain('"0":{"name":"Trophy0"}');
      expect(encoded).assertContain('"1":{"name":"Trophy1"}');
      expect(encoded).assertContain('"2":{"name":"Trophy2"}');
      expect(encoded).assertContain('"3":{"name":"Trophy3"}');

      const decoded = HMJSON.decodeFromString<Record<string, Trophy>>(
        encoded, { classKey: 'Record', genericTypes: ['string', Trophy] });
      expect(decoded[0].name).assertEqual('Trophy0');
      expect(decoded[1].name).assertEqual('Trophy1');
      expect(decoded[2].name).assertEqual('Trophy2');
      expect(decoded[3].name).assertEqual('Trophy3');
    });
  });
}