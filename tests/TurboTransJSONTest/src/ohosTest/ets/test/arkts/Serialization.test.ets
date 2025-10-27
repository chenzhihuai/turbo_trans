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
import {
  parse,
  parseInc,
  parseIncAsync,
  parseIncWithOptions,
  parseWithOptions,
  stringify,
  stringifyToBuffer,
  stringifyToBufferWithOptions,
  stringifyWithOptions,
  setCrossThreadObject,
  getCrossThreadObject
} from '@hadss/turbo-trans-json/src/main/ets/napi/Index';
import buffer from '@ohos.buffer';
import util from '@ohos.util';
import { InternalConstants } from '@hadss/turbo-trans-core';
import { loadDataToArrayBuffer, loadDataToString } from '../../utils/DataLoaderUtil';
import taskpool from '@ohos.taskpool';

function loadErrorData(): ArrayBuffer {
  const buf = buffer.from('{"a":}', 'utf-8');
  return buf.buffer;
}

function convertStringToArrayBuffer(str: string): ArrayBuffer {
  const buf = buffer.from(str, 'utf8');
  return buf.buffer;
}

function convertArrayBufferToString(buffer: ArrayBuffer): string {
  let decoder = util.TextDecoder.create('utf-8');
  return decoder.decodeToString(new Uint8Array(buffer));
}

@Concurrent
export function testCrossThreadObject(category: string, key: string): string {
  let crossThreadObject: ESObject = getCrossThreadObject(category, key);
  return crossThreadObject;
}

export default function SerializationTest() {
  describe('SerializationTest', () => {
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

    /**
     * 测试：不同类型数据序列化和反序列化
     */
    it('TypeTest', TestType.FUNCTION, () => {
      let res: string;
      let buffer: ArrayBuffer;

      let nullV = null;
      res = stringify(nullV);
      expect(res).assertEqual('null');
      buffer = stringifyToBuffer(nullV);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
      res = parse(res);
      expect(typeof res).assertEqual('object');

      let undefinedV = undefined;
      res = stringify(undefinedV);
      expect(res).assertEqual('null');
      buffer = stringifyToBuffer(undefinedV);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
      res = parse(res);
      expect(typeof res).assertEqual('object');

      let intV = 1;
      res = stringify(intV);
      expect(res).assertEqual('1');
      buffer = stringifyToBuffer(intV);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
      res = parse(res);
      expect(typeof res).assertEqual('number');

      let doubleV = 1.1;
      res = stringify(doubleV);
      expect(res).assertEqual('1.1');
      buffer = stringifyToBuffer(doubleV);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
      res = parse(res);
      expect(typeof res).assertEqual('number');

      let bigintV = BigInt('1');
      res = stringify(bigintV);
      expect(res).assertEqual('1');
      buffer = stringifyToBuffer(bigintV);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
      res = parse(res);
      expect(typeof res).assertEqual('number');

      let stringV = 'aaa';
      res = stringify(stringV);
      expect(res).assertEqual('"aaa"');
      buffer = stringifyToBuffer(stringV);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
      res = parse(res);
      expect(typeof res).assertEqual('string');

      let booleanV = false;
      res = stringify(booleanV);
      expect(res).assertEqual('false');
      buffer = stringifyToBuffer(booleanV);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
      res = parse(res);
      expect(typeof res).assertEqual('boolean');

      let arrayV: Array<string> = ['a', 'b', 'c'];
      res = stringify(arrayV);
      expect(res).assertEqual('["a","b","c"]');
      buffer = stringifyToBuffer(arrayV);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
      res = parse(res);
      expect(typeof res).assertEqual('object');

      class Person {
        name: string = '';
        age: number = 0;
      };
      let objectV: object = { 'name': 'kennen', 'age': 25 } as Person;
      res = stringify(objectV);
      expect(res).assertEqual('{"name":"kennen","age":25}');
      buffer = stringifyToBuffer(objectV);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
      res = parse(res);
      expect(typeof res).assertEqual('object');
    });

    /**
     * 测试：数值类型序列化测试
     */
    it('NumberAndBigintStringifyTest', TestType.FUNCTION, () => {
      let res: string;
      let buffer: ArrayBuffer;

      let n1: number = 0.0;
      res = stringify(n1);
      expect(res).assertEqual('0');
      buffer = stringifyToBuffer(n1);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n2: number = 0;
      res = stringify(n2);
      expect(res).assertEqual('0');
      buffer = stringifyToBuffer(n2);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n3: number = 0.1;
      res = stringify(n3);
      expect(res).assertEqual('0.1');
      buffer = stringifyToBuffer(n3);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      // -9007199254740992~9007199254740992(-2^53~2^53)
      let n4: number = -9007199254740992;
      res = stringify(n4);
      expect(res).assertEqual('-9007199254740992');
      buffer = stringifyToBuffer(n4);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n5: number = -9007199254740992 - 1;
      res = stringify(n5);
      expect(res).assertEqual('-9007199254740992');
      buffer = stringifyToBuffer(n5);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n6: number = 9007199254740992;
      res = stringify(n6);
      expect(res).assertEqual('9007199254740992');
      buffer = stringifyToBuffer(n6);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n7: number = 9007199254740992 + 1;
      res = stringify(n7);
      expect(res).assertEqual('9007199254740992');
      buffer = stringifyToBuffer(n7);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n8: bigint = -12345678901234567890123456789012345678901234567890123456789012345678901234567890n;
      res = stringify(n8);
      expect(res).assertEqual('"-12345678901234567890123456789012345678901234567890123456789012345678901234567890"');
      buffer = stringifyToBuffer(n8);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n9: bigint = 12345678901234567890123456789012345678901234567890123456789012345678901234567890n;
      res = stringify(n9);
      expect(res).assertEqual('"12345678901234567890123456789012345678901234567890123456789012345678901234567890"');
      buffer = stringifyToBuffer(n9);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n10: number = NaN;
      res = stringify(n10);
      expect(res).assertEqual('NaN');
      buffer = stringifyToBuffer(n10);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n11: number = Infinity;
      res = stringify(n11);
      expect(res).assertEqual('Infinity');
      buffer = stringifyToBuffer(n11);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n12: number = -Infinity;
      res = stringify(n12);
      expect(res).assertEqual('-Infinity');
      buffer = stringifyToBuffer(n12);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      let n13: number = -0;
      res = stringify(n13);
      expect(res).assertEqual('0');
      buffer = stringifyToBuffer(n13);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
    });

    /**
     * 测试：数值类型反序列化测试
     */
    it('NumberAndBigintParseTest', TestType.FUNCTION, async () => {
      let res: number | bigint;

      let str1: string = '0.0';
      res = parse(str1);
      expect(res).assertEqual(0.0);

      let str2: string = '0';
      res = parse(str2);
      expect(res).assertEqual(0);

      let str3: string = '0.1';
      res = parse(str3);
      expect(res).assertEqual(0.1);

      // -9007199254740992~9007199254740992(-2^53~2^53)
      let str4: string = '-9007199254740992';
      res = parse(str4);
      expect(res).assertEqual(-9007199254740992);

      let str5: string = '-9007199254740993';
      res = parse(str5);
      expect(res).assertEqual(-9007199254740993n);

      let str6: string = '9007199254740992';
      res = parse(str6);
      expect(res).assertEqual(9007199254740992);

      let str7: string = '9007199254740993';
      res = parse(str7);
      expect(res).assertEqual(9007199254740993n);


      let str8: string = '-12345678901234567890123456789012345678901234567890123456789012345678901234567890';
      res = parse(str8);
      expect(res).assertEqual(-12345678901234567890123456789012345678901234567890123456789012345678901234567890n);

      let str9: string = '12345678901234567890123456789012345678901234567890123456789012345678901234567890';
      res = parse(str9);
      expect(res).assertEqual(12345678901234567890123456789012345678901234567890123456789012345678901234567890n);

      let str10 = 'NaN';
      res = parse(str10);
      expect(res.toString()).assertEqual('NaN');
      try {
        res = parseInc(convertStringToArrayBuffer(str10));
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('unexpected character, expected a valid root value. Error at: (line:1, column:1). First Error Character: NaN.');
      }
      try {
        res = await parseIncAsync(convertStringToArrayBuffer(str10));
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('unexpected character, expected a valid root value. Error at: (line:1, column:1). First Error Character: NaN.');
      }

      let str11 = 'Infinity';
      res = parse(str11);
      expect(res).assertEqual(Infinity);
      try {
        res = parseInc(convertStringToArrayBuffer(str11));
        expect(res).assertEqual(0);
      } catch (e) {
        expect(/^unexpected character, expected a valid root value\. Error at: \(line:1, column:1\)\. First Error Character:/
          .test(e.message)).assertTrue();
      }
      try {
        res = await parseIncAsync(convertStringToArrayBuffer(str11));
        expect(res).assertEqual(0);
      } catch (e) {
        expect(/^unexpected character, expected a valid root value\. Error at: \(line:1, column:1\)\. First Error Character:/
          .test(e.message)).assertTrue();
      }

      let str12 = '-Infinity';
      res = parse(str12);
      expect(res).assertEqual(-Infinity);
      try {
        res = parseInc(convertStringToArrayBuffer(str12));
        expect(res).assertEqual(0);
      } catch (e) {
        expect(/^no digit after sign\. Error at: \(line:1, column:2\)\. First Error Character:/
          .test(e.message)).assertTrue();
      }
      try {
        res = await parseIncAsync(convertStringToArrayBuffer(str12));
        expect(res).assertEqual(0);
      } catch (e) {
        expect(/^no digit after sign\. Error at: \(line:1, column:2\)\. First Error Character:/
          .test(e.message)).assertTrue();
      }
    });

    /**
     * 测试：key为非负整数时添加前缀
     */
    it('PrefixTest', TestType.FUNCTION, () => {
      const INTEGER_STRING_OBJECT_KEY_PREFIX = InternalConstants.NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX;
      let res: ESObject;

      let key1 = '{ "0": "abc" }';
      res = parse(key1);
      expect(Object.keys(res)[0]).assertEqual(INTEGER_STRING_OBJECT_KEY_PREFIX + '0');

      let key2 = '{ "0.0": "abc" }';
      res = parse(key2);
      expect(Object.keys(res)[0]).assertEqual('0.0');

      let key3 = '{ "-0": "abc" }';
      res = parse(key3);
      expect(Object.keys(res)[0]).assertEqual('-0');

      let key4 = '{ "-1": "abc" }';
      res = parse(key4);
      expect(Object.keys(res)[0]).assertEqual('-1');

      let key5 = '{ "1": "abc" }';
      res = parse(key5);
      expect(Object.keys(res)[0]).assertEqual(INTEGER_STRING_OBJECT_KEY_PREFIX + '1');
    });

    /**
     * 测试：object中key类型限制必须为字符串
     */
    it('ObjectKeyTest', TestType.FUNCTION, () => {
      const INTEGER_STRING_OBJECT_KEY_PREFIX = InternalConstants.NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX;
      let res: ESObject;

      let key1 = '{ "0": "abc" }';
      res = parse(key1);
      expect(Object.keys(res)[0]).assertEqual(INTEGER_STRING_OBJECT_KEY_PREFIX + '0');

      try {
        let key2 = '{ 0: "abc" }';
        res = parse(key2);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('unexpected character, expected a string key. Error at: (line:1, column:3). First Error Character: 0: "abc" }.');
      }

      try {
        let key3 = '{ 0.1: "abc" }';
        res = parse(key3);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('unexpected character, expected a string key. Error at: (line:1, column:3). First Error Character: 0.1: "abc" }.');
      }

      try {
        let key4 = '{ false: "abc" }';
        res = parse(key4);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('unexpected character, expected a string key. Error at: (line:1, column:3). First Error Character: false: "abc" }.');
      }

      try {
        let key5 = '{ abc: "abc" }';
        res = parse(key5);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('unexpected character, expected a string key. Error at: (line:1, column:3). First Error Character: abc: "abc" }.');
      }
    });

    /**
     * 测试：object中value特殊情况
     */
    it('ObjectValueTest', TestType.FUNCTION, () => {
      let res: ESObject;
      let buffer: ArrayBuffer;

      // 序列化：value中允许存在换行符\n
      class Person {
        name: string = '';
      };
      let object1: object = { name: 'kennen\n' } as Person;
      res = stringify(object1);
      expect(res).assertEqual("{\"name\":\"kennen\\n\"}");
      buffer = stringifyToBuffer(object1);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      // 反序列化：value中允许存在换行符\n
      let str1: string = "{\"name\":\"kennen\\n\"}";
      res = parse(str1);
      expect(res['name']).assertEqual('kennen\n');

      // 序列化：value允许为undefined，但会被转换为null
      class NameUndefined {
        name = undefined;
      };
      let object2: object = { name: undefined } as NameUndefined;
      res = stringify(object2);
      expect(res).assertEqual('{"name":null}');
      buffer = stringifyToBuffer(object2);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      // 反序列化：value不允许为undefined
      try {
        let str3: string = "{\"name\":undefined}";
        res = parse(str3);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('unexpected character, expected a JSON value. Error at: (line:1, column:9). First Error Character: undefined}.');
      }

      // 序列化：value允许为null
      class NameNull {
        name = null;
      };
      let object3: object = { name: null } as NameNull;
      res = stringify(object3);
      expect(res).assertEqual('{"name":null}');
      buffer = stringifyToBuffer(object3);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      // 反序列化：value允许为null
      let str4: string = "{\"name\":null}";
      res = parse(str4);
      expect(res['name']).assertEqual(null);
    });

    /**
     * 测试：parseInc
     */
    it('ParseIncTest', TestType.FUNCTION, () => {
      let json = loadDataToArrayBuffer('small.json');
      let res: ESObject = parseInc(json);
      expect(res['v0000']).assertEqual("2001-07-01 01:02:03");
      expect(res['v0001']).assertEqual(420910.191);
      expect(res['v0002']).assertEqual(0.1052);
      expect(res['v0003']).assertEqual(2108488986);
      expect(res['v0004']).assertEqual("Sayings of the Century");
      expect(res['v0005']).assertEqual(1033923723001);
      expect(res['v0006']).assertEqual(112233445566778899n);
      expect(res['v0007']).assertEqual(112233445566778898n);
      expect(res['v0008'])
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id1");
      expect(res['v0009']).assertEqual("2001-07-02 01:02:03");
      expect(res['v0010']).assertEqual(420910.192);
      expect(res['v0011']).assertEqual(0.10522);
      expect(res['v0012']).assertEqual(2108488983);
      expect(res['v0013']).assertEqual("Sayings of the Century");
      expect(res['v0014']).assertEqual(9007199254740995n);
      expect(res['v0015']).assertEqual(9007199254740996n);
      expect(res['v0016']).assertEqual(9007199254740997n);
      expect(res['v0017'])
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id2");
    });

    /**
     * 测试：parseIncAsync
     */
    it('parseIncAsync', TestType.FUNCTION, async () => {
      let json = loadDataToArrayBuffer('small.json');
      let res: ESObject = await parseIncAsync(json);
      expect(res['v0000']).assertEqual("2001-07-01 01:02:03");
      expect(res['v0001']).assertEqual(420910.191);
      expect(res['v0002']).assertEqual(0.1052);
      expect(res['v0003']).assertEqual(2108488986);
      expect(res['v0004']).assertEqual("Sayings of the Century");
      expect(res['v0005']).assertEqual(1033923723001);
      expect(res['v0006']).assertEqual(112233445566778899n);
      expect(res['v0007']).assertEqual(112233445566778898n);
      expect(res['v0008'])
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id1");
      expect(res['v0009']).assertEqual("2001-07-02 01:02:03");
      expect(res['v0010']).assertEqual(420910.192);
      expect(res['v0011']).assertEqual(0.10522);
      expect(res['v0012']).assertEqual(2108488983);
      expect(res['v0013']).assertEqual("Sayings of the Century");
      expect(res['v0014']).assertEqual(9007199254740995n);
      expect(res['v0015']).assertEqual(9007199254740996n);
      expect(res['v0016']).assertEqual(9007199254740997n);
      expect(res['v0017'])
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id2");
    });

    /**
     * 测试：parse异常
     */
    it('parseErrorTest', TestType.FUNCTION, () => {
      // json 数据不完整
      try {
        let res: ESObject = parse('{"a":}');
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual("unexpected character, expected a JSON value. Error at: (line:1, column:6). First Error Character: }.");
      }
    });

    /**
     * 测试：parseInc异常
     */
    it('parseIncErrorTest', TestType.FUNCTION, () => {
      let json = loadErrorData();
      // json 文件数据不完整
      try {
        let res: ESObject = parseInc(json);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual("unexpected character, expected a JSON value. Error at: (line:1, column:6). First Error Character: }.");
      }
    });

    /**
     * 测试：parseIncAsync异常
     */
    it('parseIncAsyncErrorTest', TestType.FUNCTION, async () => {
      let json = loadErrorData();
      // json 文件数据不完整
      try {
        let res: ESObject = await parseIncAsync(json);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual("unexpected character, expected a JSON value. Error at: (line:1, column:6). First Error Character: }.");
      }
    });

    /**
     * 测试：stringify异常测试
     */
    it('stringify', TestType.FUNCTION, async () => {
      let buffer: ArrayBuffer;

      // 目标测试数据：成功
      let json = loadDataToString('twitter.json');
      let res: ESObject = parse(json);
      let str = stringify(res['statuses'][1]);
      buffer = stringifyToBuffer(res['statuses'][1]);
      expect(convertArrayBufferToString(buffer)).assertEqual(str);

      // 混合类型数组：成功
      let arrayWithMultiType: ESObject = {
        data: [11111111111111111111111111111111111111111111111111111111n, "text", undefined]
      };
      str = stringify(arrayWithMultiType);
      expect(str).assertEqual('{"data":["11111111111111111111111111111111111111111111111111111111","text",null]}');
      buffer = stringifyToBuffer(arrayWithMultiType);
      expect(convertArrayBufferToString(buffer)).assertEqual(str);

      // 无效UTF-8字符串：抛异常
      let invalidUTF8Obj: ESObject = {
        name: '\uDC00\uD800'
      };
      try {
        str = stringify(invalidUTF8Obj);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('invalid utf-8 encoding in string');
      }
      try {
        buffer = stringifyToBuffer(invalidUTF8Obj);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('invalid utf-8 encoding in string');
      }
    });

    /**
     * 测试：完整json数据类型测试
     */
    it('twitter2FileTest', TestType.FUNCTION, async () => {
      let json = loadDataToArrayBuffer('twitter2.json');
      let res: ESObject = parseInc(json);
      expect(res['text'])
        .assertEqual("RT @PostGradProblem: In preparation for the NFL lockout, I will be spending twice as much time analyzing my fantasy baseball team during ...");
      expect(res['truncated']).assertTrue();
      expect(res['in_reply_to_user_id']).assertNull();
      expect(res['favorited']).assertFalse();
      expect(res['retweet_count']).assertEqual(4);

      let entityStr = stringify(res['entities']);
      expect(entityStr)
        .assertEqual('{"user_mentions":[{"indices":[3,19],"screen_name":"PostGradProblem","id_str":"271572434","name":"PostGradProblems","id":271572434,"price":5.5}],"urls":[],"hashtags":[]}');
      let entityObj: ESObject = parse(entityStr);
      let arrEntityObj: ESObject = entityObj['user_mentions'];
      let arrEntityValueObj: ESObject = arrEntityObj[0];
      let arrEntityValueStr = stringify(arrEntityValueObj);
      expect(arrEntityValueStr)
        .assertEqual('{"indices":[3,19],"screen_name":"PostGradProblem","id_str":"271572434","name":"PostGradProblems","id":271572434,"price":5.5}');

      let urlsStr = stringify(entityObj['urls']);
      expect(urlsStr).assertEqual('[]');

      let indicesStr = stringify(arrEntityValueObj['indices']);
      expect(indicesStr).assertEqual('[3,19]');
      let arrIndicesObj: ESObject = parse(indicesStr);
      expect(arrIndicesObj[0]).assertEqual(3);
      expect(arrIndicesObj[1]).assertEqual(19);

      expect(arrEntityValueObj["screen_name"]).assertEqual('PostGradProblem');
      expect(arrEntityValueObj["id"]).assertEqual(271572434);
      expect(arrEntityValueObj["price"]).assertEqual(5.5);
    });

    /**
     * 测试：stringify options 测试
     */
    it('stringifyOptionsTest', TestType.FUNCTION, async () => {
      class Person {
        age: number = 0;
        name: string = '';
      }

      let res: string = '';
      let buffer: ArrayBuffer;
      let obj: ESObject;

      /** Default option:
      - Write JSON minify.
      - Report error on inf or nan number.
      - Report error on invalid UTF-8 string.
      - Do not escape unicode or slash. */
      const YYJSON_WRITE_NOFLAG = 0;
      obj = { age: 25, name: 'kennen' } as Person;
      res = stringifyWithOptions(obj, YYJSON_WRITE_NOFLAG);
      expect(res).assertEqual('{"age":25,"name":"kennen"}');
      buffer = stringifyToBufferWithOptions(obj, YYJSON_WRITE_NOFLAG);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      /** Write JSON pretty with 4 space indent. */
      const YYJSON_WRITE_PRETTY = 1 << 0;
      obj = { age: 25, name: 'kennen' } as Person;
      res = stringifyWithOptions(obj, YYJSON_WRITE_PRETTY);
      expect(res).assertEqual('{\n' + '    "age": 25,\n' + '    "name": "kennen"\n}');
      buffer = stringifyToBufferWithOptions(obj, YYJSON_WRITE_PRETTY);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      /** Escape unicode as `uXXXX`, make the output ASCII only. */
      const YYJSON_WRITE_ESCAPE_UNICODE = 1 << 1;
      obj = { age: 25, name: InternalConstants.NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX } as Person;
      res = stringifyWithOptions(obj, YYJSON_WRITE_ESCAPE_UNICODE);
      expect(res).assertEqual('{"age":25,"name":"\u007F"}');
      buffer = stringifyToBufferWithOptions(obj, YYJSON_WRITE_ESCAPE_UNICODE);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      /** Escape '/' as '\/'. */
      const YYJSON_WRITE_ESCAPE_SLASHES = 1 << 2;
      obj = { age: 25, name: '/' } as Person;
      res = stringifyWithOptions(obj, YYJSON_WRITE_ESCAPE_SLASHES);
      expect(res).assertEqual('{"age":25,"name":"\\/"}');
      buffer = stringifyToBufferWithOptions(obj, YYJSON_WRITE_ESCAPE_SLASHES);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      /** Write inf and nan number as 'Infinity' and 'NaN' literal (non-standard). */
      const YYJSON_WRITE_ALLOW_INF_AND_NAN = 1 << 3;
      obj = { age: Infinity, name: 'kennen' } as Person;
      res = stringifyWithOptions(obj, YYJSON_WRITE_ALLOW_INF_AND_NAN);
      expect(res).assertEqual('{"age":Infinity,"name":"kennen"}');
      buffer = stringifyToBufferWithOptions(obj, YYJSON_WRITE_ALLOW_INF_AND_NAN);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      /** Write inf and nan number as null literal.
      This flag will override `YYJSON_WRITE_ALLOW_INF_AND_NAN` flag. */
      const YYJSON_WRITE_INF_AND_NAN_AS_NULL = 1 << 4;
      obj = { age: Infinity, name: 'kennen' } as Person;
      res = stringifyWithOptions(obj, YYJSON_WRITE_INF_AND_NAN_AS_NULL);
      expect(res).assertEqual('{"age":null,"name":"kennen"}');
      buffer = stringifyToBufferWithOptions(obj, YYJSON_WRITE_INF_AND_NAN_AS_NULL);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      /** Allow invalid unicode when encoding string values (non-standard).
      Invalid characters in string value will be copied byte by byte.
      If `YYJSON_WRITE_ESCAPE_UNICODE` flag is also set, invalid character will be
      escaped as `U+FFFD` (replacement character).
      This flag does not affect the performance of correctly encoded strings. */
      const YYJSON_WRITE_ALLOW_INVALID_UNICODE = 1 << 5;
      obj = { age: 25, name: InternalConstants.NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX } as Person;
      res = stringifyWithOptions(obj, YYJSON_WRITE_ALLOW_INVALID_UNICODE);
      expect(res).assertEqual(`{"age":25,"name":"${InternalConstants.NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX}"}`);
      buffer = stringifyToBufferWithOptions(obj, YYJSON_WRITE_ALLOW_INVALID_UNICODE);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      /** Write JSON pretty with 2 space indent.
      This flag will override `YYJSON_WRITE_PRETTY` flag. */
      const YYJSON_WRITE_PRETTY_TWO_SPACES = 1 << 6;
      obj = { age: 25, name: 'kennen' } as Person;
      res = stringifyWithOptions(obj, YYJSON_WRITE_PRETTY_TWO_SPACES);
      expect(res).assertEqual('{\n' + '  "age": 25,\n' + '  "name": "kennen"\n}');
      buffer = stringifyToBufferWithOptions(obj, YYJSON_WRITE_PRETTY_TWO_SPACES);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);

      /** Adds a newline character `\n` at the end of the JSON.
      This can be helpful for text editors or NDJSON. */
      const YYJSON_WRITE_NEWLINE_AT_END = 1 << 7;
      obj = { age: 25, name: 'kennen' } as Person;
      res = stringifyWithOptions(obj, YYJSON_WRITE_NEWLINE_AT_END);
      expect(res).assertEqual('{"age":25,"name":"kennen"}\n');
      buffer = stringifyToBufferWithOptions(obj, YYJSON_WRITE_NEWLINE_AT_END);
      expect(convertArrayBufferToString(buffer)).assertEqual(res);
    });

    /**
     * 测试：parse options 测试
     */
    it('parseOptionsTest', TestType.FUNCTION, async () => {
      let esObj: ESObject;
      let str: string = '';

      /** Default option (RFC 8259 compliant):
      - Read positive integer as uint64_t.
      - Read negative integer as int64_t.
      - Read floating-point number as double with round-to-nearest mode.
      - Read integer which cannot fit in uint64_t or int64_t as double.
      - Report error if double number is infinity.
      - Report error if string contains invalid UTF-8 character or BOM.
      - Report error on trailing commas, comments, inf and nan literals. */
      const YYJSON_READ_NOFLAG = 0;
      str = '{"age":25,"name":"kennen"}';
      esObj = parseWithOptions(str, YYJSON_READ_NOFLAG);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');

      /** Read the input data in-situ.
      This option allows the reader to modify and use input data to store string
      values, which can increase reading speed slightly.
      The caller should hold the input data before free the document.
      The input data must be padded by at least `YYJSON_PADDING_SIZE` bytes.
      For example: `[1,2]` should be `[1,2]\0\0\0\0`, input length should be 5. */
      const YYJSON_READ_INSITU = 1 << 0;
      str = '{"age":25,"name":"kennen"}';
      esObj = parseWithOptions(str, YYJSON_READ_INSITU);
      expect(str).assertEqual('{"age":25,"name":"kennen"}');

      /** Stop when done instead of issuing an error if there's additional content
      after a JSON document. This option may be used to parse small pieces of JSON
      in larger data, such as `NDJSON`. */
      const YYJSON_READ_STOP_WHEN_DONE = 1 << 1;
      str = '{"age":25,"name":"kennen"}..';
      esObj = parseWithOptions(str, YYJSON_READ_STOP_WHEN_DONE);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');

      /** Allow single trailing comma at the end of an object or array,
      such as `[1,2,3,]`, `{"a":1,"b":2,}` (non-standard). */
      const YYJSON_READ_ALLOW_TRAILING_COMMAS = 1 << 2;
      str = '{"age":25,"name":"kennen",}';
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_TRAILING_COMMAS);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');

      /** Allow C-style single-line and mult-line comments (non-standard). */
      const YYJSON_READ_ALLOW_COMMENTS = 1 << 3;
      str = '{"age":25,\n\/\/ comments\n"name":"kennen"}';
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_COMMENTS);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');

      /** Allow inf/nan number and literal, case-insensitive,
      such as 1e999, NaN, inf, -Infinity (non-standard). */
      const YYJSON_READ_ALLOW_INF_AND_NAN = 1 << 4;
      str = `{"age1":${'Infinity'},"age2":${'NaN'},"age3":${'inf'},"age4":${'-Infinity'}}`;
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_INF_AND_NAN);
      expect(esObj['age1']).assertEqual(Infinity);
      expect(esObj['age2'].toString()).assertEqual('NaN');
      expect(esObj['age3']).assertEqual(Infinity);
      expect(esObj['age4']).assertEqual(-Infinity);

      /** Read all numbers as raw strings (value with `YYJSON_TYPE_RAW` type),
      inf/nan literal is also read as raw with `ALLOW_INF_AND_NAN` flag. */
      const YYJSON_READ_NUMBER_AS_RAW = 1 << 5;
      str = '{"age":25,"name":"kennen"}';
      esObj = parseWithOptions(str, YYJSON_READ_NUMBER_AS_RAW);
      expect(esObj['age']).assertEqual(25n);
      expect(esObj['name']).assertEqual('kennen');

      /** Allow reading invalid unicode when parsing string values (non-standard).
      Invalid characters will be allowed to appear in the string values, but
      invalid escape sequences will still be reported as errors.
      This flag does not affect the performance of correctly encoded strings.

       @warning Strings in JSON values may contain incorrect encoding when this
       option is used, you need to handle these strings carefully to avoid security
       risks. */
      const YYJSON_READ_ALLOW_INVALID_UNICODE = 1 << 6;
      str = '{"age":25,"name":"\uD800XYZ"}';
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_INVALID_UNICODE);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('\uD800XYZ');

      /** Read big numbers as raw strings. These big numbers include integers that
      cannot be represented by `int64_t` and `uint64_t`, and floating-point
      numbers that cannot be represented by finite `double`.
      The flag will be overridden by `YYJSON_READ_NUMBER_AS_RAW` flag. */
      const YYJSON_READ_BIGNUM_AS_RAW = 1 << 7;
      const bigNumber = 12345678901234567890123456789012345678901234567890123456789012345678901234567890n;
      str = `{"age":${bigNumber},"name":"kennen"}`;
      esObj = parseWithOptions(str, YYJSON_READ_BIGNUM_AS_RAW);
      expect(esObj['age']).assertEqual(bigNumber);
      expect(esObj['name']).assertEqual('kennen');

      /** Allow UTF-8 BOM and skip it before parsing if any (non-standard). */
      const YYJSON_READ_ALLOW_BOM = 1 << 8;
      str = '\uFEFF' + '{"age":25,"name":"kennen"}';
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_BOM);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');

      /** Allow extended number formats (non-standard):
      - Hexadecimal numbers, such as `0x7B`.
      - Numbers with leading or trailing decimal point, such as `.123`, `123.`.
      - Numbers with a leading plus sign, such as `+123`. */
      const YYJSON_READ_ALLOW_EXT_NUMBER = 1 << 9;
      str = `{"age1":${'.123'},"age2":${'0x7B'},"age3":${'123.'},"age4":${'+123'}}`;
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_EXT_NUMBER);
      expect(esObj['age1']).assertEqual(0.123);
      expect(esObj['age2']).assertEqual(123);
      expect(esObj['age3']).assertEqual(123.0);
      expect(esObj['age4']).assertEqual(123);

      /** Allow extended escape sequences in strings (non-standard):
      - Additional escapes: `\a`, `\e`, `\v`, ``\'``, `\?`, `\0`.
      - Hex escapes: `\xNN`, such as `\x7B`.
      - Line continuation: backslash followed by line terminator sequences.
      - Unknown escape: if backslash is followed by an unsupported character,
      the backslash will be removed and the character will be kept as-is.
      However, `\1`-`\9` will still trigger an error. */
      const YYJSON_READ_ALLOW_EXT_ESCAPE = 1 << 10;
      str = '{"name":"A\\aB\\eC\\vD\\\'E\\?F\\0"}';
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_EXT_ESCAPE);
      expect(esObj['name']).assertEqual('ABCD\'E?F');

      /** Allow extended whitespace characters (non-standard):
      - Vertical tab `\v` and form feed `\f`.
      - Line separator `\u2028` and paragraph separator `\u2029`.
      - Non-breaking space `\xA0`.
      - Byte order mark: `\uFEFF`.
      - Other Unicode characters in the Zs (Separator, space) category. */
      const YYJSON_READ_ALLOW_EXT_WHITESPACE = 1 << 11;
      str = '{\v"age"\f:\v25,\f"name"\v:\f"kennen"\v}';
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_EXT_WHITESPACE);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');

      /** Allow strings enclosed in single quotes (non-standard), such as ``'ab'``. */
      const YYJSON_READ_ALLOW_SINGLE_QUOTED_STR = 1 << 12;
      str = '{\'age\':25,\'name\':"kennen"}';
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_SINGLE_QUOTED_STR);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');

      /** Allow object keys without quotes (non-standard), such as `{a:1,b:2}`.
      This extends the ECMAScript IdentifierName rule by allowing any
      non-whitespace character with code point above `U+007F`. */
      const YYJSON_READ_ALLOW_UNQUOTED_KEY = 1 << 13;
      str = '{age:25,name:"kennen"}';
      esObj = parseWithOptions(str, YYJSON_READ_ALLOW_UNQUOTED_KEY);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');
    });

    /**
     * 测试：parseInc options 测试，增量接口支持的 flag 更少，不支持以下 flag
     *  (1 << 2)  | /* YYJSON_READ_ALLOW_TRAILING_COMMAS
     *  (1 << 3)  | /* YYJSON_READ_ALLOW_COMMENTS
     *  (1 << 4)  | /* YYJSON_READ_ALLOW_INF_AND_NAN
     *  (1 << 6)  | /* YYJSON_READ_ALLOW_INVALID_UNICODE
     *  (1 << 8)  | /* YYJSON_READ_ALLOW_BOM
     *  (1 << 9)  | /* YYJSON_READ_ALLOW_EXT_NUMBER
     *  (1 << 10) | /* YYJSON_READ_ALLOW_EXT_ESCAPE
     *  (1 << 11) | /* YYJSON_READ_ALLOW_EXT_WHITESPACE
     *  (1 << 12) | /* YYJSON_READ_ALLOW_SINGLE_QUOTED_STR
     *  (1 << 13);  /* YYJSON_READ_ALLOW_UNQUOTED_KEY
     */
    it('parseIncOptionsTest', TestType.FUNCTION, async () => {
      let esObj: ESObject;
      let buffer: ArrayBuffer;

      const YYJSON_READ_NOFLAG = 0;
      buffer = convertStringToArrayBuffer('{"age":25,"name":"kennen"}');
      esObj = parseIncWithOptions(buffer, YYJSON_READ_NOFLAG);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');

      const YYJSON_READ_INSITU = 1 << 0;
      buffer = convertStringToArrayBuffer('{"age":25,"name":"kennen"}');
      esObj = parseIncWithOptions(buffer, YYJSON_READ_NOFLAG);
      expect(convertArrayBufferToString(buffer) === '{"age":25,"name":"kennen"}').assertEqual(true);
      esObj = parseIncWithOptions(buffer, YYJSON_READ_INSITU);
      expect(convertArrayBufferToString(buffer) === '{"age":25,"name":"kennen"}').assertEqual(false);

      const YYJSON_READ_STOP_WHEN_DONE = 1 << 1;
      buffer = convertStringToArrayBuffer('{"age":25,"name":"kennen"}..');
      esObj = parseIncWithOptions(buffer, YYJSON_READ_STOP_WHEN_DONE);
      expect(esObj['age']).assertEqual(25);
      expect(esObj['name']).assertEqual('kennen');

      const YYJSON_READ_NUMBER_AS_RAW = 1 << 5;
      buffer = convertStringToArrayBuffer('{"age":25,"name":"kennen"}');
      try {
        esObj = parseIncWithOptions(buffer, YYJSON_READ_NUMBER_AS_RAW);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('The error occurs when parsing a raw string that represents a number.');
      }

      const YYJSON_READ_BIGNUM_AS_RAW = 1 << 7;
      const bigNumber = 12345678901234567890123456789012345678901234567890123456789012345678901234567890n;
      buffer = convertStringToArrayBuffer(`{"age":${bigNumber},"name":"kennen"}`);
      try {
        esObj = parseIncWithOptions(buffer, YYJSON_READ_BIGNUM_AS_RAW);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('The error occurs when parsing a raw string that represents a number.');
      }
    });

    /**
     * test: cross thread object
     */
    it('CrossThreadObjectTest', TestType.FUNCTION, async () => {
      let category = 'category1';
      let key = 'key1';
      let wrongCategory = 'category2';
      let wrongKey = 'key2';

      let crossThreadObject: Record<string, ESObject> = {};
      crossThreadObject['abc'] = 'cross thread object';

      setCrossThreadObject(category, key, crossThreadObject);

      let res: ESObject;
      // single thread
      res = getCrossThreadObject(category, key);
      expect(res['abc']).assertEqual('cross thread object');

      try {
        res = getCrossThreadObject(category, wrongKey);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Cross thread object not found in the map. The category or key may not exist.');
      }

      try {
        res = getCrossThreadObject(wrongCategory, key);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Cross thread object not found in the map. The category or key may not exist.');
      }

      // multi thread
      res = await taskpool.execute(testCrossThreadObject, category, key);
      expect(res['abc']).assertEqual('cross thread object');

      try {
        res = await taskpool.execute(testCrossThreadObject, category, wrongKey);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('Error: Cross thread object not found in the map. The category or key may not exist.');
      }

      try {
        res = await taskpool.execute(testCrossThreadObject, wrongCategory, key);
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message)
          .assertEqual('Error: Cross thread object not found in the map. The category or key may not exist.');
      }
    });
  });
}