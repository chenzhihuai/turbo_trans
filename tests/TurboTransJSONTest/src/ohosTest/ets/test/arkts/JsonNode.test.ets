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
import { JsonNode, JsonNodeType, PrimitiveType, TJSON } from '@hadss/turbo-trans-json';
import { loadDataToArrayBuffer } from '../../utils/DataLoaderUtil';
import util from '@ohos.util';
import { loadSharedRawFileToArrayBuffer } from 'performancetestsharedstuff';
import { testDelegatorContext } from '../../utils/TestDelegatorContext';

function convertArrayBufferToString(buffer: ArrayBuffer): string {
  let decoder = util.TextDecoder.create('utf-8');
  return decoder.decodeToString(new Uint8Array(buffer));
}

export default function JsonNodeTest() {
  describe('JsonNodeTest', () => {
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
     * 测试：JsonObject API
     */
    it('JsonObject', TestType.FUNCTION, () => {
      let buffer: ArrayBuffer = loadSharedRawFileToArrayBuffer(testDelegatorContext, 'small.json');
      let rootNode: JsonNode = TJSON.toJsonNodeFromBuffer(buffer);
      const jsonObjectNode = rootNode.jsonObject();

      expect(jsonObjectNode.toString() !== undefined).assertEqual(true);

      expect(jsonObjectNode.exists() === true).assertEqual(true);

      expect(jsonObjectNode.jsonType() === JsonNodeType.JSON_OBJECT).assertEqual(true);

      try {
        jsonObjectNode.jsonPrimitive();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonObject.');
      }

      try {
        jsonObjectNode.jsonArray();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonObject.');
      }

      try {
        jsonObjectNode.jsonNull();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonObject.');
      }

      const keys = jsonObjectNode.keys();
      let firstKey: string = keys.next().value;
      const errorKey: string = 'xxxx1356xxxdaddadsaxxx';

      expect(firstKey !== undefined).assertEqual(true);

      expect(jsonObjectNode.has(firstKey) === true).assertEqual(true);

      expect(jsonObjectNode.has(errorKey) === false).assertEqual(true);

      expect(jsonObjectNode.at('/' + firstKey).toString() !== 'null').assertEqual(true);

      expect(jsonObjectNode.at(errorKey).toString() === 'null').assertEqual(true);

      expect(jsonObjectNode.get(firstKey)?.toString() !== 'null').assertEqual(true);

      expect(jsonObjectNode.get(errorKey)?.toString() === 'null').assertEqual(true);

      let valuesFlag = true;
      for (let value of jsonObjectNode.values()) {
        if (value === undefined) {
          valuesFlag = false;
          break;
        }
      }
      expect(valuesFlag).assertEqual(true);

      valuesFlag = true;
      for (let value of jsonObjectNode.entries()) {
        if (value[0] === undefined || value[1] === undefined) {
          valuesFlag = false;
          break;
        }
      }
      expect(valuesFlag).assertEqual(true);

      valuesFlag = true;
      jsonObjectNode.forEach((value: JsonNode, key: string) => {
        if (value === undefined || key === undefined) {
          valuesFlag = false;
        }
      });
      expect(valuesFlag).assertEqual(true);
    });

    /**
     * 测试：JsonArray API
     */
    it('JsonArray', TestType.FUNCTION, () => {
      let buffer: ArrayBuffer = loadSharedRawFileToArrayBuffer(testDelegatorContext, 'github_events.json');
      let rootNode: JsonNode = TJSON.toJsonNodeFromBuffer(buffer);
      const jsonArrayNode = rootNode.jsonArray();

      expect(jsonArrayNode.toString() !== undefined).assertEqual(true);

      expect(jsonArrayNode.exists() === true).assertEqual(true);

      expect(jsonArrayNode.jsonType() === JsonNodeType.JSON_ARRAY).assertEqual(true);

      try {
        jsonArrayNode.jsonPrimitive();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonArray.');
      }

      try {
        jsonArrayNode.jsonObject();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonArray.');
      }

      try {
        jsonArrayNode.jsonNull();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonArray.');
      }

      const elementCount = jsonArrayNode.getCapacity();

      expect(elementCount !== 0).assertEqual(true);

      expect(jsonArrayNode.get(0) !== null).assertEqual(true);

      expect(jsonArrayNode.get(elementCount)?.toString() === 'null').assertEqual(true);

      expect(jsonArrayNode.at('/[0]') !== null).assertEqual(true);

      expect(jsonArrayNode.at(`/[${elementCount}]`).toString() === 'null').assertEqual(true);

      let valuesFlag = true;
      for (let value of jsonArrayNode.values()) {
        if (value === undefined) {
          valuesFlag = false;
          break;
        }
      }
      expect(valuesFlag).assertEqual(true);

      valuesFlag = true;
      for (let value of jsonArrayNode.entries()) {
        if (value[0] === undefined || value[1] === undefined) {
          valuesFlag = false;
          break;
        }
      }
      expect(valuesFlag).assertEqual(true);

      valuesFlag = true;
      jsonArrayNode.forEach((value: JsonNode, index: number) => {
        if (value === undefined || index === undefined) {
          valuesFlag = false;
        }
      });
      expect(valuesFlag).assertEqual(true);
    });

    /**
     * 测试：JsonPrimitive API
     */
    it('JsonPrimitive', TestType.FUNCTION, () => {
      let rootNode: JsonNode = TJSON.toJsonNodeFromString('"this is a string"');
      const jsonPrimitiveNode = rootNode.jsonPrimitive();

      expect(jsonPrimitiveNode.toString() !== undefined).assertEqual(true);

      expect(jsonPrimitiveNode.exists() === true).assertEqual(true);

      expect(jsonPrimitiveNode.jsonType() === JsonNodeType.JSON_PRIMITIVE).assertEqual(true);

      try {
        jsonPrimitiveNode.jsonArray();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonPrimitive.');
      }

      try {
        jsonPrimitiveNode.jsonObject();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonPrimitive.');
      }

      try {
        jsonPrimitiveNode.jsonNull();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonPrimitive.');
      }

      const type = jsonPrimitiveNode.PrimitiveType();
      if (type === PrimitiveType.PRIMITIVE_STRING) {
        expect(typeof jsonPrimitiveNode.stringOrThrow() === 'string').assertEqual(true);
        expect(typeof jsonPrimitiveNode.string('defaultValue') === 'string').assertEqual(true);
        expect(typeof jsonPrimitiveNode.string(undefined) === 'string').assertEqual(true);
        expect(typeof jsonPrimitiveNode.string(null) === 'string').assertEqual(true);

        try {
          jsonPrimitiveNode.numberOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.number(0) === 0).assertEqual(true);
        expect(jsonPrimitiveNode.number(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.number(null) === null).assertEqual(true);

        try {
          jsonPrimitiveNode.bigintOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.bigint(0n) === 0n).assertEqual(true);
        expect(jsonPrimitiveNode.bigint(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.bigint(null) === null).assertEqual(true);

        try {
          jsonPrimitiveNode.booleanOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.boolean(false) === false).assertEqual(true);
        expect(jsonPrimitiveNode.boolean(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.boolean(null) === null).assertEqual(true);
      } else if (type === PrimitiveType.PRIMITIVE_NUMBER) {
        expect(typeof jsonPrimitiveNode.numberOrThrow() === 'number').assertEqual(true);
        expect(typeof jsonPrimitiveNode.number(0) === 'number').assertEqual(true);
        expect(typeof jsonPrimitiveNode.number(undefined) === 'number').assertEqual(true);
        expect(typeof jsonPrimitiveNode.number(null) === 'number').assertEqual(true);

        try {
          jsonPrimitiveNode.stringOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.string('defaultValue') === 'defaultValue').assertEqual(true);
        expect(jsonPrimitiveNode.string(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.string(null) === null).assertEqual(true);

        try {
          jsonPrimitiveNode.bigintOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.bigint(0n) === 0n).assertEqual(true);
        expect(jsonPrimitiveNode.bigint(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.bigint(null) === null).assertEqual(true);

        try {
          jsonPrimitiveNode.booleanOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.boolean(false) === false).assertEqual(true);
        expect(jsonPrimitiveNode.boolean(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.boolean(null) === null).assertEqual(true);
      } else if (type === PrimitiveType.PRIMITIVE_BIGINT) {
        expect(typeof jsonPrimitiveNode.bigintOrThrow() === 'bigint').assertEqual(true);
        expect(typeof jsonPrimitiveNode.bigint(0n) === 'bigint').assertEqual(true);
        expect(typeof jsonPrimitiveNode.bigint(undefined) === 'bigint').assertEqual(true);
        expect(typeof jsonPrimitiveNode.bigint(null) === 'bigint').assertEqual(true);

        try {
          jsonPrimitiveNode.stringOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.string('defaultValue') === 'defaultValue').assertEqual(true);
        expect(jsonPrimitiveNode.string(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.string(null) === null).assertEqual(true);

        try {
          jsonPrimitiveNode.numberOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.number(0) === 0).assertEqual(true);
        expect(jsonPrimitiveNode.number(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.number(null) === null).assertEqual(true);

        try {
          jsonPrimitiveNode.booleanOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.boolean(false) === false).assertEqual(true);
        expect(jsonPrimitiveNode.boolean(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.boolean(null) === null).assertEqual(true);
      } else {
        expect(typeof jsonPrimitiveNode.booleanOrThrow() === 'boolean').assertEqual(true);
        expect(typeof jsonPrimitiveNode.boolean(false) === 'boolean').assertEqual(true);
        expect(typeof jsonPrimitiveNode.boolean(undefined) === 'boolean').assertEqual(true);
        expect(typeof jsonPrimitiveNode.boolean(null) === 'boolean').assertEqual(true);

        try {
          jsonPrimitiveNode.stringOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.string('defaultValue') === 'defaultValue').assertEqual(true);
        expect(jsonPrimitiveNode.string(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.string(null) === null).assertEqual(true);

        try {
          jsonPrimitiveNode.numberOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.number(0) === 0).assertEqual(true);
        expect(jsonPrimitiveNode.number(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.number(null) === null).assertEqual(true);

        try {
          jsonPrimitiveNode.bigintOrThrow();
          expect(1).assertEqual(0);
        } catch (e) {
          expect(e.message).assertEqual('The method execution resulted in an unexpected return value: ' +
            'undefined or null.');
        }
        expect(jsonPrimitiveNode.bigint(0n) === 0n).assertEqual(true);
        expect(jsonPrimitiveNode.bigint(undefined) === undefined).assertEqual(true);
        expect(jsonPrimitiveNode.bigint(null) === null).assertEqual(true);
      }

      try {
        jsonPrimitiveNode.at('/');
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonPrimitive.');
      }
    });

    /**
     * 测试：JsonNull API
     */
    it('JsonNull', TestType.FUNCTION, () => {
      let rootNode: JsonNode = TJSON.toJsonNodeFromString('null');
      const jsonNullNode = rootNode.jsonNull();

      expect(jsonNullNode.toString() !== undefined).assertEqual(true);

      expect(jsonNullNode.exists() === false).assertEqual(true);

      expect(jsonNullNode.jsonType() === JsonNodeType.JSON_NULL).assertEqual(true);

      try {
        jsonNullNode.jsonArray();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonNull.');
      }

      try {
        jsonNullNode.jsonObject();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonNull.');
      }

      try {
        jsonNullNode.jsonPrimitive();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonNull.');
      }

      try {
        jsonNullNode.at('/');
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Method cannot be used because of an invalid JsonNode type: JsonNull.');
      }
    });

    /**
     * 测试：toPlainObject API
     */
    it('toPlainObjectTest', TestType.FUNCTION, () => {
      let buffer: ArrayBuffer = loadSharedRawFileToArrayBuffer(testDelegatorContext, 'small.json');
      let rootNode: JsonNode = TJSON.toJsonNodeFromBuffer(buffer);
      const res: ESObject = rootNode.toPlainObject();
      expect(res['v0000']).assertEqual("2001-07-01 01:02:03");
      expect(res['v0001']).assertEqual(420910.191);
      expect(res['v0002']).assertEqual(0.1052);
      expect(res['v0003']).assertEqual(2108488986);
      expect(res['v0004']).assertEqual("Sayings of the Century");
      expect(res['v0005']).assertEqual(1033923723001);
      expect(res['v0006']).assertEqual(112233445566778899n);
      expect(res['v0007']).assertEqual(112233445566778898n);
      expect(res['v0009']).assertEqual("2001-07-02 01:02:03");
      expect(res['v0010']).assertEqual(420910.192);
      expect(res['v0011']).assertEqual(0.10522);
      expect(res['v0012']).assertEqual(2108488983);
      expect(res['v0013']).assertEqual("Sayings of the Century");
      expect(res['v0014']).assertEqual(9007199254740995n);
      expect(res['v0015']).assertEqual(9007199254740996n);
      expect(res['v0016']).assertEqual(9007199254740997n);

      let stringValue = TJSON.toString('fromJsonNode', 'string');
      let stringNode = TJSON.toJsonNodeFromString(stringValue);
      let plainObject: ESObject = stringNode.toPlainObject();
      expect(typeof plainObject === 'string').assertEqual(true);
      expect(plainObject).assertEqual('fromJsonNode');

      let numberValue = TJSON.toString(123, 'number');
      let numberNode = TJSON.toJsonNodeFromString(numberValue);
      plainObject = numberNode.toPlainObject();
      expect(typeof plainObject === 'number').assertEqual(true);
      expect(plainObject).assertEqual(123);

      let bigintValue = TJSON.toString(9007199254740993n, 'bigint');
      let bigintNode = TJSON.toJsonNodeFromString(bigintValue);
      plainObject = bigintNode.toPlainObject();
      expect(typeof plainObject === 'bigint').assertEqual(true);
      expect(plainObject).assertEqual(9007199254740993n);

      let booleanValue = TJSON.toString(false, 'boolean');
      let booleanNode = TJSON.toJsonNodeFromString(booleanValue);
      plainObject = booleanNode.toPlainObject();
      expect(typeof plainObject === 'boolean').assertEqual(true);
      expect(plainObject).assertEqual(false);
    });

    /**
     * 测试：toPlainObjectAsync API
     */
    it('toPlainObjectAsyncTest', TestType.FUNCTION, async () => {
      let buffer: ArrayBuffer = loadSharedRawFileToArrayBuffer(testDelegatorContext, 'small.json');
      let rootNode: JsonNode = TJSON.toJsonNodeFromBuffer(buffer);
      const res: ESObject = await rootNode.toPlainObjectAsync();
      expect(res['v0000']).assertEqual("2001-07-01 01:02:03");
      expect(res['v0001']).assertEqual(420910.191);
      expect(res['v0002']).assertEqual(0.1052);
      expect(res['v0003']).assertEqual(2108488986);
      expect(res['v0004']).assertEqual("Sayings of the Century");
      expect(res['v0005']).assertEqual(1033923723001);
      expect(res['v0006']).assertEqual(112233445566778899n);
      expect(res['v0007']).assertEqual(112233445566778898n);
      expect(res['v0009']).assertEqual("2001-07-02 01:02:03");
      expect(res['v0010']).assertEqual(420910.192);
      expect(res['v0011']).assertEqual(0.10522);
      expect(res['v0012']).assertEqual(2108488983);
      expect(res['v0013']).assertEqual("Sayings of the Century");
      expect(res['v0014']).assertEqual(9007199254740995n);
      expect(res['v0015']).assertEqual(9007199254740996n);
      expect(res['v0016']).assertEqual(9007199254740997n);

      let stringValue = TJSON.toString('fromJsonNode', 'string');
      let stringNode = TJSON.toJsonNodeFromString(stringValue);
      let plainObject: ESObject = await stringNode.toPlainObjectAsync();
      expect(typeof plainObject === 'string').assertEqual(true);
      expect(plainObject).assertEqual('fromJsonNode');

      let numberValue = TJSON.toString(123, 'number');
      let numberNode =  TJSON.toJsonNodeFromString(numberValue);
      plainObject = await numberNode.toPlainObjectAsync();
      expect(typeof plainObject === 'number').assertEqual(true);
      expect(plainObject).assertEqual(123);

      let bigintValue = TJSON.toString(9007199254740993n, 'bigint');
      let bigintNode = TJSON.toJsonNodeFromString(bigintValue);
      plainObject = await bigintNode.toPlainObjectAsync();
      expect(typeof plainObject === 'bigint').assertEqual(true);
      expect(plainObject).assertEqual(9007199254740993n);

      let booleanValue = TJSON.toString(false, 'boolean');
      let booleanNode = TJSON.toJsonNodeFromString(booleanValue);
      plainObject = await booleanNode.toPlainObjectAsync();
      expect(typeof plainObject === 'boolean').assertEqual(true);
      expect(plainObject).assertEqual(false);
    });

    /**
     * 测试：JsonDataTest Api:jsonNode/jsonPrimitive/jsonObject/jsonArray and so on.
     */
    it('JsonDataTest', TestType.FUNCTION, () => {
      let buffer = loadDataToArrayBuffer('twitter2.json');
      let jsonNode = TJSON.toJsonNodeFromBuffer(buffer);
      expect(jsonNode.jsonType()).assertEqual(JsonNodeType.JSON_OBJECT);

      let obj = jsonNode.jsonObject();

      let textObj = obj.get('text');
      expect(textObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      let primitive = textObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_STRING);
      expect(primitive.stringOrThrow())
        .assertEqual("RT @PostGradProblem: In preparation for the NFL lockout, I will be spending twice as much time analyzing my fantasy baseball team during ...");

      let truncatedObj = obj.get('truncated');
      expect(truncatedObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = truncatedObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BOOLEAN);
      expect(primitive.booleanOrThrow()).assertTrue();

      let userIdObj = obj.get('in_reply_to_user_id');
      expect(userIdObj.jsonType()).assertEqual(JsonNodeType.JSON_NULL);
      let nullObj = userIdObj.jsonNull();
      expect(nullObj.jsonType() == JsonNodeType.JSON_NULL).assertTrue();
      expect(nullObj === userIdObj).assertTrue();

      let favoritedObj = obj.get('favorited');
      expect(favoritedObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = favoritedObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BOOLEAN);
      expect(primitive.booleanOrThrow()).assertFalse();

      let sourceObj = obj.get('source');
      expect(sourceObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = sourceObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_STRING);
      expect(primitive.stringOrThrow())
        .assertEqual('<a href=\"http://twitter.com/\" rel=\"nofollow\">Twitter for iPhone</a>');

      let retweet_countObj = obj.get('retweet_count');
      expect(retweet_countObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = retweet_countObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_NUMBER);
      expect(primitive.numberOrThrow()).assertEqual(4);

      let created_atObj = obj.get('created_at');
      expect(created_atObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = created_atObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_STRING);
      expect(primitive.stringOrThrow()).assertEqual('Sun Apr 03 23:48:36 +0000 2011');

      let idObj = obj.get('id');
      expect(idObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = idObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BIGINT);
      expect(primitive.bigintOrThrow()).assertEqual(54691802283900930n);

      let entityObj = obj.get('entities');
      expect(entityObj.jsonType()).assertEqual(JsonNodeType.JSON_OBJECT);
      let entityJsonObj = entityObj.jsonObject();

      expect(entityJsonObj.has('urls')).assertTrue();
      let arrNullObj = entityJsonObj.get('urls');
      expect(arrNullObj.toString()).assertEqual('[]');
      expect(convertArrayBufferToString(arrNullObj.toBuffer())).assertEqual('[]');
      let arrObj = arrNullObj.jsonArray();
      expect(arrObj.getCapacity()).assertEqual(0);
      expect(arrObj.toString()).assertEqual('[]');
      expect(convertArrayBufferToString(arrObj.toBuffer())).assertEqual('[]');

      let user_mentionsObj = entityJsonObj.get('user_mentions');
      expect(user_mentionsObj.toString())
        .assertEqual('[{"indices":[3,19],"screen_name":"PostGradProblem","id_str":"271572434","name":"PostGradProblems","id":271572434,"price":5.5}]');
      expect(convertArrayBufferToString(user_mentionsObj.toBuffer()))
        .assertEqual('[{"indices":[3,19],"screen_name":"PostGradProblem","id_str":"271572434","name":"PostGradProblems","id":271572434,"price":5.5}]');
      arrObj = user_mentionsObj.jsonArray();
      expect(arrObj.getCapacity()).assertEqual(1);
      expect(arrObj.toString())
        .assertEqual('[{"indices":[3,19],"screen_name":"PostGradProblem","id_str":"271572434","name":"PostGradProblems","id":271572434,"price":5.5}]');
      expect(convertArrayBufferToString(arrObj.toBuffer()))
        .assertEqual('[{"indices":[3,19],"screen_name":"PostGradProblem","id_str":"271572434","name":"PostGradProblems","id":271572434,"price":5.5}]');

      let arrValueObj = arrObj.get(0);
      expect(arrValueObj.jsonType()).assertEqual(JsonNodeType.JSON_OBJECT);
      let arrValueJsonObj = arrValueObj.jsonObject();

      expect(arrValueJsonObj.has('indices')).assertTrue();
      let indicesObj = arrValueJsonObj.get('indices');
      expect(indicesObj.jsonType()).assertEqual(JsonNodeType.JSON_ARRAY);
      let indicesArrObj = indicesObj.jsonArray();
      expect(indicesArrObj.getCapacity()).assertEqual(2);
      let indicesArrValueObj = indicesArrObj.get(0);
      expect(indicesArrValueObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = indicesArrValueObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_NUMBER);
      expect(primitive.numberOrThrow()).assertEqual(3);
      indicesArrValueObj = indicesArrObj.get(1);
      primitive = indicesArrValueObj.jsonPrimitive();
      expect(primitive.numberOrThrow()).assertEqual(19);

      expect(arrValueJsonObj.has('screen_name')).assertTrue();
      let screen_nameObj = arrValueJsonObj.get('screen_name');
      expect(screen_nameObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = screen_nameObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_STRING);
      expect(primitive.stringOrThrow()).assertEqual('PostGradProblem');

      expect(arrValueJsonObj.has('id')).assertTrue();
      idObj = arrValueJsonObj.get('id');
      expect(idObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = idObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_NUMBER);
      expect(primitive.numberOrThrow()).assertEqual(271572434);

      expect(arrValueJsonObj.has('price')).assertTrue();
      let priceObj = arrValueJsonObj.get('price');
      expect(priceObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = priceObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_NUMBER);
      expect(primitive.numberOrThrow()).assertEqual(5.5);

      expect(obj.has('other')).assertTrue();
      let otherObj = obj.get('other');
      expect(otherObj.jsonType()).assertEqual(JsonNodeType.JSON_ARRAY);
      let otherObjArrObj = otherObj.jsonArray();
      expect(otherObjArrObj.getCapacity()).assertEqual(7);

      let otherObjArrObjValueObj = otherObjArrObj.get(0);
      expect(otherObjArrObjValueObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = otherObjArrObjValueObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_NUMBER);
      expect(primitive.numberOrThrow()).assertEqual(88);

      otherObjArrObjValueObj = otherObjArrObj.get(1);
      primitive = otherObjArrObjValueObj.jsonPrimitive();
      expect(primitive.numberOrThrow()).assertEqual(99.99);

      otherObjArrObjValueObj = otherObjArrObj.get(2);
      primitive = otherObjArrObjValueObj.jsonPrimitive();
      expect(primitive.booleanOrThrow()).assertTrue();

      otherObjArrObjValueObj = otherObjArrObj.get(3);
      expect(otherObjArrObjValueObj.jsonType()).assertEqual(JsonNodeType.JSON_NULL);

      otherObjArrObjValueObj = otherObjArrObj.get(4);
      primitive = otherObjArrObjValueObj.jsonPrimitive();
      expect(primitive.stringOrThrow()).assertEqual('Hello world');

      otherObjArrObjValueObj = otherObjArrObj.get(5);
      arrObj = otherObjArrObjValueObj.jsonArray();
      arrValueObj = arrObj.get(0);
      primitive = arrValueObj.jsonPrimitive();
      expect(primitive.numberOrThrow()).assertEqual(666);

      otherObjArrObjValueObj = otherObjArrObj.get(6);
      let otherValueObj = otherObjArrObjValueObj.jsonObject();
      let otherObjectValueObj = otherValueObj.get('key1');
      primitive = otherObjectValueObj.jsonPrimitive();
      expect(primitive.toString()).assertEqual('value1');
    });
  });
}