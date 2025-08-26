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

import {
  JsonNodeType,
  JsonNode,
  HMJSON,
  JsonObject,
  JsonArray,
  JsonPrimitive,
  JsonNull,
  JsonUndefined,
  PrimitiveType
} from '@hadss/hmserialization-json';
import { util } from '@kit.ArkTS';
import { DatasetLoader, DatasetType } from '../util/DatasetLoader';


function stringToArrayBuffer(str: string): ArrayBuffer {
  const encoder = util.TextEncoder.create();
  const uint8Array = encoder.encodeInto(str);
  return uint8Array.buffer;
}

enum TestType {
  TRAVEL,
  APITEST
}

function assert(flag: Boolean, api: string) {
  if (!flag) {
    console.error('APITest error: ' + api);
  }
}

function assertException(block: () => void, expectedMessage: string, methodName: string): void {
  try {
    block();
    assert(false, methodName);
  } catch (e) {
    assert(e.message == expectedMessage, methodName);
  }
}

@Entry
@ComponentV2
struct JsonNodeTest {

  private readonly hmjson = HMJSON;

  private JsonObjectAPITestFlag = false;
  private JsonArrayAPITestFlag = false;
  private JsonPrimitiveAPITestFlag = false;
  private JsonNullAPITestFlag = false;
  private JsonUndefinedAPITestFlag = false;

  private JsonObjectAPITest(jsonObjectNode: JsonObject): void {
    if (this.JsonObjectAPITestFlag) {
      return;
    }
    this.JsonObjectAPITestFlag = true;

    assert(jsonObjectNode.toString() != undefined, 'jsonObjectNode.toString()');

    assert(jsonObjectNode.exists() == true, 'jsonObjectNode.exists()');

    assert(jsonObjectNode.jsonType() == JsonNodeType.JSON_OBJECT, 'jsonObjectNode.jsonType()');

    assertException(() => jsonObjectNode.jsonPrimitive(), 'Type Error.', 'jsonObjectNode.jsonPrimitive()');

    assertException(() => jsonObjectNode.jsonArray(), 'Type Error.', 'jsonObjectNode.jsonArray()');

    assertException(() => jsonObjectNode.jsonNull(), 'Type Error.', 'jsonObjectNode.jsonNull()');

    assertException(() => jsonObjectNode.jsonUndefined(), 'Type Error.', 'jsonObjectNode.jsonUndefined()');

    const keys = jsonObjectNode.keys();
    let firstKey: string = keys.next().value;
    const errorKey: string = 'xxxx1356xxxdaddadsaxxx';
    assert(firstKey != undefined, 'jsonObjectNode.keys()');

    assert(jsonObjectNode.has(firstKey) == true, 'jsonObjectNode.has(firstKey)');

    assert(jsonObjectNode.has(errorKey) == false, 'jsonObjectNode.has(errorKey)');

    assert(jsonObjectNode.at('/' + firstKey).toString() != 'undefined', 'jsonObjectNode.at(firstKey)');

    assert(jsonObjectNode.at(errorKey).toString() == 'undefined', 'jsonObjectNode.at(errorKey)');

    assert(jsonObjectNode.get(firstKey)?.toString() != 'undefined', 'jsonObjectNode.get(firstKey)');

    assert(jsonObjectNode.get(errorKey)?.toString() == 'undefined', 'jsonObjectNode.get(errorKey)');

    let valuesFlag = true;
    for (let value of jsonObjectNode.values()) {
      if (value == undefined) {
        valuesFlag = false;
        break;
      }
    }
    assert(valuesFlag, 'jsonObjectNode.values()');

    valuesFlag = true;
    for (let value of jsonObjectNode.entries()) {
      if (value[0] == undefined || value[1] == undefined) {
        valuesFlag = false;
        break;
      }
    }
    assert(valuesFlag, 'jsonObjectNode.entries()');
  }

  private ProcessJsonObject(jsonObjectNode: JsonObject, testType: TestType): void {
    switch (testType) {
      case TestType.TRAVEL: {
        for (let value of jsonObjectNode.values()) {
          this.GetTypeAndProcess(value, testType);
        }
        break;
      }
      case TestType.APITEST: {
        this.JsonObjectAPITest(jsonObjectNode);
        for (let value of jsonObjectNode.values()) {
          this.GetTypeAndProcess(value, testType);
        }
        break;
      }
    }
  }

  private JsonArrayAPITest(jsonArrayNode: JsonArray): void {
    if (this.JsonArrayAPITestFlag) {
      return;
    }
    this.JsonArrayAPITestFlag = true;

    assert(jsonArrayNode.toString() != undefined, 'jsonArrayNode.toString()');

    assert(jsonArrayNode.exists() == true, 'jsonArrayNode.exists()');

    assert(jsonArrayNode.jsonType() == JsonNodeType.JSON_ARRAY, 'jsonArrayNode.jsonType()');

    assertException(() => jsonArrayNode.jsonPrimitive(), 'Type Error.', 'jsonArrayNode.jsonPrimitive()');

    assertException(() => jsonArrayNode.jsonObject(), 'Type Error.', 'jsonArrayNode.jsonObject()');

    assertException(() => jsonArrayNode.jsonNull(), 'Type Error.', 'jsonArrayNode.jsonNull()');

    assertException(() => jsonArrayNode.jsonUndefined(), 'Type Error.', 'jsonArrayNode.jsonUndefined()');

    const elementCount = jsonArrayNode.getCapacity();
    assert(elementCount != -1, 'jsonArrayNode.getCapacity()');

    if (elementCount != 0) {
      assert(jsonArrayNode.get(0) != undefined, 'jsonArrayNode.get(0)');
    }

    assert(jsonArrayNode.get(elementCount)?.jsonUndefined().toString() == 'undefined', 'jsonArrayNode.get(elementCount)');

    if (elementCount != 0) {
      assert(jsonArrayNode.at('/[0]') != undefined, 'jsonArrayNode.at(\'/[0]\')');
    }

    assert(jsonArrayNode.at(`/[${elementCount}]`).jsonUndefined().toString() == 'undefined', 'jsonArrayNode.at(`/[$\{elementCount}]`');

    let valuesFlag = true;
    for (let value of jsonArrayNode.values()) {
      if (value == undefined) {
        valuesFlag = false;
        break;
      }
    }
    assert(valuesFlag, 'jsonArrayNode.values()');

    valuesFlag = true;
    for (let value of jsonArrayNode.entries()) {
      if (value[0] == undefined || value[1] == undefined) {
        valuesFlag = false;
        break;
      }
    }
    assert(valuesFlag, 'jsonArrayNode.entries()');
  }

  private ProcessJsonArray(jsonArrayNode: JsonArray, testType: TestType): void {
    switch (testType) {
      case TestType.TRAVEL: {
        for (let value of jsonArrayNode.values()) {
          this.GetTypeAndProcess(value, testType);
        }
        break;
      }
      case TestType.APITEST: {
        this.JsonArrayAPITest(jsonArrayNode);
        for (let value of jsonArrayNode.values()) {
          this.GetTypeAndProcess(value, testType);
        }
        break;
      }
    }
  }

  private JsonPrimitiveAPITest(jsonPrimitiveNode: JsonPrimitive): void {
    if (this.JsonPrimitiveAPITestFlag) {
      return;
    }
    this.JsonPrimitiveAPITestFlag = true;

    assert(jsonPrimitiveNode.toString() != null || jsonPrimitiveNode.toString() != undefined, 'jsonPrimitiveNode.toString()');

    assert(jsonPrimitiveNode.exists() == true, 'jsonPrimitiveNode.exists()');

    assert(jsonPrimitiveNode.jsonType() == JsonNodeType.JSON_PRIMITIVE, 'jsonPrimitiveNode.jsonType()');

    assertException(() => jsonPrimitiveNode.jsonObject(), 'Type Error.', 'jsonPrimitiveNode.jsonObject()');

    assertException(() => jsonPrimitiveNode.jsonArray(), 'Type Error.', 'jsonPrimitiveNode.jsonArray()');

    assertException(() => jsonPrimitiveNode.jsonNull(), 'Type Error.', 'jsonPrimitiveNode.jsonNull()');

    assertException(() => jsonPrimitiveNode.jsonUndefined(), 'Type Error.', 'jsonPrimitiveNode.jsonUndefined()');

    const type = jsonPrimitiveNode.PrimitiveType();
    if (type == PrimitiveType.PRIMITIVE_STRING) {
      assert(typeof jsonPrimitiveNode.string() == 'string', 'jsonPrimitiveNode.string()');

      assert(jsonPrimitiveNode.number() == undefined, 'jsonPrimitiveNode.number()');

      assert(jsonPrimitiveNode.bigint() == undefined, 'jsonPrimitiveNode.bigint()');

      assert(jsonPrimitiveNode.boolean() == undefined, 'jsonPrimitiveNode.boolean()');
    } else if (type == PrimitiveType.PRIMITIVE_NUMBER) {
      assert(jsonPrimitiveNode.string() == undefined, 'jsonPrimitiveNode.string()');

      assert(typeof jsonPrimitiveNode.number() == 'number', 'jsonPrimitiveNode.number()');

      assert(jsonPrimitiveNode.bigint() == undefined, 'jsonPrimitiveNode.bigint()');

      assert(jsonPrimitiveNode.boolean() == undefined, 'jsonPrimitiveNode.boolean()');
    } else if (type == PrimitiveType.PRIMITIVE_BIGINT) {
      assert(jsonPrimitiveNode.string() == undefined, 'jsonPrimitiveNode.string()');

      assert(jsonPrimitiveNode.number() == undefined, 'jsonPrimitiveNode.number()');

      assert(typeof jsonPrimitiveNode.bigint() == 'bigint', 'jsonPrimitiveNode.bigint()');

      assert(jsonPrimitiveNode.boolean() == undefined, 'jsonPrimitiveNode.boolean()');
    } else {
      assert(jsonPrimitiveNode.string() == undefined, 'jsonPrimitiveNode.string()');

      assert(jsonPrimitiveNode.number() == undefined, 'jsonPrimitiveNode.number()');

      assert(jsonPrimitiveNode.bigint() == undefined, 'jsonPrimitiveNode.bigint()');

      assert(typeof jsonPrimitiveNode.boolean() == 'boolean', 'jsonPrimitiveNode.boolean()');
    }

    assertException(() => jsonPrimitiveNode.at('/'), 'Type Error. Method not allowed to use.',
                                                'jsonPrimitiveNode.at(\'/\')');
  }

  private ProcessJsonPrimitive(jsonPrimitiveNode: JsonPrimitive, testType: TestType): void {
    switch (testType) {
      case TestType.TRAVEL: {
        if (jsonPrimitiveNode.string() != undefined) {
          console.log(jsonPrimitiveNode.string());
        }
        if (jsonPrimitiveNode.number() != undefined) {
          console.log(jsonPrimitiveNode.number().toString());
        }
        if (jsonPrimitiveNode.boolean() != undefined) {
          console.log(jsonPrimitiveNode.boolean().toString());
        }
        if (jsonPrimitiveNode.bigint() != undefined) {
          console.log(jsonPrimitiveNode.bigint().toString());
        }
        break;
      }
      case TestType.APITEST: {
        this.JsonPrimitiveAPITest(jsonPrimitiveNode);
        break;
      }
    }
  }

  private JsonNullAPITest(jsonNullNode: JsonNull): void {
    if (this.JsonNullAPITestFlag) {
      return;
    }
    this.JsonNullAPITestFlag = true;

    assert(jsonNullNode.toString() == 'null', 'jsonNullNode.toString()');

    assert(jsonNullNode.exists() == false, 'jsonNullNode.exists()');

    assert(jsonNullNode.jsonType() == JsonNodeType.JSON_NULL, 'jsonNullNode.jsonType()');

    assertException(() => jsonNullNode.jsonObject(), 'Type Error.', 'jsonNullNode.jsonObject()');

    assertException(() => jsonNullNode.jsonArray(), 'Type Error.', 'jsonNullNode.jsonArray()');

    assertException(() => jsonNullNode.jsonPrimitive(), 'Type Error.', 'jsonNullNode.jsonPrimitive()');

    assertException(() => jsonNullNode.at('/'), 'Type Error. Method not allowed to use.',
      'jsonNullNode.at(\'/\')');
  }

  private ProcessJsonNull(jsonNullNode: JsonNull, testType: TestType): void {
    switch (testType) {
      case TestType.TRAVEL: {
        console.log(jsonNullNode.toString());
        break;
      }
      case TestType.APITEST: {
        this.JsonNullAPITest(jsonNullNode);
        break;
      }
    }
  }

  private JsonUndefinedAPITest(jsonUndefinedNode: JsonUndefined): void {
    if (this.JsonUndefinedAPITestFlag) {
      return;
    }
    this.JsonUndefinedAPITestFlag = true;

    assert(jsonUndefinedNode.toString() == 'undefined', 'jsonUndefinedNode.toString()');

    assert(jsonUndefinedNode.exists() == false, 'jsonUndefinedNode.exists()');

    assert(jsonUndefinedNode.jsonType() == JsonNodeType.JSON_UNDEFINED, 'jsonUndefinedNode.jsonType()');

    assertException(() => jsonUndefinedNode.jsonObject(), 'Type Error.', 'jsonUndefinedNode.jsonObject()');

    assertException(() => jsonUndefinedNode.jsonArray(), 'Type Error.', 'jsonUndefinedNode.jsonArray()');

    assertException(() => jsonUndefinedNode.jsonPrimitive(), 'Type Error.', 'jsonUndefinedNode.jsonPrimitive()');

    assertException(() => jsonUndefinedNode.at('/'), 'Type Error. Method not allowed to use.',
      'jsonUndefinedNode.at(\'/\')');
  }

  private ProcessJsonUndefined(jsonUndefinedNode: JsonUndefined, testType: TestType): void {
    switch (testType) {
      case TestType.TRAVEL: {
        console.log(jsonUndefinedNode.toString());
        break;
      }
      case TestType.APITEST: {
        this.JsonUndefinedAPITest(jsonUndefinedNode);
        break;
      }
    }
  }

  private GetTypeAndProcess(rootNode: JsonNode, testType: TestType): void {
    switch (rootNode.jsonType()) {
      case JsonNodeType.JSON_OBJECT: {
        this.ProcessJsonObject(rootNode.jsonObject(), testType);
        break;
      }
      case JsonNodeType.JSON_ARRAY: {
        this.ProcessJsonArray(rootNode.jsonArray(), testType);
        break;
      }
      case JsonNodeType.JSON_PRIMITIVE: {
        this.ProcessJsonPrimitive(rootNode.jsonPrimitive(), testType);
        break;
      }
      case JsonNodeType.JSON_NULL: {
        this.ProcessJsonNull(rootNode.jsonNull(), testType);
        break;
      }
      case JsonNodeType.JSON_UNDEFINED: {
        this.ProcessJsonUndefined(rootNode.jsonUndefined(), testType);
        break;
      }
    }
  }

  private TravelTest(rootNode: JsonNode) {
    console.log("==============================begin TravelTest==============================");
    this.GetTypeAndProcess(rootNode, TestType.TRAVEL);
    console.log("==============================end TravelTest==============================");
  }

  private APITest(rootNode: JsonNode) {
    console.log("==============================begin APITest==============================");
    this.JsonObjectAPITestFlag = false;
    this.JsonArrayAPITestFlag = false;
    this.JsonPrimitiveAPITestFlag = false;
    this.JsonNullAPITestFlag = false;
    this.JsonUndefinedAPITestFlag = false;
    this.GetTypeAndProcess(rootNode, TestType.APITEST);
    console.log("==============================end APITest==============================");
  }

  test(type: DatasetType): void {
    const loadSmall = DatasetLoader.loadDataset(type);
    if (!loadSmall.success || !loadSmall.data) {
      throw new Error(`数据集加载失败: ${loadSmall.error}`);
    }

    let buffer: ArrayBuffer = stringToArrayBuffer(loadSmall.data);
    let rootNode: JsonNode = this.hmjson.parseToJsonNodeFromBuffer(buffer);

    this.TravelTest(rootNode);
    this.APITest(rootNode);
  }

  build() {
    Row() {
      Button('Small').onClick(() => {
        this.test(DatasetType.SMALL);
      })
      Button('Medium').onClick(() => {
        this.test(DatasetType.MEDIUM);
      })
      Button('Large').onClick(() => {
        this.test(DatasetType.LARGE);
      })
      Button('Huge').onClick(() => {
        this.test(DatasetType.HUGE);
      })
    }
  }
}