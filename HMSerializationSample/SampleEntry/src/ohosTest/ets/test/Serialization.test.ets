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

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect, TestType } from '@ohos/hypium';
import { parse, parseInc, parseIncAsync, stringify } from '@hadss/hmserialization-json';
import buffer from '@ohos.buffer';
import { loadDataToArrayBuffer, loadDataToString } from '../utils/DataLoaderUtil';

function loadErrorData(): ArrayBuffer {
  const buf = buffer.from('{"a":}', 'utf-8');
  return buf.buffer;
}

function convertStringToArrayBuffer(str: string): ArrayBuffer {
  const buf = buffer.from(str, 'utf8');
  return buf.buffer;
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

      let nullV = null;
      res = stringify(nullV);
      expect(res).assertEqual('null');
      res = parse(res);
      expect(typeof res).assertEqual('object');

      let undefinedV = undefined;
      res = stringify(undefinedV);
      expect(res).assertEqual('null');
      res = parse(res);
      expect(typeof res).assertEqual('object');

      let intV = 1;
      res = stringify(intV);
      expect(res).assertEqual('1');
      res = parse(res);
      expect(typeof res).assertEqual('bigint');

      let doubleV = 1.1;
      res = stringify(doubleV);
      expect(res).assertEqual('1.1');
      res = parse(res);
      expect(typeof res).assertEqual('number');

      let bigintV = BigInt('1');
      res = stringify(bigintV);
      expect(res).assertEqual('1');
      res = parse(res);
      expect(typeof res).assertEqual('bigint');

      let stringV = 'aaa';
      res = stringify(stringV);
      expect(res).assertEqual('"aaa"');
      res = parse(res);
      expect(typeof res).assertEqual('string');

      let booleanV = false;
      res = stringify(booleanV);
      expect(res).assertEqual('false');
      res = parse(res);
      expect(typeof res).assertEqual('boolean');

      let arrayV: Array<string> = ['a', 'b', 'c'];
      res = stringify(arrayV);
      expect(res).assertEqual('["a","b","c"]');
      res = parse(res);
      expect(typeof res).assertEqual('object');

      class Person {
        name: string = '';
        age: number = 0;
      };
      let objectV: object = { 'name': 'kennen', 'age': 25 } as Person;
      res = stringify(objectV);
      expect(res).assertEqual('{"name":"kennen","age":25}');
      res = parse(res);
      expect(typeof res).assertEqual('object');
    });

    /**
     * 测试：数值类型序列化测试
     */
    it('NumberAndBigintStringifyTest', TestType.FUNCTION, () => {
      let res: string;

      let n1: number = 0.0;
      res = stringify(n1);
      expect(res).assertEqual('0');

      let n2: number = 0;
      res = stringify(n2);
      expect(res).assertEqual('0');

      let n3: number = 0.1;
      res = stringify(n3);
      expect(res).assertEqual('0.1');

      // -9007199254740992~9007199254740992(-2^53~2^53)
      let n4: number = -9007199254740992;
      res = stringify(n4);
      expect(res).assertEqual('-9007199254740992');

      let n5: number = -9007199254740992 - 1;
      res = stringify(n5);
      expect(res).assertEqual('-9007199254740992');

      let n6: number = 9007199254740992;
      res = stringify(n6);
      expect(res).assertEqual('9007199254740992');

      let n7: number = 9007199254740992 + 1;
      res = stringify(n7);
      expect(res).assertEqual('9007199254740992');

      let n8: bigint = -12345678901234567890123456789012345678901234567890123456789012345678901234567890n;
      res = stringify(n8);
      expect(res).assertEqual('"-12345678901234567890123456789012345678901234567890123456789012345678901234567890"');

      let n9: bigint = 12345678901234567890123456789012345678901234567890123456789012345678901234567890n;
      res = stringify(n9);
      expect(res).assertEqual('"12345678901234567890123456789012345678901234567890123456789012345678901234567890"');

      let n10: number = NaN;
      res = stringify(n10);
      expect(res).assertEqual('NaN');

      let n11: number = Infinity;
      res = stringify(n11);
      expect(res).assertEqual('Infinity');

      let n12: number = -Infinity;
      res = stringify(n12);
      expect(res).assertEqual('-Infinity');

      let n13: number = -0;
      res = stringify(n13);
      expect(res).assertEqual('0');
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
      expect(res).assertEqual(0n);

      let str3: string = '0.1';
      res = parse(str3);
      expect(res).assertEqual(0.1);

      // -9007199254740992~9007199254740992(-2^53~2^53)
      let str4: string = '-9007199254740992';
      res = parse(str4);
      expect(res).assertEqual(-9007199254740992n);

      let str5: string = '-9007199254740993';
      res = parse(str5);
      expect(res).assertEqual(-9007199254740993n);

      let str6: string = '9007199254740992';
      res = parse(str6);
      expect(res).assertEqual(9007199254740992n);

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
      const INTEGER_STRING_OBJECT_KEY_PREFIX = '\u{1F005}';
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
      const INTEGER_STRING_OBJECT_KEY_PREFIX = '\u{1F005}';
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

      // 序列化：value中允许存在换行符\n
      class Person {
        name: string = '';
      };
      let object1: object = { name: 'kennen\n' } as Person;
      res = stringify(object1);
      expect(res).assertEqual("{\"name\":\"kennen\\n\"}");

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
      expect(res['v0003']).assertEqual(2108488986n);
      expect(res['v0004']).assertEqual("Sayings of the Century");
      expect(res['v0005']).assertEqual(1033923723001n);
      expect(res['v0006']).assertEqual(112233445566778899n);
      expect(res['v0007']).assertEqual(112233445566778898n);
      expect(res['v0008'])
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id1");
      expect(res['v0009']).assertEqual("2001-07-02 01:02:03");
      expect(res['v0010']).assertEqual(420910.192);
      expect(res['v0011']).assertEqual(0.10522);
      expect(res['v0012']).assertEqual(2108488983n);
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
      expect(res['v0003']).assertEqual(2108488986n);
      expect(res['v0004']).assertEqual("Sayings of the Century");
      expect(res['v0005']).assertEqual(1033923723001n);
      expect(res['v0006']).assertEqual(112233445566778899n);
      expect(res['v0007']).assertEqual(112233445566778898n);
      expect(res['v0008'])
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id1");
      expect(res['v0009']).assertEqual("2001-07-02 01:02:03");
      expect(res['v0010']).assertEqual(420910.192);
      expect(res['v0011']).assertEqual(0.10522);
      expect(res['v0012']).assertEqual(2108488983n);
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
      // 目标测试数据：成功
      let json = loadDataToString('twitter.json');
      let res: ESObject = parse(json);
      let str = stringify(res['statuses'][1]);

      // 混合类型数组：成功
      let arrayWithMultiType: ESObject = {
        data: [11111111111111111111111111111111111111111111111111111111n, "text", undefined]
      };
      str = stringify(arrayWithMultiType);
      expect(str).assertEqual('{"data":["11111111111111111111111111111111111111111111111111111111","text",null]}');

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
      expect(res['retweet_count']).assertEqual(4n);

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
      expect(arrIndicesObj[0]).assertEqual(3n);
      expect(arrIndicesObj[1]).assertEqual(19n);

      expect(arrEntityValueObj["screen_name"]).assertEqual('PostGradProblem');
      expect(arrEntityValueObj["id"]).assertEqual(271572434n);
      expect(arrEntityValueObj["price"]).assertEqual(5.5);
    });
  });
}