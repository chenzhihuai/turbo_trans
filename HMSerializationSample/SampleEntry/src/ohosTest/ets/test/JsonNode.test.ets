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
  });
}