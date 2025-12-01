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

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium';
import { defaultPatternAndNoSendable_map_test_pb3 } from '@hadss/turbotransprotobufcommon';
import { IsDoubleEqual, IsFloatEqual } from '../../utils/Compare';
import { Uint8ArrayToString } from '../../utils/convert';

const map_test_pb3_inner = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner;
const map_test_pb3 = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3;
const ACTIVE = defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum.ACTIVE;

export default function MapTest() {
  describe('MapTest', () => {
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

    it('ConstructorAndCreateTest', 0, () => {
      let mapObject = new map_test_pb3();
      expect(mapObject.map_int32_int32 !== undefined).assertEqual(true);
      expect(mapObject.map_int64_int64 !== undefined).assertEqual(true);
      expect(mapObject.map_uint32_uint32 !== undefined).assertEqual(true);
      expect(mapObject.map_uint64_uint64 !== undefined).assertEqual(true);
      expect(mapObject.map_sint32_sint32 !== undefined).assertEqual(true);
      expect(mapObject.map_sint64_sint64 !== undefined).assertEqual(true);
      expect(mapObject.map_fixed32_fixed32 !== undefined).assertEqual(true);
      expect(mapObject.map_fixed64_fixed64 !== undefined).assertEqual(true);
      expect(mapObject.map_sfixed32_sfixed32 !== undefined).assertEqual(true);
      expect(mapObject.map_sfixed64_sfixed64 !== undefined).assertEqual(true);
      expect(mapObject.map_bool_bool !== undefined).assertEqual(true);
      expect(mapObject.map_string_string !== undefined).assertEqual(true);
      expect(mapObject.map_string_float !== undefined).assertEqual(true);
      expect(mapObject.map_string_double !== undefined).assertEqual(true);
      expect(mapObject.map_string_bytes !== undefined).assertEqual(true);
      expect(mapObject.map_string_message !== undefined).assertEqual(true);
      expect(mapObject.map_string_enum !== undefined).assertEqual(true);

      let mapObject1 = map_test_pb3.create();
      expect(mapObject1.map_int32_int32 !== undefined).assertEqual(true);
      expect(mapObject1.map_int64_int64 !== undefined).assertEqual(true);
      expect(mapObject1.map_uint32_uint32 !== undefined).assertEqual(true);
      expect(mapObject1.map_uint64_uint64 !== undefined).assertEqual(true);
      expect(mapObject1.map_sint32_sint32 !== undefined).assertEqual(true);
      expect(mapObject1.map_sint64_sint64 !== undefined).assertEqual(true);
      expect(mapObject1.map_fixed32_fixed32 !== undefined).assertEqual(true);
      expect(mapObject1.map_fixed64_fixed64 !== undefined).assertEqual(true);
      expect(mapObject1.map_sfixed32_sfixed32 !== undefined).assertEqual(true);
      expect(mapObject1.map_sfixed64_sfixed64 !== undefined).assertEqual(true);
      expect(mapObject1.map_bool_bool !== undefined).assertEqual(true);
      expect(mapObject1.map_string_string !== undefined).assertEqual(true);
      expect(mapObject1.map_string_float !== undefined).assertEqual(true);
      expect(mapObject1.map_string_double !== undefined).assertEqual(true);
      expect(mapObject1.map_string_bytes !== undefined).assertEqual(true);
      expect(mapObject1.map_string_message !== undefined).assertEqual(true);
      expect(mapObject1.map_string_enum !== undefined).assertEqual(true);

      let int32int32Map: Map<number, number> = new Map();
      int32int32Map.set(123, 123);

      let int64int64Map: Map<bigint, bigint> = new Map();
      int64int64Map.set(9223372036854775807n, 9223372036854775807n);

      let uint32uint32Map: Map<number, number> = new Map();
      uint32uint32Map.set(123, 123);

      let uint64uint64Map: Map<bigint, bigint> = new Map();
      uint64uint64Map.set(9223372036854775807n, 9223372036854775807n);

      let sint32sint32Map: Map<number, number> = new Map();
      sint32sint32Map.set(-123, -123);

      let sint64sint64Map: Map<bigint, bigint> = new Map();
      sint64sint64Map.set(-9223372036854775808n, -9223372036854775808n);

      let fixed32fixed32Map: Map<number, number> = new Map();
      fixed32fixed32Map.set(123, 123);

      let fixed64fixed64Map: Map<bigint, bigint> = new Map();
      fixed64fixed64Map.set(9223372036854775807n, 9223372036854775807n);

      let sFixed32sFixed32Map: Map<number, number> = new Map();
      sFixed32sFixed32Map.set(-123, -123);

      let sFixed64sFixed64Map: Map<bigint, bigint> = new Map();
      sFixed64sFixed64Map.set(-9223372036854775808n, -9223372036854775808n);

      let boolBoolMap: Map<boolean, boolean> = new Map();
      boolBoolMap.set(false, true);

      let stringStringMap: Map<string, string> = new Map();
      stringStringMap.set("abc", "def");

      let stringFloatMap: Map<string, number> = new Map();
      stringFloatMap.set("abc", 1.33);

      let stringDoubleMap: Map<string, number> = new Map();
      stringDoubleMap.set("abc", 1.33333);

      let uint8Array = new Uint8Array([123, 201]);
      let stringBytesMap: Map<string, Uint8Array> = new Map();
      stringBytesMap.set("abc", uint8Array);

      let innerObject: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner = new map_test_pb3_inner();
      innerObject.content = 'abc';
      let stringMessageMap: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner> = new Map();
      stringMessageMap.set('abc', innerObject);

      let stringEnumMap: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum> = new Map();
      stringEnumMap.set("abc", defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum.ACTIVE);

      let mapObjectCreateWithValue = map_test_pb3.create({
        map_int32_int32: int32int32Map,
        map_int64_int64: int64int64Map,
        map_uint32_uint32: uint32uint32Map,
        map_uint64_uint64: uint64uint64Map,
        map_sint32_sint32: sint32sint32Map,
        map_sint64_sint64: sint64sint64Map,
        map_fixed32_fixed32: fixed32fixed32Map,
        map_fixed64_fixed64: fixed64fixed64Map,
        map_sfixed32_sfixed32: sFixed32sFixed32Map,
        map_sfixed64_sfixed64: sFixed64sFixed64Map,
        map_bool_bool: boolBoolMap,
        map_string_string: stringStringMap,
        map_string_float: stringFloatMap,
        map_string_double: stringDoubleMap,
        map_string_bytes: stringBytesMap,
        map_string_message: stringMessageMap,
        map_string_enum: stringEnumMap
      });

      mapObjectCreateWithValue.map_int32_int32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(int32int32Map.get(key));
      });
      mapObjectCreateWithValue.map_int64_int64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(int64int64Map.get(key));
      });
      mapObjectCreateWithValue.map_uint32_uint32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(uint32uint32Map.get(key));
      });
      mapObjectCreateWithValue.map_uint64_uint64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(uint64uint64Map.get(key));
      });
      mapObjectCreateWithValue.map_sint32_sint32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(sint32sint32Map.get(key));
      });
      mapObjectCreateWithValue.map_sint64_sint64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(sint64sint64Map.get(key));
      });
      mapObjectCreateWithValue.map_fixed32_fixed32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(fixed32fixed32Map.get(key));
      });
      mapObjectCreateWithValue.map_fixed64_fixed64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(fixed64fixed64Map.get(key));
      });
      mapObjectCreateWithValue.map_sfixed32_sfixed32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(sFixed32sFixed32Map.get(key));
      });
      mapObjectCreateWithValue.map_sfixed64_sfixed64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(sFixed64sFixed64Map.get(key));
      });
      mapObjectCreateWithValue.map_bool_bool.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(boolBoolMap.get(key));
      });
      mapObjectCreateWithValue.map_string_string.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringStringMap.get(key));
      });
      mapObjectCreateWithValue.map_string_float.forEach((value: ESObject, key: ESObject) => {
        expect(IsFloatEqual(value, stringFloatMap.get(key)!)).assertEqual(true);
      });
      mapObjectCreateWithValue.map_string_double.forEach((value: ESObject, key: ESObject) => {
        expect(IsDoubleEqual(value, stringDoubleMap.get(key)!)).assertEqual(true);
      });
      mapObjectCreateWithValue.map_string_bytes.forEach((value: ESObject, key: ESObject) => {
        expect(Uint8ArrayToString(value)).assertEqual(Uint8ArrayToString(stringBytesMap.get(key)!));
      });
      mapObjectCreateWithValue.map_string_message.forEach((value: ESObject, key: ESObject) => {
        let obj: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner = stringMessageMap.get(key)!;
        expect(value.content).assertEqual(obj.content);
      });
      mapObjectCreateWithValue.map_string_enum.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringEnumMap.get(key));
      });
    });

    it('EncodeAndDecodeDefaultValueTest', 0, () => {
      let mapObject: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3 = new map_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3;

      buffer = map_test_pb3.encode(mapObject)!;
      res = map_test_pb3.decode(buffer)!;

      expect(res.map_int32_int32 !== undefined).assertEqual(true);
      expect(res.map_int64_int64 !== undefined).assertEqual(true);
      expect(res.map_uint32_uint32 !== undefined).assertEqual(true);
      expect(res.map_uint64_uint64 !== undefined).assertEqual(true);
      expect(res.map_sint32_sint32 !== undefined).assertEqual(true);
      expect(res.map_sint64_sint64 !== undefined).assertEqual(true);
      expect(res.map_fixed32_fixed32 !== undefined).assertEqual(true);
      expect(res.map_fixed64_fixed64 !== undefined).assertEqual(true);
      expect(res.map_sfixed32_sfixed32 !== undefined).assertEqual(true);
      expect(res.map_sfixed64_sfixed64 !== undefined).assertEqual(true);
      expect(res.map_bool_bool !== undefined).assertEqual(true);
      expect(res.map_string_string !== undefined).assertEqual(true);
      expect(res.map_string_float !== undefined).assertEqual(true);
      expect(res.map_string_double !== undefined).assertEqual(true);
      expect(res.map_string_bytes !== undefined).assertEqual(true);
      expect(res.map_string_message !== undefined).assertEqual(true);
      expect(res.map_string_enum !== undefined).assertEqual(true);
    });

    it('EncodeAndDecodeChangeValueTest', 0, () => {
      let mapObject = new map_test_pb3();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3;

      let int32int32Map: Map<number, number> = new Map();
      int32int32Map.set(123, 123);
      mapObject.map_int32_int32 = int32int32Map;
      let int64int64Map: Map<bigint, bigint> = new Map();
      int64int64Map.set(9223372036854775807n, 9223372036854775807n);
      mapObject.map_int64_int64 = int64int64Map;
      let uint32uint32Map: Map<number, number> = new Map();
      uint32uint32Map.set(123, 123);
      mapObject.map_uint32_uint32 = uint32uint32Map;
      let uint64uint64Map: Map<bigint, bigint> = new Map();
      uint64uint64Map.set(9223372036854775807n, 9223372036854775807n);
      mapObject.map_uint64_uint64 = uint64uint64Map;
      let sint32sint32Map: Map<number, number> = new Map();
      sint32sint32Map.set(-123, -123);
      mapObject.map_sint32_sint32 = sint32sint32Map;
      let sint64sint64Map: Map<bigint, bigint> = new Map();
      sint64sint64Map.set(-9223372036854775808n, -9223372036854775808n);
      mapObject.map_sint64_sint64 = sint64sint64Map;
      let fixed32fixed32Map: Map<number, number> = new Map();
      fixed32fixed32Map.set(123, 123);
      mapObject.map_fixed32_fixed32 = fixed32fixed32Map;
      let fixed64fixed64Map: Map<bigint, bigint> = new Map();
      fixed64fixed64Map.set(9223372036854775807n, 9223372036854775807n);
      mapObject.map_fixed64_fixed64 = fixed64fixed64Map;
      let sFixed32sFixed32Map: Map<number, number> = new Map();
      sFixed32sFixed32Map.set(-123, -123);
      mapObject.map_sfixed32_sfixed32 = sFixed32sFixed32Map;
      let sFixed64sFixed64Map: Map<bigint, bigint> = new Map();
      sFixed64sFixed64Map.set(-9223372036854775808n, -9223372036854775808n);
      mapObject.map_sfixed64_sfixed64 = sFixed64sFixed64Map;
      let boolBoolMap: Map<boolean, boolean> = new Map();
      boolBoolMap.set(false, true);
      mapObject.map_bool_bool = boolBoolMap;
      let stringStringMap: Map<string, string> = new Map();
      stringStringMap.set("abc", "def");
      mapObject.map_string_string = stringStringMap;
      let stringFloatMap: Map<string, number> = new Map();
      stringFloatMap.set("abc", 1.33);
      mapObject.map_string_float = stringFloatMap;
      let stringDoubleMap: Map<string, number> = new Map();
      stringDoubleMap.set("abc", 1.33333);
      mapObject.map_string_double = stringDoubleMap;
      let uint8Array = new Uint8Array([123, 201]);
      let stringBytesMap: Map<string, Uint8Array> = new Map();
      stringBytesMap.set("abc", uint8Array);
      mapObject.map_string_bytes = stringBytesMap;
      let innerObject: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner = new map_test_pb3_inner();
      innerObject.content = 'abc';
      let stringMessageMap: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner> = new Map();
      stringMessageMap.set('abc', innerObject);
      mapObject.map_string_message = stringMessageMap;
      let stringEnumMap: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum> = new Map();
      stringEnumMap.set("abc", defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum.ACTIVE);
      mapObject.map_string_enum = stringEnumMap;

      buffer = map_test_pb3.encode(mapObject)!;
      res = map_test_pb3.decode(buffer)!;

      res.map_int32_int32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_int32_int32.get(key));
      });
      res.map_int64_int64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_int64_int64.get(key));
      });
      res.map_uint32_uint32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_uint32_uint32.get(key));
      });
      res.map_uint64_uint64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_uint64_uint64.get(key));
      });
      res.map_sint32_sint32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_sint32_sint32.get(key));
      });
      res.map_sint64_sint64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_sint64_sint64.get(key));
      });
      res.map_fixed32_fixed32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_fixed32_fixed32.get(key));
      });
      res.map_fixed64_fixed64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_fixed64_fixed64.get(key));
      });
      res.map_sfixed32_sfixed32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_sfixed32_sfixed32.get(key));
      });
      res.map_sfixed64_sfixed64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_sfixed64_sfixed64.get(key));
      });
      res.map_bool_bool.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_bool_bool.get(key));
      });
      res.map_string_string.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_string_string.get(key));
      });
      res.map_string_float.forEach((value: ESObject, key: ESObject) => {
        expect(IsFloatEqual(value, mapObject.map_string_float.get(key)!)).assertEqual(true);
      });
      res.map_string_double.forEach((value: ESObject, key: ESObject) => {
        expect(IsDoubleEqual(value, mapObject.map_string_double.get(key)!)).assertEqual(true);
      });
      res.map_string_bytes.forEach((value: ESObject, key: ESObject) => {
        expect(Uint8ArrayToString(value)).assertEqual(Uint8ArrayToString(mapObject.map_string_bytes.get(key)!));
      });
      res.map_string_message.forEach((value: ESObject, key: ESObject) => {
        let obj: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner = mapObject.map_string_message.get(key)!;
        expect(value.content).assertEqual(obj.content);
      });
      res.map_string_enum.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(mapObject.map_string_enum.get(key));
      });
    });

    it('toObjectTest', 0, () => {
      let mapObject: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3 = new map_test_pb3();
      let object: Record<string, ESObject> = map_test_pb3.toObject(mapObject);
      expect(object['map_int32_int32'] !== undefined).assertEqual(true);
      expect(object['map_int64_int64'] !== undefined).assertEqual(true);
      expect(object['map_uint32_uint32'] !== undefined).assertEqual(true);
      expect(object['map_uint64_uint64'] !== undefined).assertEqual(true);
      expect(object['map_sint32_sint32'] !== undefined).assertEqual(true);
      expect(object['map_sint64_sint64'] !== undefined).assertEqual(true);
      expect(object['map_fixed32_fixed32'] !== undefined).assertEqual(true);
      expect(object['map_fixed64_fixed64'] !== undefined).assertEqual(true);
      expect(object['map_sfixed32_sfixed32'] !== undefined).assertEqual(true);
      expect(object['map_sfixed64_sfixed64'] !== undefined).assertEqual(true);
      expect(object['map_bool_bool'] !== undefined).assertEqual(true);
      expect(object['map_string_string'] !== undefined).assertEqual(true);
      expect(object['map_string_float'] !== undefined).assertEqual(true);
      expect(object['map_string_double'] !== undefined).assertEqual(true);
      expect(object['map_string_bytes'] !== undefined).assertEqual(true);
      expect(object['map_string_message'] !== undefined).assertEqual(true);
      expect(object['map_string_enum'] !== undefined).assertEqual(true);

      let int32int32Map: Map<number, number> = new Map();
      int32int32Map.set(123, 123);
      mapObject.map_int32_int32 = int32int32Map;
      let int64int64Map: Map<bigint, bigint> = new Map();
      int64int64Map.set(1234567890123456789012345678901234567890n, 1234567890123456789012345678901234567890n);
      mapObject.map_int64_int64 = int64int64Map;
      let uint32uint32Map: Map<number, number> = new Map();
      uint32uint32Map.set(123, 123);
      mapObject.map_uint32_uint32 = uint32uint32Map;
      let uint64uint64Map: Map<bigint, bigint> = new Map();
      uint64uint64Map.set(1234567890123456789012345678901234567890n, 1234567890123456789012345678901234567890n);
      mapObject.map_uint64_uint64 = uint64uint64Map;
      let sint32sint32Map: Map<number, number> = new Map();
      sint32sint32Map.set(-123, -123);
      mapObject.map_sint32_sint32 = sint32sint32Map;
      let sint64sint64Map: Map<bigint, bigint> = new Map();
      sint64sint64Map.set(-1234567890123456789012345678901234567890n, -1234567890123456789012345678901234567890n);
      mapObject.map_sint64_sint64 = sint64sint64Map;
      let fixed32fixed32Map: Map<number, number> = new Map();
      fixed32fixed32Map.set(123, 123);
      mapObject.map_fixed32_fixed32 = fixed32fixed32Map;
      let fixed64fixed64Map: Map<bigint, bigint> = new Map();
      fixed64fixed64Map.set(1234567890123456789012345678901234567890n, 1234567890123456789012345678901234567890n);
      mapObject.map_fixed64_fixed64 = fixed64fixed64Map;
      let sFixed32sFixed32Map: Map<number, number> = new Map();
      sFixed32sFixed32Map.set(-123, -123);
      mapObject.map_sfixed32_sfixed32 = sFixed32sFixed32Map;
      let sFixed64sFixed64Map: Map<bigint, bigint> = new Map();
      sFixed64sFixed64Map.set(-1234567890123456789012345678901234567890n, -1234567890123456789012345678901234567890n);
      mapObject.map_sfixed64_sfixed64 = sFixed64sFixed64Map;
      let boolBoolMap: Map<boolean, boolean> = new Map();
      boolBoolMap.set(false, true);
      mapObject.map_bool_bool = boolBoolMap;
      let stringStringMap: Map<string, string> = new Map();
      stringStringMap.set("abc", "def");
      mapObject.map_string_string = stringStringMap;
      let stringFloatMap: Map<string, number> = new Map();
      stringFloatMap.set("abc", 1.33);
      mapObject.map_string_float = stringFloatMap;
      let stringDoubleMap: Map<string, number> = new Map();
      stringDoubleMap.set("abc", 1.33333);
      mapObject.map_string_double = stringDoubleMap;
      let uint8Array = new Uint8Array([123, 201]);
      let stringBytesMap: Map<string, Uint8Array> = new Map();
      stringBytesMap.set("abc", uint8Array);
      mapObject.map_string_bytes = stringBytesMap;
      let innerObject: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner = new map_test_pb3_inner();
      innerObject.content = 'abc';
      let stringMessageMap: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner> = new Map();
      stringMessageMap.set('abc', innerObject);
      mapObject.map_string_message = stringMessageMap;
      let stringEnumMap: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum> = new Map();
      stringEnumMap.set("abc", ACTIVE);
      mapObject.map_string_enum = stringEnumMap;

      object = map_test_pb3.toObject(mapObject);
      let mapValue1: Map<number, number> = object['map_int32_int32'];
      expect(mapValue1 !== undefined).assertEqual(true);
      mapValue1.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(int32int32Map.get(key));
      });
      let mapValue2: Map<bigint, bigint> = object['map_int64_int64'];
      expect(mapValue2 !== undefined).assertEqual(true);
      mapValue2.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(int64int64Map.get(key));
      });
      let mapValue3: Map<number, number> = object['map_uint32_uint32'];
      expect(mapValue3 !== undefined).assertEqual(true);
      mapValue3.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(uint32uint32Map.get(key));
      });
      let mapValue4: Map<bigint, bigint> = object['map_uint64_uint64'];
      expect(mapValue4 !== undefined).assertEqual(true);
      mapValue4.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(uint64uint64Map.get(key));
      });
      let mapValue5: Map<number, number> = object['map_sint32_sint32'];
      expect(mapValue5 !== undefined).assertEqual(true);
      mapValue5.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(sint32sint32Map.get(key));
      });
      let mapValue6: Map<bigint, bigint> = object['map_sint64_sint64'];
      expect(mapValue6 !== undefined).assertEqual(true);
      mapValue6.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(sint64sint64Map.get(key));
      });
      let mapValue7: Map<number, number> = object['map_fixed32_fixed32'];
      expect(mapValue7 !== undefined).assertEqual(true);
      mapValue7.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(fixed32fixed32Map.get(key));
      });
      let mapValue8: Map<bigint, bigint> = object['map_fixed64_fixed64'];
      expect(mapValue8 !== undefined).assertEqual(true);
      mapValue8.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(fixed64fixed64Map.get(key));
      });
      let mapValue9: Map<number, number> = object['map_sfixed32_sfixed32'];
      expect(mapValue9 !== undefined).assertEqual(true);
      mapValue9.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(sFixed32sFixed32Map.get(key));
      });
      let mapValue10: Map<bigint, bigint> = object['map_sfixed64_sfixed64'];
      expect(mapValue10 !== undefined).assertEqual(true);
      mapValue10.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(sFixed64sFixed64Map.get(key));
      });
      let mapValue11: Map<boolean, boolean> = object['map_bool_bool'];
      expect(mapValue11 !== undefined).assertEqual(true);
      mapValue11.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(boolBoolMap.get(key));
      });
      let mapValue12: Map<string, string> = object['map_string_string'];
      expect(mapValue12 !== undefined).assertEqual(true);
      mapValue12.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringStringMap.get(key));
      });
      let mapValue13: Map<string, number> = object['map_string_float'];
      expect(mapValue13 !== undefined).assertEqual(true);
      mapValue13.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringFloatMap.get(key));
      });
      let mapValue14: Map<string, number> = object['map_string_double'];
      expect(mapValue14 !== undefined).assertEqual(true);
      mapValue14.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringDoubleMap.get(key));
      });
      let mapValue15: Map<string, Uint8Array> = object['map_string_bytes'];
      expect(mapValue15 !== undefined).assertEqual(true);
      mapValue15.forEach((value: ESObject, key: ESObject) => {
        expect(Uint8ArrayToString(value)).assertEqual(Uint8ArrayToString(stringBytesMap.get(key)!));
      });
      let mapValue16: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner> = object['map_string_message'];
      expect(mapValue16 !== undefined).assertEqual(true);
      mapValue16.forEach((value: ESObject, key: ESObject) => {
        let obj: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner = stringMessageMap.get(key)!;
        expect(value.content).assertEqual(obj.content);
      });
      let mapValue17: Map<string, number> = object['map_string_enum'];
      expect(mapValue17 !== undefined).assertEqual(true);
      mapValue17.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringEnumMap.get(key));
      });
    });

    it('fromObjectTest', 0, () => {
      let mapObject: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3 = new map_test_pb3();
      let object: Record<string, ESObject> = map_test_pb3.toObject(mapObject);

      let mapObject1: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3 = map_test_pb3.fromObject(object);
      expect(mapObject1.map_int32_int32 !== undefined).assertEqual(true);
      expect(mapObject1.map_int64_int64 !== undefined).assertEqual(true);
      expect(mapObject1.map_bool_bool !== undefined).assertEqual(true);
      expect(mapObject1.map_string_string !== undefined).assertEqual(true);
      expect(mapObject1.map_string_float !== undefined).assertEqual(true);
      expect(mapObject1.map_string_double !== undefined).assertEqual(true);
      expect(mapObject1.map_string_bytes !== undefined).assertEqual(true);
      expect(mapObject1.map_string_message !== undefined).assertEqual(true);
      expect(mapObject1.map_string_enum !== undefined).assertEqual(true);

      let int32int32Map: Map<number, number> = new Map();
      int32int32Map.set(123, 123);
      object['map_int32_int32'] = int32int32Map;
      let int64int64Map: Map<bigint, bigint> = new Map();
      int64int64Map.set(1234567890123456789012345678901234567890n, 1234567890123456789012345678901234567890n);
      object['map_int64_int64'] = int64int64Map;
      let boolBoolMap: Map<boolean, boolean> = new Map();
      boolBoolMap.set(false, true);
      object['map_bool_bool'] = boolBoolMap;
      let stringStringMap: Map<string, string> = new Map();
      stringStringMap.set("abc", "def");
      object['map_string_string'] = stringStringMap;
      let stringFloatMap: Map<string, number> = new Map();
      stringFloatMap.set("abc", 1.33);
      object['map_string_float'] = stringFloatMap;
      let stringDoubleMap: Map<string, number> = new Map();
      stringDoubleMap.set("abc", 1.33333);
      object['map_string_double'] = stringDoubleMap;
      let uint8Array = new Uint8Array([123, 201]);
      let stringBytesMap: Map<string, Uint8Array> = new Map();
      stringBytesMap.set("abc", uint8Array);
      object['map_string_bytes'] = stringBytesMap;
      let innerObject: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner = new map_test_pb3_inner();
      innerObject.content = 'abc';
      let stringMessageMap: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner> = new Map();
      stringMessageMap.set('abc', innerObject);
      object['map_string_message'] = stringMessageMap;
      let stringEnumMap: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum> = new Map();
      stringEnumMap.set("abc", ACTIVE);
      object['map_string_enum'] = stringEnumMap;

      mapObject1 = map_test_pb3.fromObject(object);
      expect(mapObject1.map_int32_int32 !== undefined).assertEqual(true);
      mapObject1.map_int32_int32.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(int32int32Map.get(key)!);
      });
      expect(mapObject1.map_int64_int64 !== undefined).assertEqual(true);
      mapObject1.map_int64_int64.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(int64int64Map.get(key)!);
      });
      expect(mapObject1.map_bool_bool !== undefined).assertEqual(true);
      mapObject1.map_bool_bool.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(boolBoolMap.get(key)!);
      });
      expect(mapObject1.map_string_string !== undefined).assertEqual(true);
      mapObject1.map_string_string.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringStringMap.get(key)!);
      });
      expect(mapObject1.map_string_float !== undefined).assertEqual(true);
      mapObject1.map_string_float.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringFloatMap.get(key)!);
      });
      expect(mapObject1.map_string_double !== undefined).assertEqual(true);
      mapObject1.map_string_double.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringDoubleMap.get(key)!);
      });
      expect(mapObject1.map_string_bytes !== undefined).assertEqual(true);
      mapObject1.map_string_bytes.forEach((value: ESObject, key: ESObject) => {
        expect(Uint8ArrayToString(value)).assertEqual(Uint8ArrayToString(stringBytesMap.get(key)!));
      });
      expect(mapObject1.map_string_message !== undefined).assertEqual(true);
      mapObject1.map_string_message.forEach((value: ESObject, key: ESObject) => {
        let obj: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner = stringMessageMap.get(key)!;
        expect(value.content).assertEqual(obj.content);
      });
      expect(mapObject1.map_string_enum !== undefined).assertEqual(true);
      mapObject1.map_string_enum.forEach((value: ESObject, key: ESObject) => {
        expect(value).assertEqual(stringEnumMap.get(key)!);
      });

      let errObject: Record<string, ESObject>;
      let fieldName: string = '';

      errObject = {};
      fieldName = 'map_int32_int32';
      errObject[fieldName] = '123';
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      }
      let errorInt32Int32Map1: Map<string, number> = new Map();
      errorInt32Int32Map1.set('abc', 123);
      errObject[fieldName] = errorInt32Int32Map1;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map key number expected');
      }
      let errorInt32Int32Map2: Map<number, string> = new Map();
      errorInt32Int32Map2.set(123, 'abc');
      errObject[fieldName] = errorInt32Int32Map2;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map value number expected');
      }

      errObject = {};
      fieldName = 'map_int64_int64';
      errObject[fieldName] = '123';
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      }
      let errorInt64Int64Map1: Map<string, bigint> = new Map();
      errorInt64Int64Map1.set('abc', 123n);
      errObject[fieldName] = errorInt64Int64Map1;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map key number or bigint expected');
      }
      let errorInt64Int64Map2: Map<bigint, string> = new Map();
      errorInt64Int64Map2.set(123n, 'abc');
      errObject[fieldName] = errorInt64Int64Map2;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map value number or bigint expected');
      }

      errObject = {};
      fieldName = 'map_bool_bool';
      errObject[fieldName] = '123';
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      }
      let errorBoolBoolMap1: Map<string, boolean> = new Map();
      errorBoolBoolMap1.set('abc', true);
      errObject[fieldName] = errorBoolBoolMap1;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map key boolean expected');
      }
      let errorBoolBoolMap2: Map<boolean, string> = new Map();
      errorBoolBoolMap2.set(false, 'abc');
      errObject[fieldName] = errorBoolBoolMap2;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map value boolean expected');
      }

      errObject = {};
      fieldName = 'map_string_string';
      errObject[fieldName] = 123;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      }
      let errorStringStringMap1: Map<number, string> = new Map();
      errorStringStringMap1.set(123, 'abc');
      errObject[fieldName] = errorStringStringMap1;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      }
      let errorStringStringMap2: Map<string, number> = new Map();
      errorStringStringMap2.set('abc', 123);
      errObject[fieldName] = errorStringStringMap2;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map value string expected');
      }

      errObject = {};
      fieldName = 'map_string_float';
      errObject[fieldName] = 123;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      }
      let errorStringFloatMap1: Map<bigint, string> = new Map();
      errorStringFloatMap1.set(123n, 'abc');
      errObject[fieldName] = errorStringFloatMap1;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      }
      let errorStringFloatMap2: Map<string, bigint> = new Map();
      errorStringFloatMap2.set('abc', 123n);
      errObject[fieldName] = errorStringFloatMap2;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map value number expected');
      }

      errObject = {};
      fieldName = 'map_string_double';
      errObject[fieldName] = 123;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      }
      let errorStringDoubleMap1: Map<bigint, string> = new Map();
      errorStringDoubleMap1.set(123n, 'abc');
      errObject[fieldName] = errorStringDoubleMap1;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      }
      let errorStringDoubleMap2: Map<string, bigint> = new Map();
      errorStringDoubleMap2.set('abc', 123n);
      errObject[fieldName] = errorStringDoubleMap2;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map value number expected');
      }

      errObject = {};
      fieldName = 'map_string_bytes';
      errObject[fieldName] = 123;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      }
      let errorStringBytesMap1: Map<number, string> = new Map();
      errorStringBytesMap1.set(123, 'abc');
      errObject[fieldName] = errorStringBytesMap1;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      }
      let errorStringBytesMap2: Map<string, number> = new Map();
      errorStringBytesMap2.set('abc', 123);
      errObject[fieldName] = errorStringBytesMap2;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map value Uint8Array expected');
      }

      errObject = {};
      fieldName = 'map_string_enum';
      errObject[fieldName] = 123;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      }
      let errorStringEnumMap1: Map<defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum, string> = new Map();
      errorStringEnumMap1.set(123, 'abc');
      errObject[fieldName] = errorStringEnumMap1;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      }
      let errorStringEnumMap2: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum> = new Map();
      errorStringEnumMap2.set('abc', 123);
      errObject[fieldName] = errorStringEnumMap2;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map value valid enum code expected');
      }

      errObject = {};
      fieldName = 'map_string_message';
      errObject[fieldName] = 123;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      }
      let errorStringMessageMap1: Map<number, string> = new Map();
      errorStringMessageMap1.set(123, 'abc');
      errObject[fieldName] = errorStringMessageMap1;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      }
      let errorStringMessageMap2: Map<string, number> = new Map();
      errorStringMessageMap2.set('abc', 123);
      errObject[fieldName] = errorStringMessageMap2;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3.' + fieldName + ': map value object expected');
      }
      let errorMessage: Record<string, ESObject> = {};
      let innerFieldName = 'content';
      errorMessage[innerFieldName] = 123;
      let errorStringMessageMap3: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner> = new Map();
      errorStringMessageMap3.set('abc', errorMessage);
      errObject[fieldName] = errorStringMessageMap3;
      try {
        mapObject1 = map_test_pb3.fromObject(errObject);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('map_test_pb3_inner.' + innerFieldName + ': string expected');
      }
    });

    it('verifyTest', 0, () => {
      let mapObject: defaultPatternAndNoSendable_map_test_pb3.map_test_pb3 = new map_test_pb3();
      let res = map_test_pb3.verify(mapObject);
      expect(res).assertEqual(null);

      let plainObject = map_test_pb3.toObject(mapObject);
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual(null);

      let fieldName: string = '';

      plainObject = {};
      fieldName = 'map_int32_int32';
      plainObject[fieldName] = '123';
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      let errorInt32Int32Map1: Map<string, number> = new Map();
      errorInt32Int32Map1.set('abc', 123);
      plainObject[fieldName] = errorInt32Int32Map1;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map key number expected');
      let errorInt32Int32Map2: Map<number, string> = new Map();
      errorInt32Int32Map2.set(123, 'abc');
      plainObject[fieldName] = errorInt32Int32Map2;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map value number expected');

      plainObject = {};
      fieldName = 'map_int64_int64';
      plainObject[fieldName] = '123';
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      let errorInt64Int64Map1: Map<string, bigint> = new Map();
      errorInt64Int64Map1.set('abc', 123n);
      plainObject[fieldName] = errorInt64Int64Map1;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map key number or bigint expected');
      let errorInt64Int64Map2: Map<bigint, string> = new Map();
      errorInt64Int64Map2.set(123n, 'abc');
      plainObject[fieldName] = errorInt64Int64Map2;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map value number or bigint expected');

      plainObject = {};
      fieldName = 'map_bool_bool';
      plainObject[fieldName] = '123';
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      let errorBoolBoolMap1: Map<string, boolean> = new Map();
      errorBoolBoolMap1.set('abc', true);
      plainObject[fieldName] = errorBoolBoolMap1;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map key boolean expected');
      let errorBoolBoolMap2: Map<boolean, string> = new Map();
      errorBoolBoolMap2.set(false, 'abc');
      plainObject[fieldName] = errorBoolBoolMap2;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map value boolean expected');

      plainObject = {};
      fieldName = 'map_string_string';
      plainObject[fieldName] = '123';
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      let errorStringStringMap1: Map<number, string> = new Map();
      errorStringStringMap1.set(123, 'abc');
      plainObject[fieldName] = errorStringStringMap1;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      let errorStringStringMap2: Map<string, number> = new Map();
      errorStringStringMap2.set('abc', 123);
      plainObject[fieldName] = errorStringStringMap2;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map value string expected');

      plainObject = {};
      fieldName = 'map_string_float';
      plainObject[fieldName] = '123';
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      let errorStringFloatMap1: Map<bigint, string> = new Map();
      errorStringFloatMap1.set(123n, 'abc');
      plainObject[fieldName] = errorStringFloatMap1;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      let errorStringFloatMap2: Map<string, bigint> = new Map();
      errorStringFloatMap2.set('abc', 123n);
      plainObject[fieldName] = errorStringFloatMap2;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map value number expected');

      plainObject = {};
      fieldName = 'map_string_double';
      plainObject[fieldName] = '123';
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      let errorStringDoubleMap1: Map<bigint, string> = new Map();
      errorStringDoubleMap1.set(123n, 'abc');
      plainObject[fieldName] = errorStringDoubleMap1;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      let errorStringDoubleMap2: Map<string, bigint> = new Map();
      errorStringDoubleMap2.set('abc', 123n);
      plainObject[fieldName] = errorStringDoubleMap2;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map value number expected');

      plainObject = {};
      fieldName = 'map_string_bytes';
      plainObject[fieldName] = '123';
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      let errorStringBytesMap1: Map<number, string> = new Map();
      errorStringBytesMap1.set(123, 'abc');
      plainObject[fieldName] = errorStringBytesMap1;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      let errorStringBytesMap2: Map<string, number> = new Map();
      errorStringBytesMap2.set('abc', 123);
      plainObject[fieldName] = errorStringBytesMap2;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map value Uint8Array expected');

      plainObject = {};
      fieldName = 'map_string_enum';
      plainObject[fieldName] = '123';
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      let errorStringEnumMap1: Map<defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum, string> = new Map();
      errorStringEnumMap1.set(123, 'abc');
      plainObject[fieldName] = errorStringEnumMap1;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      let errorStringEnumMap2: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_enum> = new Map();
      errorStringEnumMap2.set('abc', 123);
      plainObject[fieldName] = errorStringEnumMap2;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map value valid enum code expected');

      plainObject = {};
      fieldName = 'map_string_message';
      plainObject[fieldName] = 123;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': Map expected');
      let errorStringMessageMap1: Map<number, string> = new Map();
      errorStringMessageMap1.set(123, 'abc');
      plainObject[fieldName] = errorStringMessageMap1;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map key string expected');
      let errorStringMessageMap2: Map<string, number> = new Map();
      errorStringMessageMap2.set('abc', 123);
      plainObject[fieldName] = errorStringMessageMap2;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.' + fieldName + ': map value object expected');
      let errorMessage: Record<string, ESObject> = {};
      let innerFieldName = 'content';
      errorMessage[innerFieldName] = 123;
      let errorStringMessageMap3: Map<string, defaultPatternAndNoSendable_map_test_pb3.map_test_pb3_inner> = new Map();
      errorStringMessageMap3.set('abc', errorMessage);
      plainObject[fieldName] = errorStringMessageMap3;
      res = map_test_pb3.verify(plainObject);
      expect(res).assertEqual('map_test_pb3.map_test_pb3_inner.' + innerFieldName + ': string expected');
    });
  });
}