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
import { Trophy } from '../../../main/ets/model/Trophy';

export default function BuiltInSerializer() {
  describe('BuiltInSerializer', () => {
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"null":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<undefined, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`undefined`');
        expect(e.message).assertContain('`abc`');
      }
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"undefined":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<null, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['null', 'string'] });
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`null`');
        expect(e.message).assertContain('`abc`');
      }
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"TRUE":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<boolean, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`boolean`');
        expect(e.message).assertContain('`abc`');
      }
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"NaN":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<number, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['number', 'string'] });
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`number`');
        expect(e.message).assertContain('`abc`');
      }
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"123n":"value"}';
      try {
        const decoded2 = HMJSON.decodeFromString<Map<bigint, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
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
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`bigint`');
        expect(e.message).assertContain('`abc`');
      }
    });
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