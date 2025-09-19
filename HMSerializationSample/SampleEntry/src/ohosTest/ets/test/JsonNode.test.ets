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
import { abilityDelegatorRegistry } from '@kit.TestKit';
import { HMJSON, JsonNode, JsonNodeType, PrimitiveType } from '@hadss/hmserialization-json';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();
const context = delegator.getAppContext();

function loadData(file: string): ArrayBuffer {
  const rawFileData = context.resourceManager.getRawFileContentSync(file);
  return rawFileData?.buffer as ArrayBuffer;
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
    it('JsonObject', 0, () => {
      let buffer: ArrayBuffer = loadData('small.json');
      let rootNode: JsonNode = HMJSON.parseToJsonNodeFromBuffer(buffer);
      const jsonObjectNode = rootNode.jsonObject();

      expect(jsonObjectNode.toString() !== undefined).assertEqual(true);

      expect(jsonObjectNode.exists() === true).assertEqual(true);

      expect(jsonObjectNode.jsonType() === JsonNodeType.JSON_OBJECT).assertEqual(true);

      try {
        jsonObjectNode.jsonPrimitive();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      try {
        jsonObjectNode.jsonArray();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      try {
        jsonObjectNode.jsonNull();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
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
    it('JsonArray', 0, () => {
      let buffer: ArrayBuffer = loadData('github_events.json');
      let rootNode: JsonNode = HMJSON.parseToJsonNodeFromBuffer(buffer);
      const jsonArrayNode = rootNode.jsonArray();

      expect(jsonArrayNode.toString() !== undefined).assertEqual(true);

      expect(jsonArrayNode.exists() === true).assertEqual(true);

      expect(jsonArrayNode.jsonType() === JsonNodeType.JSON_ARRAY).assertEqual(true);

      try {
        jsonArrayNode.jsonPrimitive();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      try {
        jsonArrayNode.jsonObject();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      try {
        jsonArrayNode.jsonNull();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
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
    it('JsonPrimitive', 0, () => {
      let rootNode: JsonNode = HMJSON.parseToJsonNodeFromString('"this is a string"');
      const jsonPrimitiveNode = rootNode.jsonPrimitive();

      expect(jsonPrimitiveNode.toString() !== undefined).assertEqual(true);

      expect(jsonPrimitiveNode.exists() === true).assertEqual(true);

      expect(jsonPrimitiveNode.jsonType() === JsonNodeType.JSON_PRIMITIVE).assertEqual(true);

      try {
        jsonPrimitiveNode.jsonArray();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      try {
        jsonPrimitiveNode.jsonObject();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      try {
        jsonPrimitiveNode.jsonNull();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      const type = jsonPrimitiveNode.PrimitiveType();
      if (type === PrimitiveType.PRIMITIVE_STRING) {
        expect(typeof jsonPrimitiveNode.string() === 'string').assertEqual(true);

        expect(jsonPrimitiveNode.number() === undefined).assertEqual(true);

        expect(jsonPrimitiveNode.bigint() === undefined).assertEqual(true);

        expect(jsonPrimitiveNode.boolean() === undefined).assertEqual(true);
      } else if (type === PrimitiveType.PRIMITIVE_NUMBER) {
        expect(jsonPrimitiveNode.string() === undefined).assertEqual(true);

        expect(typeof jsonPrimitiveNode.number() === 'number').assertEqual(true);

        expect(jsonPrimitiveNode.bigint() === undefined).assertEqual(true);

        expect(jsonPrimitiveNode.boolean() === undefined).assertEqual(true);
      } else if (type === PrimitiveType.PRIMITIVE_BIGINT) {
        expect(jsonPrimitiveNode.string() === undefined).assertEqual(true);

        expect(jsonPrimitiveNode.number() === undefined).assertEqual(true);

        expect(typeof jsonPrimitiveNode.bigint() === 'bigint').assertEqual(true);

        expect(jsonPrimitiveNode.boolean() === undefined).assertEqual(true);
      } else {
        expect(jsonPrimitiveNode.string() === undefined).assertEqual(true);

        expect(jsonPrimitiveNode.number() === undefined).assertEqual(true);

        expect(jsonPrimitiveNode.bigint() === undefined).assertEqual(true);

        expect(typeof jsonPrimitiveNode.boolean() === 'boolean').assertEqual(true);
      }

      try {
        jsonPrimitiveNode.at('/')
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error. Method not allowed to use.');
      }
    });

    /**
     * 测试：JsonNull API
     */
    it('JsonNull', 0, () => {
      let rootNode: JsonNode = HMJSON.parseToJsonNodeFromString('null');
      const jsonNullNode = rootNode.jsonNull();

      expect(jsonNullNode.toString() !== undefined).assertEqual(true);

      expect(jsonNullNode.exists() === false).assertEqual(true);

      expect(jsonNullNode.jsonType() === JsonNodeType.JSON_NULL).assertEqual(true);

      try {
        jsonNullNode.jsonArray();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      try {
        jsonNullNode.jsonObject();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      try {
        jsonNullNode.jsonPrimitive();
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error.');
      }

      try {
        jsonNullNode.at('/')
        expect(1).assertEqual(0);
      } catch (e) {
        expect(e.message).assertEqual('Type Error. Method not allowed to use.');
      }
    });

    /**
     * 测试：JsonDataTest Api:jsonNode/jsonPrimitive/jsonObject/jsonArray and so on.
     */
    it('JsonDataTest', 0, () => {
      let buffer = loadData('twitter2.json');
      let jsonNode = HMJSON.parseToJsonNodeFromBuffer(buffer);
      expect(jsonNode.jsonType()).assertEqual(JsonNodeType.JSON_OBJECT);

      let obj = jsonNode.jsonObject();

      let textObj = obj.get('text');
      expect(textObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      let primitive = textObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_STRING);
      expect(primitive.string())
        .assertEqual("RT @PostGradProblem: In preparation for the NFL lockout, I will be spending twice as much time analyzing my fantasy baseball team during ...");

      let truncatedObj = obj.get('truncated');
      expect(truncatedObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = truncatedObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BOOLEAN);
      expect(primitive.boolean()).assertTrue()

      let userIdObj = obj.get('in_reply_to_user_id');
      expect(userIdObj.jsonType()).assertEqual(JsonNodeType.JSON_NULL);
      let nullObj = userIdObj.jsonNull();
      expect(nullObj.jsonType() == JsonNodeType.JSON_NULL).assertTrue();
      expect(nullObj === userIdObj).assertTrue();

      let favoritedObj = obj.get('favorited');
      expect(favoritedObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = favoritedObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BOOLEAN);
      expect(primitive.boolean()).assertFalse()

      let sourceObj = obj.get('source');
      expect(sourceObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = sourceObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_STRING);
      expect(primitive.string()).assertEqual('<a href=\"http://twitter.com/\" rel=\"nofollow\">Twitter for iPhone</a>')

      let retweet_countObj = obj.get('retweet_count');
      expect(retweet_countObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = retweet_countObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BIGINT);
      expect(primitive.bigint()).assertEqual(4n);

      let created_atObj = obj.get('created_at');
      expect(created_atObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = created_atObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_STRING);
      expect(primitive.string()).assertEqual('Sun Apr 03 23:48:36 +0000 2011')

      let idObj = obj.get('id');
      expect(idObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = idObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BIGINT);
      expect(primitive.bigint()).assertEqual(54691802283900930n);

      let entityObj = obj.get('entities');
      expect(entityObj.jsonType()).assertEqual(JsonNodeType.JSON_OBJECT);
      let entityJsonObj = entityObj.jsonObject();

      expect(entityJsonObj.has('urls')).assertTrue();
      let arrNullObj = entityJsonObj.get('urls');
      expect(arrNullObj.toString()).assertEqual('[]');
      let arrObj = arrNullObj.jsonArray();
      expect(arrObj.getCapacity()).assertEqual(0);
      expect(arrObj.toString()).assertEqual('[]');

      let user_mentionsObj = entityJsonObj.get('user_mentions');
      expect(user_mentionsObj.toString())
        .assertEqual('[{"indices":[3,19],"screen_name":"PostGradProblem","id_str":"271572434","name":"PostGradProblems","id":271572434,"price":5.5}]');
      arrObj = user_mentionsObj.jsonArray();
      expect(arrObj.getCapacity()).assertEqual(1);
      expect(arrObj.toString())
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
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BIGINT);
      expect(primitive.bigint()).assertEqual(3n);
      indicesArrValueObj = indicesArrObj.get(1);
      primitive = indicesArrValueObj.jsonPrimitive();
      expect(primitive.bigint()).assertEqual(19n);

      expect(arrValueJsonObj.has('screen_name')).assertTrue();
      let screen_nameObj = arrValueJsonObj.get('screen_name');
      expect(screen_nameObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = screen_nameObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_STRING);
      expect(primitive.string()).assertEqual('PostGradProblem');

      expect(arrValueJsonObj.has('id')).assertTrue();
      idObj = arrValueJsonObj.get('id');
      expect(idObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = idObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BIGINT);
      expect(primitive.bigint()).assertEqual(271572434n);

      expect(arrValueJsonObj.has('price')).assertTrue();
      let priceObj = arrValueJsonObj.get('price');
      expect(priceObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = priceObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_NUMBER);
      expect(primitive.number()).assertEqual(5.5);

      expect(obj.has('other')).assertTrue();
      let otherObj = obj.get('other');
      expect(otherObj.jsonType()).assertEqual(JsonNodeType.JSON_ARRAY);
      let otherObjArrObj = otherObj.jsonArray();
      expect(otherObjArrObj.getCapacity()).assertEqual(7);

      let otherObjArrObjValueObj = otherObjArrObj.get(0);
      expect(otherObjArrObjValueObj.jsonType()).assertEqual(JsonNodeType.JSON_PRIMITIVE);
      primitive = otherObjArrObjValueObj.jsonPrimitive();
      expect(primitive.PrimitiveType()).assertEqual(PrimitiveType.PRIMITIVE_BIGINT);
      expect(primitive.bigint()).assertEqual(88n);

      otherObjArrObjValueObj = otherObjArrObj.get(1);
      primitive = otherObjArrObjValueObj.jsonPrimitive();
      expect(primitive.number()).assertEqual(99.99);

      otherObjArrObjValueObj = otherObjArrObj.get(2);
      primitive = otherObjArrObjValueObj.jsonPrimitive();
      expect(primitive.boolean()).assertTrue();

      otherObjArrObjValueObj = otherObjArrObj.get(3);
      expect(otherObjArrObjValueObj.jsonType()).assertEqual(JsonNodeType.JSON_NULL);

      otherObjArrObjValueObj = otherObjArrObj.get(4);
      primitive = otherObjArrObjValueObj.jsonPrimitive();
      expect(primitive.string()).assertEqual('Hello world');

      otherObjArrObjValueObj = otherObjArrObj.get(5);
      arrObj = otherObjArrObjValueObj.jsonArray();
      arrValueObj = arrObj.get(0);
      primitive = arrValueObj.jsonPrimitive();
      expect(primitive.bigint()).assertEqual(666n);

      otherObjArrObjValueObj = otherObjArrObj.get(6);
      let otherValueObj = otherObjArrObjValueObj.jsonObject();
      let otherObjectValueObj = otherValueObj.get('key1');
      primitive = otherObjectValueObj.jsonPrimitive();
      expect(primitive.toString()).assertEqual('value1');
    });
  });
}