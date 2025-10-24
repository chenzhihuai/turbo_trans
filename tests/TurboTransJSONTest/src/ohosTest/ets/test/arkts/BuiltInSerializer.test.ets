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
import { describe, expect, it } from '@ohos/hypium';
import { BigintKindModel } from 'turbotransjsontest/ets/model/primitivekind/BigintKindModel';
import { BooleanKindModel } from 'turbotransjsontest/ets/model/primitivekind/BooleanKindModel';
import { NullKindModel } from 'turbotransjsontest/ets/model/primitivekind/NullKindModel';
import { NumberKindModel } from 'turbotransjsontest/ets/model/primitivekind/NumberKindModel';
import { StringKindModel } from 'turbotransjsontest/ets/model/primitivekind/StringKindModel';
import { UndefinedKindModel } from 'turbotransjsontest/ets/model/primitivekind/UndefinedKindModel';
import { Trophy } from 'turbotransjsontest/ets/model/Trophy';
import Decimal from '@arkts.math.Decimal';
import { json, TJSON } from '@hadss/turbo-trans-json';
import { SerializationError, SerializationErrorCodes, TypeKey } from '@hadss/turbo-trans-core';
import { ArrayList, collections, HashMap, HashSet, lang, List } from '@kit.ArkTS';
import { HasCollectionsMapPropertyModel } from 'turbotransjsontest/ets/model/HasCollectionsMapPropertyModel';
import { SendableModel } from '../../../../main/ets/model/sendable/SendableModel';

export default function BuiltInSerializerTest() {
  describe('BuiltInSerializerTest', () => {

    // -------------------------------- Array --------------------------------

    const arrayLikeTestCases: readonly ArrayLikeTestCase<ESObject>[] = createArrayLikeTestCases();

    arrayLikeTestCases.forEach((testCase: ArrayLikeTestCase<ESObject>) => {
      it(`codecArray<${testCase.elementTypeName}>_checkDeepEquals`, 0, () => {
        const toEncodeArray: Array<ESObject> = testCase.toEncode;
        const arrayTypeKey: TypeKey<Array<ESObject>> = { classKey: 'Array', genericTypes: [testCase.elementTypeKey] };
        const expectedDecoded: Array<ESObject> = testCase.decoded;

        const encoded = TJSON.encodeToString<Array<ESObject>>(toEncodeArray, arrayTypeKey);
        expect(encoded).assertEqual(testCase.encoded);

        const decoded: Array<ESObject> = TJSON.decodeFromString<Array<ESObject>>(encoded, arrayTypeKey);
        expect(decoded).assertDeepEquals(expectedDecoded);
      });
    });

    // -------------------------------- Tuple --------------------------------
    it('codecTuple_whenElementSerializerCountMatchesElementCount_expectSuccess', 0, () => {
      type MyTupleType = [string, number, boolean];
      const tuple: MyTupleType = ['Ye Ning', 40, true]; // 3 elements.
      const typeKey: TypeKey<MyTupleType> =
        { classKey: 'Tuple', genericTypes: ['string', 'number', 'boolean'] }; // 3 element serializers.

      const encoded = TJSON.encodeToString<MyTupleType>(tuple, typeKey);
      expect(encoded).assertEqual('["Ye Ning",40,true]');

      const decoded = TJSON.decodeFromString<MyTupleType>(encoded, typeKey);
      expect(decoded.length).assertEqual(3);
      expect(decoded[0]).assertEqual('Ye Ning');
      expect(decoded[1]).assertEqual(40);
      expect(decoded[2]).assertEqual(true);
    });

    it('codecTuple_whenElementSerializerCountExceedElementCount_expectSuccess', 0, () => {
      type MyTupleType = [string, number, boolean];
      const tuple: MyTupleType = ['Ye Ning', 40, true]; // 3 elements.
      const typeKey: TypeKey<MyTupleType> =
        { classKey: 'Tuple', genericTypes: ['string', 'number', 'boolean', 'bigint'] }; // 4 element serializers.

      const encoded = TJSON.encodeToString<MyTupleType>(tuple, typeKey);
      expect(encoded).assertEqual('["Ye Ning",40,true]');

      const decoded = TJSON.decodeFromString<MyTupleType>(encoded, typeKey);
      expect(decoded.length).assertEqual(3);
      expect(decoded[0]).assertEqual('Ye Ning');
      expect(decoded[1]).assertEqual(40);
      expect(decoded[2]).assertEqual(true);
    });

    it('codecTuple_whenElementSerializerCountLessThanElementCount_throwsCountMismatchError', 0, () => {
      type MyTupleType = [string, number, boolean];
      const tuple: MyTupleType = ['Ye Ning', 40, true]; // 3 elements.
      const typeKey: TypeKey<MyTupleType> =
        { classKey: 'Tuple', genericTypes: ['string', 'number'] }; // 2 element serializers.

      try {
        const encoded = TJSON.encodeToString<MyTupleType>(tuple, typeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH);
        expect(e.message).assertContain('type `[`string`, `number`]`');
        expect(e.message).assertContain('contains 3 elements');
        expect(e.message).assertContain('only has 2 element serializers');
      }

      try {
        const decoded = TJSON.decodeFromString<MyTupleType>('["Ye Ning",40,true]', typeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH);
        expect(e.message).assertContain('type `[`string`, `number`]`');
        expect(e.message).assertContain('contains 3 elements');
        expect(e.message).assertContain('only has 2 element serializers');
      }
    });

    it('encodeTuple_withIncorrectElementsInfo_expectSuccess', 0, () => {
      type MyTupleType = [string, number, boolean];
      const tuple: MyTupleType = ['Ye Ning', 40, true]; // 3 elements.
      // 4 element serializers, but only the first 3 element serializers are used,
      // and the [1] element serializer is not correct.
      const typeKey: TypeKey<MyTupleType> =
        { classKey: 'Tuple', genericTypes: ['string', 'string', 'boolean', 'bigint'] };

      const encoded = TJSON.encodeToString<MyTupleType>(tuple, typeKey);
      // This might be tricky, although the [1] element serializer is not correct,
      // but there is NO type verify during serialization, so it finally serializes the [1] element successfully.
      expect(encoded).assertEqual('["Ye Ning",40,true]');
    });

    it('decodeTuple_withIncorrectElementsInfoAndVerifyDecodingTypeIsOn_expectThrowTypeMismatchError', 0, () => {
      const hmjson = json({ verifyDecodingType: true });

      type MyTupleType = [string, number, boolean];
      // 4 element serializers, but only the first 3 element serializers are used,
      // and the [1] element serializer is not correct.
      const typeKey: TypeKey<MyTupleType> =
        { classKey: 'Tuple', genericTypes: ['string', 'string', 'boolean', 'bigint'] };

      try {
        const decoded = hmjson.decodeFromString<MyTupleType>('["Ye Ning",40,true]', typeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.DECODE_TYPE_MISMATCH);
        expect(e.message).assertContain('Expect `string`');
        expect(e.message).assertContain('but got `number` instead');
      }
    });

    it('codecZeroLengthTuple_expectSuccess', 0, () => {
      type MyTupleType = [];
      const tuple: MyTupleType = []; // 0 elements.
      const typeKey: TypeKey<MyTupleType> = 'Tuple';

      const encoded = TJSON.encodeToString<MyTupleType>(tuple, typeKey);
      expect(encoded).assertEqual('[]');

      const decoded = TJSON.decodeFromString<MyTupleType>(encoded, typeKey);
      expect(decoded.length).assertEqual(0);
    });

    // -------------------------------- Set --------------------------------

    const setLikeTestCases: SetLikeTestCase<ESObject>[] = createSetLikeTestCases();
    setLikeTestCases.forEach((testCase: SetLikeTestCase<ESObject>) => {
      it(`transSet<${testCase.elementTypeName}>_checkEncodedOccurrnecesAndDecodedElementCount`, 0, () => {
        const toEncodeSet: Set<ESObject> = new Set();
        testCase.toEncodeElements.forEach((element: ESObject) => {
          toEncodeSet.add(element);
        });
        const setTypeKey: TypeKey<Set<ESObject>> = { classKey: 'Set', genericTypes: [testCase.elementTypeKey] };

        const encoded = TJSON.encodeToString<Set<ESObject>>(toEncodeSet, setTypeKey);
        testCase.encodedOccurrences.forEach(occurrence => {
          expect((encoded.match(occurrence.keyword) || []).length).assertEqual(occurrence.times);
        });

        const decoded: Set<ESObject> = TJSON.decodeFromString<Set<ESObject>>(encoded, setTypeKey);
        expect(decoded.size).assertDeepEquals(testCase.decodedElementsCount);
      });
    });

    // -------------------------------- Map --------------------------------
    it('transMap_withUndefinedKey', 0, () => {
      const map = new Map<undefined, string>();
      map.set(undefined, 'value');
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
      expect(encoded).assertEqual('{"undefined":"value"}');

      const decoded = TJSON.decodeFromString<Map<undefined, string>>(
        encoded, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
      expect(decoded.get(undefined)).assertEqual('value');
    });

    it('decodeMap_withInvalidUndefinedKey', 0, () => {
      const encoded1 = '{undefined:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<Map<undefined, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"null":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<Map<undefined, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`undefined`');
        expect(e.message).assertContain('`null`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<Map<undefined, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`undefined`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transMap_withUndefinedKindKey', 0, () => {
      const map = new Map<UndefinedKindModel, string>();
      map.set(new UndefinedKindModel('k0'), 'v0');
      map.set(new UndefinedKindModel('k1'), 'v1');
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: [UndefinedKindModel, 'string'] });
      expect(encoded).assertEqual('{"undefined":"v1"}');

      const decoded = TJSON.decodeFromString<Map<UndefinedKindModel, string>>(
        encoded, { classKey: 'Map', genericTypes: [UndefinedKindModel, 'string'] });
      expect(decoded.size).assertEqual(1);
      const entry: [UndefinedKindModel, string] = decoded.entries().next().value;
      expect(entry[0].p0).assertEqual('I like undefined');
      expect(entry[1]).assertEqual('v1');
    });

    it('transMap_withNullKey', 0, () => {
      const map = new Map<null, string>();
      map.set(null, 'value');
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['null', 'string'] });
      expect(encoded).assertEqual('{"null":"value"}');

      const decoded = TJSON.decodeFromString<Map<null, string>>(
        encoded, { classKey: 'Map', genericTypes: ['null', 'string'] });
      expect(decoded.get(null)).assertEqual('value');
    });

    it('decodeMap_withInvalidNullKey', 0, () => {
      const encoded1 = '{null:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<Map<null, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"undefined":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<Map<null, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`null`');
        expect(e.message).assertContain('`undefined`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<Map<null, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`null`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transMap_withNullKindKey', 0, () => {
      const map = new Map<NullKindModel, string>();
      map.set(new NullKindModel('k0'), 'v0');
      map.set(new NullKindModel('k1'), 'v1');
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: [NullKindModel, 'string'] });
      expect(encoded).assertEqual('{"null":"v1"}');

      const decoded = TJSON.decodeFromString<Map<NullKindModel, string>>(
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
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
      expect(encoded).assertEqual('{"true":"true_value","false":"false_value"}');

      const decoded = TJSON.decodeFromString<Map<boolean, string>>(
        encoded, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
      expect(decoded.get(true)).assertEqual('true_value');
      expect(decoded.get(false)).assertEqual('false_value');
    });

    it('decodeMap_withInvalidBooleanKey', 0, () => {
      const encoded1 = '{true:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<Map<boolean, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"TRUE":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<Map<boolean, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`boolean`');
        expect(e.message).assertContain('`TRUE`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<Map<boolean, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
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
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: [BooleanKindModel, 'string'] });
      expect(encoded).not().assertContain('"true":"v0"');
      expect(encoded).not().assertContain('"true":"v1"');
      expect(encoded).assertContain('"true":"v2"');
      expect(encoded).assertContain('"false":"v3"');

      const decoded = TJSON.decodeFromString<Map<BooleanKindModel, string>>(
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
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['number', 'string'] });
      expect(encoded).assertContain('"-1":"-1.0_value"');
      expect(encoded).not().assertContain('"-1.0"');
      expect(encoded).not().assertContain('"-0"');
      expect(encoded).assertContain('"0":"0_value"');
      expect(encoded).assertContain('"1":"1.0_value"');
      expect(encoded).not().assertContain('"1.0"');
      expect(encoded).assertContain('"2":"2_value"');

      const decoded = TJSON.decodeFromString<Map<number, string>>(
        encoded, { classKey: 'Map', genericTypes: ['number', 'string'] });
      expect(decoded.get(-1)).assertEqual('-1.0_value');
      expect(decoded.get(-1.0)).assertEqual('-1.0_value');
      // Note: In `Map`, `-0` and `0` are treated as EQUAL keys.
      expect(decoded.get(-0)).assertEqual('0_value');
      expect(decoded.get(0)).assertEqual('0_value');
      expect(decoded.get(1)).assertEqual('1.0_value');
      expect(decoded.get(1.0)).assertEqual('1.0_value');
      expect(decoded.get(2)).assertEqual('2_value');
    });

    it('decodeMap_withInvalidNumberKey', 0, () => {
      const encoded1 = '{123.0:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<Map<number, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"NaN":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<Map<number, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`number`');
        expect(e.message).assertContain('`NaN`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<Map<number, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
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
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: [NumberKindModel, 'string'] });
      expect(encoded).assertContain('"0":"-v0.0"');
      expect(encoded).not().assertContain('"0.0":');
      expect(encoded).not().assertContain('"-0.0":');
      expect(encoded).assertContain('"1":"v1.0"');
      expect(encoded).not().assertContain('"1.0":');
      expect(encoded).assertContain('"2":"v2.0"');
      expect(encoded).not().assertContain('"2.0":');

      const decoded = TJSON.decodeFromString<Map<NumberKindModel, string>>(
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
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['string', 'string'] });
      expect(encoded).assertContain('"key1":"value1"');
      expect(encoded).assertContain('"key2":"value2"');
      expect(encoded).assertContain('"key3":"value3"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded =
        TJSON.decodeFromString<Map<string, string>>(encoded, { classKey: 'Map', genericTypes: ['string', 'string'] });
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
        const decoded1 = TJSON.decodeFromString<Map<string, string>>(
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
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: [StringKindModel, 'string'] });
      expect(encoded).assertContain('"good":"v_good_2"');
      expect(encoded).assertContain('"bad":"v_bad"');
      expect(encoded).assertContain('"god":"v_god"');

      const decoded = TJSON.decodeFromString<Map<StringKindModel, string>>(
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
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
      expect(encoded).assertContain('"-1":"-1n_value"');
      expect(encoded).not().assertContain('"-0"');
      expect(encoded).assertContain('"0":"0n_value"');
      expect(encoded).assertContain('"1":"1n_value"');
      expect(encoded).assertContain('"2":"2n_value"');

      const decoded = TJSON.decodeFromString<Map<bigint, string>>(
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
        const decoded1 = TJSON.decodeFromString<Map<bigint, string>>(
          encoded1, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"123n":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<Map<bigint, string>>(
          encoded2, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`bigint`');
        expect(e.message).assertContain('`123n`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<Map<bigint, string>>(
          encoded3, { classKey: 'Map', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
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
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: [BigintKindModel, 'string'] });
      expect(encoded).assertContain('"1":"v1_2"');
      expect(encoded).assertContain('"12":"v12"');
      expect(encoded).assertContain('"123":"v123"');

      const decoded = TJSON.decodeFromString<Map<BigintKindModel, string>>(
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
      const encoded = TJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['string', Trophy] });
      expect(encoded).assertContain('"0":{"name":"Trophy0"}');
      expect(encoded).assertContain('"1":{"name":"Trophy1"}');
      expect(encoded).assertContain('"2":{"name":"Trophy2"}');
      expect(encoded).assertContain('"3":{"name":"Trophy3"}');

      const decoded = TJSON.decodeFromString<Map<string, Trophy>>(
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
      const encoded = TJSON.encodeToString(r, { classKey: 'Record', genericTypes: ['number', 'string'] });
      expect(encoded).assertContain('"0":"value0"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded = TJSON.decodeFromString<Record<number, string>>(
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
      const encoded = TJSON.encodeToString(r, { classKey: 'Record', genericTypes: ['string', 'string'] });
      expect(encoded).assertContain('"0":"value0"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded = TJSON.decodeFromString<Record<string, string>>(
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
      const encoded = TJSON.encodeToString(r, {
        classKey: 'Record',
        genericTypes: [['number', 'string'], 'string']
      });
      expect(encoded).assertContain('"0":"value0"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded = TJSON.decodeFromString<Record<number | string, string>>(encoded, {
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
        const decoded1 = TJSON.decodeFromString<Record<number | string, string>>(encoded1, {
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
        const decoded2 = TJSON.decodeFromString<Record<number | string, string>>(encoded2, {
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
      const encoded = TJSON.encodeToString(r, { classKey: 'Record', genericTypes: ['string', Trophy] });
      expect(encoded).assertContain('"0":{"name":"Trophy0"}');
      expect(encoded).assertContain('"1":{"name":"Trophy1"}');
      expect(encoded).assertContain('"2":{"name":"Trophy2"}');
      expect(encoded).assertContain('"3":{"name":"Trophy3"}');

      const decoded = TJSON.decodeFromString<Record<string, Trophy>>(
        encoded, { classKey: 'Record', genericTypes: ['string', Trophy] });
      expect(decoded[0].name).assertEqual('Trophy0');
      expect(decoded[1].name).assertEqual('Trophy1');
      expect(decoded[2].name).assertEqual('Trophy2');
      expect(decoded[3].name).assertEqual('Trophy3');
    });

    // -------------------------------- collections.Array --------------------------------

    arrayLikeTestCases.forEach((testCase: ArrayLikeTestCase<ESObject>) => {
      it(`codecCollectionsArray<${testCase.elementTypeName}>_checkDeepEquals`, 0, () => {
        try {
          const toEncodeCollectionsArray: collections.Array<lang.ISendable> = new collections.Array();
          testCase.toEncode.forEach((element: ESObject) => {
            toEncodeCollectionsArray.push(element);
          });
          const collectionsArrayTypeKey: TypeKey<collections.Array<lang.ISendable>> =
            { classKey: 'collections.Array', genericTypes: [testCase.elementTypeKey] };
          const expectedDecoded: collections.Array<lang.ISendable> = new collections.Array();
          testCase.decoded.forEach((element: ESObject) => {
            expectedDecoded.push(element);
          });

          const encoded =
            TJSON.encodeToString<collections.Array<lang.ISendable>>(toEncodeCollectionsArray, collectionsArrayTypeKey);
          expect(encoded).assertEqual(testCase.encoded);

          const decoded: collections.Array<lang.ISendable> =
            TJSON.decodeFromString<collections.Array<lang.ISendable>>(encoded, collectionsArrayTypeKey);
          expect(decoded).assertDeepEquals(expectedDecoded);
        } catch (e) {
          expect(e.message).assertEqual('Parameter error.Only accept sendable value.');
        }
      });
    });

    // -------------------------------- collections.Set --------------------------------

    setLikeTestCases.forEach((testCase: SetLikeTestCase<ESObject>) => {
      it(`codecCollectionsSet<${testCase.elementTypeName}>_checkEncodedOccurrnecesAndDecodedElementCount`, 0, () => {
        try {
          const toEncodeCollectionsSet: collections.Set<lang.ISendable> = new collections.Set();
          testCase.toEncodeElements.forEach((element: ESObject) => {
            toEncodeCollectionsSet.add(element);
          });
          const collectionsSetTypeKey: TypeKey<collections.Set<lang.ISendable>> =
            { classKey: 'collections.Set', genericTypes: [testCase.elementTypeKey] };

          const encoded =
            TJSON.encodeToString<collections.Set<lang.ISendable>>(toEncodeCollectionsSet, collectionsSetTypeKey);
          testCase.encodedOccurrences.forEach(occurrence => {
            expect((encoded.match(occurrence.keyword) || []).length).assertEqual(occurrence.times);
          });

          const decoded: collections.Set<lang.ISendable> =
            TJSON.decodeFromString<collections.Set<lang.ISendable>>(encoded, collectionsSetTypeKey);
          expect(decoded.size).assertDeepEquals(testCase.decodedElementsCount);
        } catch (e) {
          expect(e.message).assertEqual('Parameter error. Only accept sendable value.');
        }
      });
    });

    // -------------------------------- collections.Map --------------------------------
    it('transCollectionsMap_withUndefinedKey', 0, () => {
      const map = new collections.Map<undefined, string>();
      map.set(undefined, 'value');
      const encoded = TJSON.encodeToString<collections.Map<undefined, string>>(
        map, { classKey: 'collections.Map', genericTypes: ['undefined', 'string'] });
      expect(encoded).assertContain('"undefined":"value"');

      const decoded = TJSON.decodeFromString<collections.Map<undefined, string>>(
        '{"undefined":"value"}', { classKey: 'collections.Map', genericTypes: ['undefined', 'string'] });
      expect(decoded.get(undefined)).assertEqual('value');
    });

    it('decodeCollectionsMap_withInvalidUndefinedKey', 0, () => {
      const encoded1 = '{undefined:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<collections.Map<undefined, string>>(
          encoded1, { classKey: 'collections.Map', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"null":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<collections.Map<undefined, string>>(
          encoded2, { classKey: 'collections.Map', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`undefined`');
        expect(e.message).assertContain('`null`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<collections.Map<undefined, string>>(
          encoded3, { classKey: 'collections.Map', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`undefined`');
        expect(e.message).assertContain('`abc`');
      }
    });

    // Test cases for primitive kind model key and value are omitted.
    // Reason: Primitive kind models depend on custom serializer entry,
    // but sendable models are restricted from using any decorators other than @Sendable.
    // This conflict prevents proper implementation of the test cases.

    it('transCollectionsMap_withNullKey', 0, () => {
      const map = new collections.Map<null, string>();
      map.set(null, 'value');
      const encoded = TJSON.encodeToString(map, { classKey: 'collections.Map', genericTypes: ['null', 'string'] });
      expect(encoded).assertEqual('{"null":"value"}');

      const decoded = TJSON.decodeFromString<collections.Map<null, string>>(
        encoded, { classKey: 'collections.Map', genericTypes: ['null', 'string'] });
      expect(decoded.get(null)).assertEqual('value');
    });

    it('decodeCollectionsMap_withInvalidNullKey', 0, () => {
      const encoded1 = '{null:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<collections.Map<null, string>>(
          encoded1, { classKey: 'collections.Map', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"undefined":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<collections.Map<null, string>>(
          encoded2, { classKey: 'collections.Map', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`null`');
        expect(e.message).assertContain('`undefined`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<collections.Map<null, string>>(
          encoded3, { classKey: 'collections.Map', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`null`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transCollectionsMap_withBooleanKey', 0, () => {
      const map = new collections.Map<boolean, string>();
      map.set(true, 'true_value');
      map.set(false, 'false_value');
      const encoded = TJSON.encodeToString(map, { classKey: 'collections.Map', genericTypes: ['boolean', 'string'] });
      expect(encoded).assertContain('"true":"true_value"');
      expect(encoded).assertContain('"false":"false_value"');

      const decoded = TJSON.decodeFromString<collections.Map<boolean, string>>(
        encoded, { classKey: 'collections.Map', genericTypes: ['boolean', 'string'] });
      expect(decoded.get(true)).assertEqual('true_value');
      expect(decoded.get(false)).assertEqual('false_value');
    });

    it('decodeCollectionsMap_withInvalidBooleanKey', 0, () => {
      const encoded1 = '{true:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<collections.Map<boolean, string>>(
          encoded1, { classKey: 'collections.Map', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"TRUE":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<collections.Map<boolean, string>>(
          encoded2, { classKey: 'collections.Map', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`boolean`');
        expect(e.message).assertContain('`TRUE`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<collections.Map<boolean, string>>(
          encoded3, { classKey: 'collections.Map', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`boolean`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transCollectionsMap_withNumberKey', 0, () => {
      const map = new collections.Map<number, string>();
      map.set(-1, '-1_value');
      map.set(-1.0, '-1.0_value');
      map.set(-0, '-0_value');
      map.set(0, '0_value');
      map.set(1, '1_value');
      map.set(1.0, '1.0_value');
      map.set(2, '2_value');
      const encoded = TJSON.encodeToString(map, { classKey: 'collections.Map', genericTypes: ['number', 'string'] });
      expect(encoded).not().assertContain('"-1.0"');
      // 检查"-1"键只出现一次
      expect((encoded.match(/"-1":/g) || []).length).assertEqual(1);
      // 检查包含"-1":"-1_value"或者"-1":"-1.0_value"中的一个
      expect(encoded.includes('"-1":"-1_value"') || encoded.includes('"-1":"-1.0_value"')).assertEqual(true);
      expect(encoded).not().assertContain('"-0"');
      // 检查"0"键只出现一次
      expect((encoded.match(/"0":/g) || []).length).assertEqual(1);
      // 检查包含"0":"-0_value"或者"0":"0_value"中的一个
      expect(encoded.includes('"0":"-0_value"') || encoded.includes('"0":"0_value"')).assertEqual(true);
      expect(encoded).not().assertContain('"1.0"');
      // 检查"1"键只出现一次
      expect((encoded.match(/"1":/g) || []).length).assertEqual(1);
      // 检查包含"1":"1_value"或者"1":"1.0_value"中的一个
      expect(encoded.includes('"1":"1_value"') || encoded.includes('"1":"1.0_value"')).assertEqual(true);
      expect(encoded).assertContain('"2":"2_value"');

      const decoded = TJSON.decodeFromString<collections.Map<number, string>>(
        encoded, { classKey: 'collections.Map', genericTypes: ['number', 'string'] });
      expect(decoded.get(-1) === '-1_value' || decoded.get(-1) === '-1.0_value').assertEqual(true);
      expect(decoded.get(-1.0) === '-1_value' || decoded.get(-1.0) === '-1.0_value').assertEqual(true);
      // Note: In `collections.Map`, `-0` and `0` are treated as EQUAL keys.
      expect(decoded.get(-0) === '0_value' || decoded.get(-0) === '0.0_value').assertEqual(true);
      expect(decoded.get(0) === '0_value' || decoded.get(0) === '0.0_value').assertEqual(true);
      expect(decoded.get(1) === '1_value' || decoded.get(1) === '1.0_value').assertEqual(true);
      expect(decoded.get(1.0) === '1_value' || decoded.get(1.0) === '1.0_value').assertEqual(true);
      expect(decoded.get(2)).assertEqual('2_value');
    });

    it('decodeCollectionsMap_withInvalidNumberKey', 0, () => {
      const encoded1 = '{123.0:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<collections.Map<number, string>>(
          encoded1, { classKey: 'collections.Map', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"NaN":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<collections.Map<number, string>>(
          encoded2, { classKey: 'collections.Map', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`number`');
        expect(e.message).assertContain('`NaN`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<collections.Map<number, string>>(
          encoded3, { classKey: 'collections.Map', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`number`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transCollectionsMap_withStringKey', 0, () => {
      const map = new collections.Map<string, string>();
      map.set('key1', 'value1');
      map.set('key2', 'value2');
      map.set('key3', 'value3');
      map.set('1', 'value1');
      map.set('2', 'value2');
      map.set('3', 'value3');
      const encoded = TJSON.encodeToString(map, { classKey: 'collections.Map', genericTypes: ['string', 'string'] });
      expect(encoded).assertContain('"key1":"value1"');
      expect(encoded).assertContain('"key2":"value2"');
      expect(encoded).assertContain('"key3":"value3"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded = TJSON.decodeFromString<collections.Map<string, string>>(encoded,
        { classKey: 'collections.Map', genericTypes: ['string', 'string'] });
      expect(decoded.get('key1')).assertEqual('value1');
      expect(decoded.get('key2')).assertEqual('value2');
      expect(decoded.get('key3')).assertEqual('value3');
      expect(decoded.get('1')).assertEqual('value1');
      expect(decoded.get('2')).assertEqual('value2');
      expect(decoded.get('3')).assertEqual('value3');
    });

    it('decodeCollectionsMap_withInvalidStringKey', 0, () => {
      const encoded1 = '{abc:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<collections.Map<string, string>>(
          encoded1, { classKey: 'collections.Map', genericTypes: ['string', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }
    });

    it('transCollectionsMap_withBigintKey', 0, () => {
      const map = new collections.Map<bigint, string>();
      map.set(-1n, '-1n_value');
      map.set(-0n, '-0n_value');
      map.set(0n, '0n_value');
      map.set(1n, '1n_value');
      map.set(2n, '2n_value');
      const encoded = TJSON.encodeToString(map, { classKey: 'collections.Map', genericTypes: ['bigint', 'string'] });
      expect(encoded).assertContain('"-1":"-1n_value"');
      expect(encoded).not().assertContain('"-0"');
      // 检查"0"键只出现一次
      expect((encoded.match(/"0":/g) || []).length).assertEqual(1);
      // 检查包含"0":"-0n_value"或者"0":"0n_value"中的一个
      expect(encoded.includes('"0":"-0n_value"') || encoded.includes('"0":"0n_value"')).assertEqual(true);
      expect(encoded).assertContain('"1":"1n_value"');
      expect(encoded).assertContain('"2":"2n_value"');

      const decoded = TJSON.decodeFromString<collections.Map<bigint, string>>(
        encoded, { classKey: 'collections.Map', genericTypes: ['bigint', 'string'] });
      expect(decoded.get(-1n)).assertEqual('-1n_value');
      expect(decoded.get(-0n) === '-0n_value' || decoded.get(-0n) === '0n_value').assertEqual(true);
      expect(decoded.get(0n) === '-0n_value' || decoded.get(0n) === '0n_value').assertEqual(true);
      expect(decoded.get(1n)).assertEqual('1n_value');
      expect(decoded.get(2n)).assertEqual('2n_value');
    });

    it('decodeCollectionsMap_withInvalidBigintKey', 0, () => {
      const encoded1 = '{123:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<collections.Map<bigint, string>>(
          encoded1, { classKey: 'collections.Map', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"123n":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<collections.Map<bigint, string>>(
          encoded2, { classKey: 'collections.Map', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`bigint`');
        expect(e.message).assertContain('`123n`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<collections.Map<bigint, string>>(
          encoded3, { classKey: 'collections.Map', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`bigint`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transCollectionsMap_withSerializableValue', 0, () => {
      const verifyDecodingTypeTJson = json({ verifyDecodingType: true });
      const model = new HasCollectionsMapPropertyModel(new collections.Map());
      model.prop.set('0', new SendableModel(undefined, null, true, 666, 'good0', 888n, new collections.Array()));
      model.prop.set('1', new SendableModel(undefined, null, true, 666, 'good1', 888n, new collections.Array()));
      model.prop.set('2', new SendableModel(undefined, null, true, 666, 'good2', 888n, new collections.Array()));
      model.prop.set('3', new SendableModel(undefined, null, true, 666, 'good3', 888n, new collections.Array()));
      const encoded = verifyDecodingTypeTJson.encodeToString(model, HasCollectionsMapPropertyModel);
      expect(encoded).assertContain('"0":{"p1":null,"p2":true,"p3":666,"p4":"good0","p5":888,"p6":[]}');
      expect(encoded).assertContain('"1":{"p1":null,"p2":true,"p3":666,"p4":"good1","p5":888,"p6":[]}');
      expect(encoded).assertContain('"2":{"p1":null,"p2":true,"p3":666,"p4":"good2","p5":888,"p6":[]}');
      expect(encoded).assertContain('"3":{"p1":null,"p2":true,"p3":666,"p4":"good3","p5":888,"p6":[]}');

      const decoded = verifyDecodingTypeTJson.decodeFromString<HasCollectionsMapPropertyModel>(
        encoded, HasCollectionsMapPropertyModel);
      expect(decoded.prop.get('0')?.p4).assertEqual('good0');
      expect(decoded.prop.get('1')?.p4).assertEqual('good1');
      expect(decoded.prop.get('2')?.p4).assertEqual('good2');
      expect(decoded.prop.get('3')?.p4).assertEqual('good3');
    });

    // -------------------------------- Decimal --------------------------------
    it('encodeFiniteNumberDecimal_viaDecimal_returnFiniteNumberString', 0, () => {
      const encoded1 = TJSON.encodeToString<Decimal>(new Decimal(-666), 'Decimal');
      expect(encoded1).assertEqual('-666');

      const encoded2 = TJSON.encodeToString<Decimal>(new Decimal(-666.0), 'Decimal');
      expect(encoded2).assertEqual('-666');

      const encoded3 = TJSON.encodeToString<Decimal>(new Decimal(-666.6), 'Decimal');
      expect(encoded3).assertEqual('-666.6');

      // Note that -0666.6 is not a legal number.

      const encoded100 = TJSON.encodeToString<Decimal>(new Decimal(-0), 'Decimal');
      expect(encoded100).assertEqual('0');

      const encoded101 = TJSON.encodeToString<Decimal>(new Decimal(-0.0), 'Decimal');
      expect(encoded101).assertEqual('0');

      const encoded102 = TJSON.encodeToString<Decimal>(new Decimal(0), 'Decimal');
      expect(encoded102).assertEqual('0');

      const encoded103 = TJSON.encodeToString<Decimal>(new Decimal(0.0), 'Decimal');
      expect(encoded103).assertEqual('0');

      const encoded104 = TJSON.encodeToString<Decimal>(new Decimal(+0), 'Decimal');
      expect(encoded104).assertEqual('0');

      const encoded105 = TJSON.encodeToString<Decimal>(new Decimal(+0.0), 'Decimal');
      expect(encoded105).assertEqual('0');

      const encoded200 = TJSON.encodeToString<Decimal>(new Decimal(666), 'Decimal');
      expect(encoded200).assertEqual('666');

      const encoded201 = TJSON.encodeToString<Decimal>(new Decimal(666.0), 'Decimal');
      expect(encoded201).assertEqual('666');

      const encoded202 = TJSON.encodeToString<Decimal>(new Decimal(666.6), 'Decimal');
      expect(encoded202).assertEqual('666.6');

      const encoded203 = TJSON.encodeToString<Decimal>(new Decimal(+666), 'Decimal');
      expect(encoded203).assertEqual('666');

      const encoded204 = TJSON.encodeToString<Decimal>(new Decimal(+666.0), 'Decimal');
      expect(encoded204).assertEqual('666');

      const encoded205 = TJSON.encodeToString<Decimal>(new Decimal(+666.6), 'Decimal');
      expect(encoded205).assertEqual('666.6');

      // Note that +0666.6 is not a legal number.
    });

    it('decodeFiniteNumberString_viaDecimal_returnFiniteNumberDecimalOrThrowError', 0, () => {
      const decoded1 = TJSON.decodeFromString<Decimal>('-666', 'Decimal');
      expect(decoded1.toNumber()).assertEqual(-666);

      const decoded2 = TJSON.decodeFromString<Decimal>('-666.0', 'Decimal');
      expect(decoded2.toNumber()).assertEqual(-666);

      const decoded3 = TJSON.decodeFromString<Decimal>('-666.6', 'Decimal');
      expect(decoded3.toNumber()).assertEqual(-666.6);

      try {
        const decoded4 = TJSON.decodeFromString<Decimal>('-0666.6', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const decoded100 = TJSON.decodeFromString<Decimal>('-0', 'Decimal');
      expect(decoded100.toNumber()).assertEqual(0);

      const decoded101 = TJSON.decodeFromString<Decimal>('-0.0', 'Decimal');
      expect(decoded101.toNumber()).assertEqual(0);

      const decoded102 = TJSON.decodeFromString<Decimal>('0', 'Decimal');
      expect(decoded102.toNumber()).assertEqual(0);

      const decoded103 = TJSON.decodeFromString<Decimal>('0.0', 'Decimal');
      expect(decoded103.toNumber()).assertEqual(0);

      try {
        const decoded104 = TJSON.decodeFromString<Decimal>('+0', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded105 = TJSON.decodeFromString<Decimal>('+0.0', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const decoded200 = TJSON.decodeFromString<Decimal>('666', 'Decimal');
      expect(decoded200.toNumber()).assertEqual(666);

      const decoded201 = TJSON.decodeFromString<Decimal>('666.0', 'Decimal');
      expect(decoded201.toNumber()).assertEqual(666);

      const decoded202 = TJSON.decodeFromString<Decimal>('666.6', 'Decimal');
      expect(decoded202.toNumber()).assertEqual(666.6);

      try {
        const decoded203 = TJSON.decodeFromString<Decimal>('+666', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded204 = TJSON.decodeFromString<Decimal>('+666.0', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded205 = TJSON.decodeFromString<Decimal>('+666.6', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded206 = TJSON.decodeFromString<Decimal>('0666.6', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const decoded207 = TJSON.decodeFromString<Decimal>('+0666.6', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const decoded300 = TJSON.decodeFromString<Decimal>('-1e6', 'Decimal');
      expect(decoded300.toNumber()).assertEqual(-1_000_000);

      const decoded301 = TJSON.decodeFromString<Decimal>('-1.101e6', 'Decimal');
      expect(decoded301.toNumber()).assertEqual(-1_101_000);

      const decoded302 = TJSON.decodeFromString<Decimal>('-1.101e-2', 'Decimal');
      expect(decoded302.toNumber()).assertClose(-0.0101, 0.1);

      try {
        const decoded303 = TJSON.decodeFromString<Decimal>('-01.101e-2', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const decoded304 = TJSON.decodeFromString<Decimal>('1e6', 'Decimal');
      expect(decoded304.toNumber()).assertEqual(1_000_000);

      const decoded305 = TJSON.decodeFromString<Decimal>('1.101e6', 'Decimal');
      expect(decoded305.toNumber()).assertEqual(1_101_000);

      const decoded306 = TJSON.decodeFromString<Decimal>('1.101e-2', 'Decimal');
      expect(decoded306.toNumber()).assertClose(0.0101, 0.1);

      try {
        const decoded307 = TJSON.decodeFromString<Decimal>('01.101e-2', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const decoded308 = TJSON.decodeFromString<Decimal>('+1e6', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded309 = TJSON.decodeFromString<Decimal>('+1.101e6', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded310 = TJSON.decodeFromString<Decimal>('+1.101e-2', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded311 = TJSON.decodeFromString<Decimal>('+01.101e-2', 'Decimal');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }
    });

    it('encodeNonFiniteNumberDecimal_viaDecimal_returnNonFiniteNumberString', 0, () => {
      const encoded1 = TJSON.encodeToString<Decimal>(new Decimal(Number.NEGATIVE_INFINITY), 'Decimal');
      expect(encoded1).assertEqual('-Infinity');

      const encoded2 = TJSON.encodeToString<Decimal>(new Decimal(Number.POSITIVE_INFINITY), 'Decimal');
      expect(encoded2).assertEqual('Infinity');

      const encoded3 = TJSON.encodeToString<Decimal>(new Decimal(Number.NaN), 'Decimal');
      expect(encoded3).assertEqual('NaN');
    });

    it('decodeNonFiniteNumberString_viaDecimal_returnNonFiniteNumberDecimal', 0, () => {
      const decoded1 = TJSON.decodeFromString<Decimal>('-Infinity', 'Decimal');
      expect(decoded1.toNumber()).assertEqual(Number.NEGATIVE_INFINITY);

      const decoded2 = TJSON.decodeFromString<Decimal>('Infinity', 'Decimal');
      expect(decoded2.toNumber()).assertEqual(Number.POSITIVE_INFINITY);

      const decoded3 = TJSON.decodeFromString<Decimal>('NaN', 'Decimal');
      expect(decoded3.toNumber()).assertNaN();
    });

    // -------------------------------- Date --------------------------------
    it('encodeFiniteNumberDate_viaDate_returnFiniteIntegerString', 0, () => {
      const encoded1 = TJSON.encodeToString<Date>(new Date(-666), 'Date');
      expect(encoded1).assertEqual('-666');

      const encoded2 = TJSON.encodeToString<Date>(new Date(-666.0), 'Date');
      expect(encoded2).assertEqual('-666');

      const encoded3 = TJSON.encodeToString<Date>(new Date(-666.6), 'Date');
      expect(encoded3).assertEqual('-666');

      // Note that -0666.6 is not a legal number.

      const encoded100 = TJSON.encodeToString<Date>(new Date(-0), 'Date');
      expect(encoded100).assertEqual('0');

      const encoded101 = TJSON.encodeToString<Date>(new Date(-0.0), 'Date');
      expect(encoded101).assertEqual('0');

      const encoded102 = TJSON.encodeToString<Date>(new Date(0), 'Date');
      expect(encoded102).assertEqual('0');

      const encoded103 = TJSON.encodeToString<Date>(new Date(0.0), 'Date');
      expect(encoded103).assertEqual('0');

      const encoded104 = TJSON.encodeToString<Date>(new Date(+0), 'Date');
      expect(encoded104).assertEqual('0');

      const encoded105 = TJSON.encodeToString<Date>(new Date(+0.0), 'Date');
      expect(encoded105).assertEqual('0');

      const encoded200 = TJSON.encodeToString<Date>(new Date(666), 'Date');
      expect(encoded200).assertEqual('666');

      const encoded201 = TJSON.encodeToString<Date>(new Date(666.0), 'Date');
      expect(encoded201).assertEqual('666');

      const encoded202 = TJSON.encodeToString<Date>(new Date(666.6), 'Date');
      expect(encoded202).assertEqual('666');

      const encoded203 = TJSON.encodeToString<Date>(new Date(+666), 'Date');
      expect(encoded203).assertEqual('666');

      const encoded204 = TJSON.encodeToString<Date>(new Date(+666.0), 'Date');
      expect(encoded204).assertEqual('666');

      const encoded205 = TJSON.encodeToString<Date>(new Date(+666.6), 'Date');
      expect(encoded205).assertEqual('666');

      // Note that +0666.6 is not a legal number.
    });

    it('decodeFiniteNumberString_viaDate_returnFiniteIntegerDateOrThrowError', 0, () => {
      const decoded1 = TJSON.decodeFromString<Date>('-666', 'Date');
      expect(decoded1.getTime()).assertEqual(-666);

      const decoded2 = TJSON.decodeFromString<Date>('-666.0', 'Date');
      expect(decoded2.getTime()).assertEqual(-666);

      const decoded3 = TJSON.decodeFromString<Date>('-666.6', 'Date');
      expect(decoded3.getTime()).assertEqual(-666);

      try {
        const decoded4 = TJSON.decodeFromString<Date>('-0666.6', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const decoded100 = TJSON.decodeFromString<Date>('-0', 'Date');
      expect(decoded100.getTime()).assertEqual(0);

      const decoded101 = TJSON.decodeFromString<Date>('-0.0', 'Date');
      expect(decoded101.getTime()).assertEqual(0);

      const decoded102 = TJSON.decodeFromString<Date>('0', 'Date');
      expect(decoded102.getTime()).assertEqual(0);

      const decoded103 = TJSON.decodeFromString<Date>('0.0', 'Date');
      expect(decoded103.getTime()).assertEqual(0);

      try {
        const decoded104 = TJSON.decodeFromString<Date>('+0', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded105 = TJSON.decodeFromString<Date>('+0.0', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const decoded200 = TJSON.decodeFromString<Date>('666', 'Date');
      expect(decoded200.getTime()).assertEqual(666);

      const decoded201 = TJSON.decodeFromString<Date>('666.0', 'Date');
      expect(decoded201.getTime()).assertEqual(666);

      const decoded202 = TJSON.decodeFromString<Date>('666.6', 'Date');
      expect(decoded202.getTime()).assertEqual(666);

      try {
        const decoded203 = TJSON.decodeFromString<Date>('+666', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded204 = TJSON.decodeFromString<Date>('+666.0', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded205 = TJSON.decodeFromString<Date>('+666.6', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded206 = TJSON.decodeFromString<Date>('0666.6', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const decoded207 = TJSON.decodeFromString<Date>('+0666.6', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const decoded300 = TJSON.decodeFromString<Date>('-1e6', 'Date');
      expect(decoded300.getTime()).assertEqual(-1_000_000);

      const decoded301 = TJSON.decodeFromString<Date>('-1.101e6', 'Date');
      expect(decoded301.getTime()).assertEqual(-1_101_000);

      const decoded302 = TJSON.decodeFromString<Date>('-1.101e-2', 'Date');
      expect(decoded302.getTime()).assertEqual(0);

      try {
        const decoded303 = TJSON.decodeFromString<Date>('-01.101e-2', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const decoded304 = TJSON.decodeFromString<Date>('1e6', 'Date');
      expect(decoded304.getTime()).assertEqual(1_000_000);

      const decoded305 = TJSON.decodeFromString<Date>('1.101e6', 'Date');
      expect(decoded305.getTime()).assertEqual(1_101_000);

      const decoded306 = TJSON.decodeFromString<Date>('1.101e-2', 'Date');
      expect(decoded306.getTime()).assertEqual(0);

      try {
        const decoded307 = TJSON.decodeFromString<Date>('01.101e-2', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const decoded308 = TJSON.decodeFromString<Date>('+1e6', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded309 = TJSON.decodeFromString<Date>('+1.101e6', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded310 = TJSON.decodeFromString<Date>('+1.101e-2', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded311 = TJSON.decodeFromString<Date>('+01.101e-2', 'Date');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }
    });

    it('encodeNonFiniteNumberDate_viaDate_returnNaNString', 0, () => {
      const encoded1 = TJSON.encodeToString<Date>(new Date(Number.NEGATIVE_INFINITY), 'Date');
      expect(encoded1).assertEqual('NaN');

      const encoded2 = TJSON.encodeToString<Date>(new Date(Number.POSITIVE_INFINITY), 'Date');
      expect(encoded2).assertEqual('NaN');

      const encoded3 = TJSON.encodeToString<Date>(new Date(Number.NaN), 'Date');
      expect(encoded3).assertEqual('NaN');
    });

    it('decodeNonFiniteNumberString_viaDate_returnNaNDate', 0, () => {
      const decoded1 = TJSON.decodeFromString<Date>('-Infinity', 'Date');
      expect(decoded1.getTime()).assertNaN();

      const decoded2 = TJSON.decodeFromString<Date>('Infinity', 'Date');
      expect(decoded2.getTime()).assertNaN();

      const decoded3 = TJSON.decodeFromString<Date>('NaN', 'Date');
      expect(decoded3.getTime()).assertNaN();
    });

    // -------------------------------- ArrayList --------------------------------

    arrayLikeTestCases.forEach((testCase: ArrayLikeTestCase<ESObject>) => {
      it(`codecArrayList<${testCase.elementTypeName}>_checkDeepEquals`, 0, () => {
        const toEncodeArrayList: ArrayList<ESObject> = new ArrayList();
        testCase.toEncode.forEach((element: ESObject) => {
          toEncodeArrayList.add(element);
        });
        const arrayListTypeKey: TypeKey<ArrayList<ESObject>> =
          { classKey: 'ArrayList', genericTypes: [testCase.elementTypeKey] };
        const expectedDecoded: ArrayList<ESObject> = new ArrayList();
        testCase.decoded.forEach((element: ESObject) => {
          expectedDecoded.add(element);
        });

        const encoded = TJSON.encodeToString<ArrayList<ESObject>>(toEncodeArrayList, arrayListTypeKey);
        expect(encoded).assertEqual(testCase.encoded);

        const decoded: ArrayList<ESObject> = TJSON.decodeFromString<ArrayList<ESObject>>(encoded, arrayListTypeKey);
        expect(decoded).assertDeepEquals(expectedDecoded);
      });
    });

    // -------------------------------- HashMap --------------------------------
    it('transHashMap_withUndefinedKey', 0, () => {
      try {
        const map = new HashMap<undefined, string>();
        map.set(undefined, 'value');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertEqual('The type of "key" must be Key of JS. Received value is: undefined');
      }

      try {
        const decoded = TJSON.decodeFromString<HashMap<undefined, string>>(
          '{"undefined":"value"}', { classKey: 'HashMap', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertEqual('The type of "key" must be Key of JS. Received value is: undefined');
      }
    });

    it('decodeHashMap_withInvalidUndefinedKey', 0, () => {
      const encoded1 = '{undefined:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<HashMap<undefined, string>>(
          encoded1, { classKey: 'HashMap', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"null":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<HashMap<undefined, string>>(
          encoded2, { classKey: 'HashMap', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`undefined`');
        expect(e.message).assertContain('`null`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<HashMap<undefined, string>>(
          encoded3, { classKey: 'HashMap', genericTypes: ['undefined', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`undefined`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transHashMap_withUndefinedKindKey', 0, () => {
      const map = new HashMap<UndefinedKindModel, string>();
      map.set(new UndefinedKindModel('k0'), 'v0');
      map.set(new UndefinedKindModel('k1'), 'v1');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: [UndefinedKindModel, 'string'] });
      // 检查"undefined"键只出现一次
      expect((encoded.match(/"undefined":/g) || []).length).assertEqual(1);
      // 检查包含"undefined":"v0"或者"undefined":"v1"中的一个
      expect(encoded.includes('"undefined":"v0"') || encoded.includes('"undefined":"v1"')).assertEqual(true);

      const decoded = TJSON.decodeFromString<HashMap<UndefinedKindModel, string>>(
        encoded, { classKey: 'HashMap', genericTypes: [UndefinedKindModel, 'string'] });
      expect(decoded.length).assertEqual(1);
      const entry: [UndefinedKindModel, string] = decoded.entries().next().value;
      expect(entry[0].p0).assertEqual('I like undefined');
      expect(entry[1] === 'v0' || entry[1] === 'v1').assertEqual(true);
    });

    it('transHashMap_withNullKey', 0, () => {
      const map = new HashMap<null, string>();
      map.set(null, 'value');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: ['null', 'string'] });
      expect(encoded).assertEqual('{"null":"value"}');

      const decoded = TJSON.decodeFromString<HashMap<null, string>>(
        encoded, { classKey: 'HashMap', genericTypes: ['null', 'string'] });
      expect(decoded.get(null)).assertEqual('value');
    });

    it('decodeHashMap_withInvalidNullKey', 0, () => {
      const encoded1 = '{null:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<HashMap<null, string>>(
          encoded1, { classKey: 'HashMap', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"undefined":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<HashMap<null, string>>(
          encoded2, { classKey: 'HashMap', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`null`');
        expect(e.message).assertContain('`undefined`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<HashMap<null, string>>(
          encoded3, { classKey: 'HashMap', genericTypes: ['null', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`null`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transHashMap_withNullKindKey', 0, () => {
      const map = new HashMap<NullKindModel, string>();
      map.set(new NullKindModel('k0'), 'v0');
      map.set(new NullKindModel('k1'), 'v1');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: [NullKindModel, 'string'] });
      // 检查"null"键只出现一次
      expect((encoded.match(/"null":/g) || []).length).assertEqual(1);
      // 检查包含"null":"v0"或者"null":"v1"中的一个
      expect(encoded.includes('"null":"v0"') || encoded.includes('"null":"v1"')).assertEqual(true);

      const decoded = TJSON.decodeFromString<HashMap<NullKindModel, string>>(
        encoded, { classKey: 'HashMap', genericTypes: [NullKindModel, 'string'] });
      expect(decoded.length).assertEqual(1);
      const entry1: [NullKindModel, string] = decoded.entries().next().value;
      expect(entry1[0].p0).assertEqual('I like null');
      expect(entry1[1] === 'v0' || entry1[1] === 'v1').assertEqual(true);
    });

    it('transHashMap_withBooleanKey', 0, () => {
      const map = new HashMap<boolean, string>();
      map.set(true, 'true_value');
      map.set(false, 'false_value');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: ['boolean', 'string'] });
      expect(encoded).assertContain('"true":"true_value"');
      expect(encoded).assertContain('"false":"false_value"');

      const decoded = TJSON.decodeFromString<HashMap<boolean, string>>(
        encoded, { classKey: 'HashMap', genericTypes: ['boolean', 'string'] });
      expect(decoded.get(true)).assertEqual('true_value');
      expect(decoded.get(false)).assertEqual('false_value');
    });

    it('decodeHashMap_withInvalidBooleanKey', 0, () => {
      const encoded1 = '{true:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<HashMap<boolean, string>>(
          encoded1, { classKey: 'HashMap', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"TRUE":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<HashMap<boolean, string>>(
          encoded2, { classKey: 'HashMap', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`boolean`');
        expect(e.message).assertContain('`TRUE`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<HashMap<boolean, string>>(
          encoded3, { classKey: 'HashMap', genericTypes: ['boolean', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`boolean`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transHashMap_withBooleanKindKey', 0, () => {
      const map = new HashMap<BooleanKindModel, string>();
      map.set(new BooleanKindModel(true), 'v0');
      map.set(new BooleanKindModel(false), 'v1');
      map.set(new BooleanKindModel(true), 'v2');
      map.set(new BooleanKindModel(false), 'v3');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: [BooleanKindModel, 'string'] });
      // 检查"true"键只出现一次
      expect((encoded.match(/"true":/g) || []).length).assertEqual(1);
      // 检查包含"true":"v0"或者"true":"v2"中的一个
      expect(encoded.includes('"true":"v0"') || encoded.includes('"true":"v2"')).assertEqual(true);
      // 检查"false"键只出现一次
      expect((encoded.match(/"false":/g) || []).length).assertEqual(1);
      // 检查包含"false":"v1"或者"false":"v3"中的一个
      expect(encoded.includes('"false":"v1"') || encoded.includes('"false":"v3"')).assertEqual(true);

      const decoded = TJSON.decodeFromString<HashMap<BooleanKindModel, string>>(
        encoded, { classKey: 'HashMap', genericTypes: [BooleanKindModel, 'string'] });
      expect(decoded.length).assertEqual(2);
      decoded.forEach((value, key) => {
        if (key!.value === true) {
          expect(value === 'v0' || value === 'v2');
        } else {
          expect(value === 'v1' || value === 'v3');
        }
      });
    });

    it('transHashMap_withNumberKey', 0, () => {
      const map = new HashMap<number, string>();
      map.set(-1, '-1_value');
      map.set(-1.0, '-1.0_value');
      map.set(-0, '-0_value');
      map.set(0, '0_value');
      map.set(1, '1_value');
      map.set(1.0, '1.0_value');
      map.set(2, '2_value');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: ['number', 'string'] });
      expect(encoded).not().assertContain('"-1.0"');
      // 检查"-1"键只出现一次
      expect((encoded.match(/"-1":/g) || []).length).assertEqual(1);
      // 检查包含"-1":"-1_value"或者"-1":"-1.0_value"中的一个
      expect(encoded.includes('"-1":"-1_value"') || encoded.includes('"-1":"-1.0_value"')).assertEqual(true);
      expect(encoded).not().assertContain('"-0"');
      // 检查"0"键只出现一次
      expect((encoded.match(/"0":/g) || []).length).assertEqual(1);
      // 检查包含"0":"-0_value"或者"0":"0_value"中的一个
      expect(encoded.includes('"0":"-0_value"') || encoded.includes('"0":"0_value"')).assertEqual(true);
      expect(encoded).not().assertContain('"1.0"');
      // 检查"1"键只出现一次
      expect((encoded.match(/"1":/g) || []).length).assertEqual(1);
      // 检查包含"1":"1_value"或者"1":"1.0_value"中的一个
      expect(encoded.includes('"1":"1_value"') || encoded.includes('"1":"1.0_value"')).assertEqual(true);
      expect(encoded).assertContain('"2":"2_value"');

      const decoded = TJSON.decodeFromString<HashMap<number, string>>(
        encoded, { classKey: 'HashMap', genericTypes: ['number', 'string'] });
      expect(decoded.get(-1) === '-1_value' || decoded.get(-1) === '-1.0_value').assertEqual(true);
      expect(decoded.get(-1.0) === '-1_value' || decoded.get(-1.0) === '-1.0_value').assertEqual(true);
      // Note: In `HashMap`, `-0` and `0` are treated as NOT EQUAL keys.
      expect(decoded.get(-0)).assertEqual(undefined);
      expect(decoded.get(0) === '0_value' || decoded.get(0) === '0.0_value').assertEqual(true);
      expect(decoded.get(1) === '1_value' || decoded.get(1) === '1.0_value').assertEqual(true);
      expect(decoded.get(1.0) === '1_value' || decoded.get(1.0) === '1.0_value').assertEqual(true);
      expect(decoded.get(2)).assertEqual('2_value');
    });

    it('decodeHashMap_withInvalidNumberKey', 0, () => {
      const encoded1 = '{123.0:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<HashMap<number, string>>(
          encoded1, { classKey: 'HashMap', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"NaN":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<HashMap<number, string>>(
          encoded2, { classKey: 'HashMap', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`number`');
        expect(e.message).assertContain('`NaN`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<HashMap<number, string>>(
          encoded3, { classKey: 'HashMap', genericTypes: ['number', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`number`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transHashMap_withNumberKindKey', 0, () => {
      const map = new HashMap<NumberKindModel, string>();
      map.set(new NumberKindModel(0), 'v0');
      map.set(new NumberKindModel(0.0), 'v0.0');
      map.set(new NumberKindModel(-0.0), '-v0.0');
      map.set(new NumberKindModel(1), 'v1');
      map.set(new NumberKindModel(1.0), 'v1.0');
      map.set(new NumberKindModel(2), 'v2');
      map.set(new NumberKindModel(2.0), 'v2.0');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: [NumberKindModel, 'string'] });
      expect(encoded).not().assertContain('"0.0":');
      expect(encoded).not().assertContain('"-0.0":');
      // 检查"0"键只出现一次
      expect((encoded.match(/"0":/g) || []).length).assertEqual(1);
      // 检查包含"0":"v0"或者"0":"v0.0"或者"0":"-v0.0"中的一个
      expect(encoded.includes('"0":"v0"') || encoded.includes('"0":"v0.0"') || encoded.includes('"0":"-v0.0"'))
        .assertEqual(true);
      expect(encoded).not().assertContain('"1.0":');
      // 检查"1"键只出现一次
      expect((encoded.match(/"1":/g) || []).length).assertEqual(1);
      // 检查包含"1":"v1"或者"1":"v1.0"中的一个
      expect(encoded.includes('"1":"v1"') || encoded.includes('"1":"v1.0"')).assertEqual(true);
      expect(encoded).not().assertContain('"2.0":');
      // 检查"2"键只出现一次
      expect((encoded.match(/"2":/g) || []).length).assertEqual(1);
      // 检查包含"2":"v2"或者"2":"v2.0"中的一个
      expect(encoded.includes('"2":"v2"') || encoded.includes('"2":"v2.0"')).assertEqual(true);

      const decoded = TJSON.decodeFromString<HashMap<NumberKindModel, string>>(
        encoded, { classKey: 'HashMap', genericTypes: [NumberKindModel, 'string'] });
      expect(decoded.length).assertEqual(3);
      decoded.forEach((value, key) => {
        switch (key!.value) {
          case 0:
            expect(value === 'v0' || value === 'v0.0' || value === '-v0.0').assertEqual(true);
            break;
          case 1:
            expect(value === 'v1' || value === 'v1.0').assertEqual(true);
            break;
          case 2:
            expect(value === 'v2' || value === 'v2.0').assertEqual(true);
            break;
          default:
            expect().assertFail();
            break;
        }
      });
    });

    it('transHashMap_withStringKey', 0, () => {
      const map = new HashMap<string, string>();
      map.set('key1', 'value1');
      map.set('key2', 'value2');
      map.set('key3', 'value3');
      map.set('1', 'value1');
      map.set('2', 'value2');
      map.set('3', 'value3');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: ['string', 'string'] });
      expect(encoded).assertContain('"key1":"value1"');
      expect(encoded).assertContain('"key2":"value2"');
      expect(encoded).assertContain('"key3":"value3"');
      expect(encoded).assertContain('"1":"value1"');
      expect(encoded).assertContain('"2":"value2"');
      expect(encoded).assertContain('"3":"value3"');

      const decoded = TJSON.decodeFromString<HashMap<string, string>>(encoded,
        { classKey: 'HashMap', genericTypes: ['string', 'string'] });
      expect(decoded.get('key1')).assertEqual('value1');
      expect(decoded.get('key2')).assertEqual('value2');
      expect(decoded.get('key3')).assertEqual('value3');
      expect(decoded.get('1')).assertEqual('value1');
      expect(decoded.get('2')).assertEqual('value2');
      expect(decoded.get('3')).assertEqual('value3');
    });

    it('decodeHashMap_withInvalidStringKey', 0, () => {
      const encoded1 = '{abc:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<HashMap<string, string>>(
          encoded1, { classKey: 'HashMap', genericTypes: ['string', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }
    });

    it('transHashMap_withStringKindKey', 0, () => {
      const map = new HashMap<StringKindModel, string>();
      map.set(new StringKindModel('good'), 'v_good');
      map.set(new StringKindModel('bad'), 'v_bad');
      map.set(new StringKindModel('god'), 'v_god');
      map.set(new StringKindModel('good'), 'v_good_2');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: [StringKindModel, 'string'] });
      // 检查"good"键只出现一次
      expect((encoded.match(/"good":/g) || []).length).assertEqual(1);
      // 检查包含"good":"v_good"或者"good":"v_good_2"中的一个
      expect(encoded.includes('"good":"v_good"') || encoded.includes('"good":"v_good_2"')).assertEqual(true);
      expect(encoded).assertContain('"bad":"v_bad"');
      expect(encoded).assertContain('"god":"v_god"');

      const decoded = TJSON.decodeFromString<HashMap<StringKindModel, string>>(
        encoded, { classKey: 'HashMap', genericTypes: [StringKindModel, 'string'] });
      expect(decoded.length).assertEqual(3);
      decoded.forEach((value, key) => {
        switch (key!.content) {
          case 'good':
            expect(value === 'v_good' || value === 'v_good_2').assertEqual(true);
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

    it('transHashMap_withBigintKey', 0, () => {
      const map = new HashMap<bigint, string>();
      map.set(-1n, '-1n_value');
      map.set(-0n, '-0n_value');
      map.set(0n, '0n_value');
      map.set(1n, '1n_value');
      map.set(2n, '2n_value');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: ['bigint', 'string'] });
      expect(encoded).assertContain('"-1":"-1n_value"');
      expect(encoded).not().assertContain('"-0"');
      // 检查"0"键只出现一次
      expect((encoded.match(/"0":/g) || []).length).assertEqual(1);
      // 检查包含"0":"-0n_value"或者"0":"0n_value"中的一个
      expect(encoded.includes('"0":"-0n_value"') || encoded.includes('"0":"0n_value"')).assertEqual(true);
      expect(encoded).assertContain('"1":"1n_value"');
      expect(encoded).assertContain('"2":"2n_value"');

      const decoded = TJSON.decodeFromString<HashMap<bigint, string>>(
        encoded, { classKey: 'HashMap', genericTypes: ['bigint', 'string'] });
      expect(decoded.get(-1n)).assertEqual('-1n_value');
      expect(decoded.get(-0n) === '-0n_value' || decoded.get(-0n) === '0n_value').assertEqual(true);
      expect(decoded.get(0n) === '-0n_value' || decoded.get(0n) === '0n_value').assertEqual(true);
      expect(decoded.get(1n)).assertEqual('1n_value');
      expect(decoded.get(2n)).assertEqual('2n_value');
    });

    it('decodeHashMap_withInvalidBigintKey', 0, () => {
      const encoded1 = '{123:"value"}';
      try {
        const decoded1 = TJSON.decodeFromString<HashMap<bigint, string>>(
          encoded1, { classKey: 'HashMap', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('expected a string key');
      }

      const encoded2 = '{"123n":"value"}';
      try {
        const decoded2 = TJSON.decodeFromString<HashMap<bigint, string>>(
          encoded2, { classKey: 'HashMap', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`bigint`');
        expect(e.message).assertContain('`123n`');
      }

      const encoded3 = '{"abc":"value"}';
      try {
        const decoded3 = TJSON.decodeFromString<HashMap<bigint, string>>(
          encoded3, { classKey: 'HashMap', genericTypes: ['bigint', 'string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH);
        expect(e.message).assertContain('`bigint`');
        expect(e.message).assertContain('`abc`');
      }
    });

    it('transHashMap_withBigintKindKey', 0, () => {
      const map = new HashMap<BigintKindModel, string>();
      map.set(new BigintKindModel(1n), 'v1');
      map.set(new BigintKindModel(12n), 'v12');
      map.set(new BigintKindModel(123n), 'v123');
      map.set(new BigintKindModel(1n), 'v1_2');
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: [BigintKindModel, 'string'] });
      // 检查"1"键只出现一次
      expect((encoded.match(/"1":/g) || []).length).assertEqual(1);
      // 检查包含"1":"v1"或者"1":"v1_2"中的一个
      expect(encoded.includes('"1":"v1"') || encoded.includes('"1":"v1_2"')).assertEqual(true);
      expect(encoded).assertContain('"12":"v12"');
      expect(encoded).assertContain('"123":"v123"');

      const decoded = TJSON.decodeFromString<HashMap<BigintKindModel, string>>(
        encoded, { classKey: 'HashMap', genericTypes: [BigintKindModel, 'string'] });
      expect(decoded.length).assertEqual(3);
      decoded.forEach((value, key) => {
        switch (key!.value) {
          case 1n:
            expect(value === 'v1' || value === 'v1_2').assertEqual(true);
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

    it('transHashMap_withSerializableValue', 0, () => {
      const map = new HashMap<string, Trophy>();
      map.set('0', new Trophy('Trophy0'));
      map.set('1', new Trophy('Trophy1'));
      map.set('2', new Trophy('Trophy2'));
      map.set('3', new Trophy('Trophy3'));
      const encoded = TJSON.encodeToString(map, { classKey: 'HashMap', genericTypes: ['string', Trophy] });
      expect(encoded).assertContain('"0":{"name":"Trophy0"}');
      expect(encoded).assertContain('"1":{"name":"Trophy1"}');
      expect(encoded).assertContain('"2":{"name":"Trophy2"}');
      expect(encoded).assertContain('"3":{"name":"Trophy3"}');

      const decoded = TJSON.decodeFromString<HashMap<string, Trophy>>(
        encoded, { classKey: 'HashMap', genericTypes: ['string', Trophy] });
      expect(decoded.get('0')?.name).assertEqual('Trophy0');
      expect(decoded.get('1')?.name).assertEqual('Trophy1');
      expect(decoded.get('2')?.name).assertEqual('Trophy2');
      expect(decoded.get('3')?.name).assertEqual('Trophy3');
    });

    // -------------------------------- HashSet --------------------------------

    setLikeTestCases.forEach((testCase: SetLikeTestCase<ESObject>) => {
      it(`codecHashSet<${testCase.elementTypeName}>_checkEncodedOccurrnecesAndDecodedElementCount`, 0, () => {
        const toEncodeHashSet: HashSet<ESObject> = new HashSet();
        testCase.toEncodeElements.forEach((element: ESObject) => {
          toEncodeHashSet.add(element);
        });
        const hashSetTypeKey: TypeKey<HashSet<ESObject>> =
          { classKey: 'HashSet', genericTypes: [testCase.elementTypeKey] };

        const encoded = TJSON.encodeToString<HashSet<ESObject>>(toEncodeHashSet, hashSetTypeKey);
        testCase.encodedOccurrences.forEach(occurrence => {
          expect((encoded.match(occurrence.keyword) || []).length).assertEqual(occurrence.times);
        });

        const decoded: HashSet<ESObject> = TJSON.decodeFromString<HashSet<ESObject>>(encoded, hashSetTypeKey);
        expect(decoded.length).assertDeepEquals(testCase.decodedElementsCount);
      });
    });

    // -------------------------------- List --------------------------------

    arrayLikeTestCases.forEach((testCase: ArrayLikeTestCase<ESObject>) => {
      it(`codecList<${testCase.elementTypeName}>_checkDeepEquals`, 0, () => {
        const toEncodeList: List<ESObject> = new List();
        testCase.toEncode.forEach((element: ESObject) => {
          toEncodeList.add(element);
        });
        const listTypeKey: TypeKey<List<ESObject>> = { classKey: 'List', genericTypes: [testCase.elementTypeKey] };
        const expectedDecoded: List<ESObject> = new List();
        testCase.decoded.forEach((element: ESObject) => {
          expectedDecoded.add(element);
        });

        const encoded = TJSON.encodeToString<List<ESObject>>(toEncodeList, listTypeKey);
        expect(encoded).assertEqual(testCase.encoded);

        const decoded: List<ESObject> = TJSON.decodeFromString<List<ESObject>>(encoded, listTypeKey);
        expect(decoded).assertDeepEquals(expectedDecoded);
      });
    });

  });
}

interface ArrayLikeTestCase<T> {
  elementTypeName: string,
  toEncode: T[],
  elementTypeKey: TypeKey<T>,
  encoded: string,
  decoded: T[]
}

function createArrayLikeTestCases(): ArrayLikeTestCase<ESObject>[] {
  const a1 = [undefined, undefined, undefined, undefined];
  const c1: ArrayLikeTestCase<undefined> = {
    elementTypeName: 'undefined',
    toEncode: a1,
    elementTypeKey: 'undefined',
    encoded: '[null,null,null,null]',
    decoded: a1
  };

  const a2 = [null, null, null, null];
  const c2: ArrayLikeTestCase<null> = {
    elementTypeName: 'null',
    toEncode: a2,
    elementTypeKey: 'null',
    encoded: '[null,null,null,null]',
    decoded: a2
  };

  const a3 = [true, false, true, false];
  const c3: ArrayLikeTestCase<boolean> = {
    elementTypeName: 'boolean',
    toEncode: a3,
    elementTypeKey: 'boolean',
    encoded: '[true,false,true,false]',
    decoded: a3
  };

  // 省略了`-0`和`-0.0`的用例, 因为assertDeepEquals中`-0`和`0`以及`-0.0`和`0`的对比结果是不相等, 可能是因为使用的Object.is()方法进行的判断.

  const a4 = [-666, -666.6, 0, 0.0, 666, 666.6];
  const c4: ArrayLikeTestCase<number> = {
    elementTypeName: 'number',
    toEncode: a4,
    elementTypeKey: 'number',
    encoded: '[-666,-666.6,0,0,666,666.6]',
    decoded: a4
  };

  const a5 = ['abc', 'def', 'ghi', 'jkl'];
  const c5: ArrayLikeTestCase<string> = {
    elementTypeName: 'string',
    toEncode: a5,
    elementTypeKey: 'string',
    encoded: '["abc","def","ghi","jkl"]',
    decoded: a5
  };

  // 省略了bigint的用例, 因为assertDeepEquals无法对bigint进行比对.

  const a10 = [new Trophy('金球奖'), new Trophy('大力神杯'), new Trophy('小区奖')];
  const c10: ArrayLikeTestCase<Trophy> = {
    elementTypeName: 'Trophy',
    toEncode: a10,
    elementTypeKey: Trophy,
    encoded: '[{"name":"金球奖"},{"name":"大力神杯"},{"name":"小区奖"}]',
    decoded: a10
  };
  return [c1, c2, c3, c4, c5, c10];
}

interface SetLikeTestCase<T> {
  elementTypeName: string,
  toEncodeElements: T[],
  elementTypeKey: TypeKey<T>,
  encodedOccurrences: Occurrence[],

  // Checking deep equality between two sets is complex (especially with object elements),
  // so this implementation uses a simplified check: only verifying that the sets have the same size.
  // This is a temporary workaround and may not cover all equality scenarios.
  decodedElementsCount: number
}

interface Occurrence {
  keyword: RegExp,
  times: number
}

function createSetLikeTestCases(): SetLikeTestCase<ESObject>[] {
  const tee1 = [undefined, undefined, undefined, undefined];
  const c1: SetLikeTestCase<undefined> = {
    elementTypeName: 'undefined',
    toEncodeElements: tee1,
    elementTypeKey: 'undefined',
    encodedOccurrences: [{ keyword: /null/g, times: 1 }],
    decodedElementsCount: 1
  };

  const tee2 = [null, null, null, null];
  const c2: SetLikeTestCase<null> = {
    elementTypeName: 'null',
    toEncodeElements: tee2,
    elementTypeKey: 'null',
    encodedOccurrences: [{ keyword: /null/g, times: 1 }],
    decodedElementsCount: 1
  };

  const tee3 = [true, false, true, false];
  const c3: SetLikeTestCase<boolean> = {
    elementTypeName: 'boolean',
    toEncodeElements: tee3,
    elementTypeKey: 'boolean',
    encodedOccurrences: [{ keyword: /true/g, times: 1 }, { keyword: /false/g, times: 1 }],
    decodedElementsCount: 2
  };

  // 省略了`-0`和`-0.0`的用例, 因为assertDeepEquals中`-0`和`0`以及`-0.0`和`0`的对比结果是不相等, 可能是因为使用的Object.is()方法进行的判断.

  const tee4 = [-666, -666.6, 0, 0.0, 666, 666.6];
  const c4: SetLikeTestCase<number> = {
    elementTypeName: 'number',
    toEncodeElements: tee4,
    elementTypeKey: 'number',
    encodedOccurrences: [
      { keyword: /([\[,])-666([,\]])/g, times: 1 },
      { keyword: /([\[,])-666.6([,\]])/g, times: 1 },
      { keyword: /([\[,])0([,\]])/g, times: 1 },
      { keyword: /([\[,])666([,\]])/g, times: 1 },
      { keyword: /([\[,])666.6([,\]])/g, times: 1 },
    ],
    decodedElementsCount: 5
  };

  const tee5 = ['abc', 'def', 'ghi', 'jkl', 'def'];
  const c5: SetLikeTestCase<string> = {
    elementTypeName: 'string',
    toEncodeElements: tee5,
    elementTypeKey: 'string',
    encodedOccurrences: [
      { keyword: /abc/g, times: 1 },
      { keyword: /def/g, times: 1 },
      { keyword: /ghi/g, times: 1 },
      { keyword: /jkl/g, times: 1 }
    ],
    decodedElementsCount: 4
  };

  // 省略了bigint的用例, 因为assertDeepEquals无法对bigint进行比对.

  const s10 = [new Trophy('金球奖'), new Trophy('大力神杯'), new Trophy('小区奖'), new Trophy('金球奖')];
  const c10: SetLikeTestCase<Trophy> = {
    elementTypeName: 'Trophy',
    toEncodeElements: s10,
    elementTypeKey: Trophy,
    encodedOccurrences: [
      { keyword: /金球奖/g, times: 2 },
      { keyword: /大力神杯/g, times: 1 },
      { keyword: /小区奖/g, times: 1 },
    ],
    decodedElementsCount: 4
  };
  return [c1, c2, c3, c4, c5, c10];
}