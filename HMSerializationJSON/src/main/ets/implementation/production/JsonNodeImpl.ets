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
import { List } from '@kit.ArkTS';
import { RawJsonNode } from 'libhmserializationjson.so';
import {
  JsonNode,
  JsonObject,
  JsonPrimitive,
  JsonArray,
  JsonNull,
  JsonNodeType,
  PrimitiveType
} from '../../interface/JsonNode'

export class JsonNodeImpl implements JsonNode {
  public rawValue: RawJsonNode | boolean | number | string | bigint | null;
  // 是否已经在 native 层解析
  private alreadyInit: boolean = false;

  private static JSONARRAY_TYPE = 6;
  private static JSONOBJECT_TYPE = 7;

  private init(): void {
    if (this.rawValue instanceof RawJsonNode && !this.alreadyInit) {
      this.rawValue.decodeFromArrayBuffer();
      this.alreadyInit = true;
    }
  }

  constructor(rawValue: RawJsonNode | boolean | number | string | bigint | null, initFlag = true) {
    this.rawValue = rawValue;
    this.alreadyInit = initFlag;
  }

  at(pointer: string): JsonNode {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      const value = this.rawValue.at(pointer);
      if (value === null || value === undefined) {
        return new JsonNullImpl();
      } else if (typeof value === 'string' || typeof value === 'bigint' || typeof value === 'boolean' ||
                  typeof value === 'number') {
        return new JsonPrimitiveImpl(value);
      } else {
        return new JsonNodeImpl(value);
      }
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  exists(): boolean {
    return this.rawValue !== null;
  }

  jsonPrimitive(): JsonPrimitive {
    if (typeof this.rawValue === 'string' || typeof this.rawValue === 'bigint' || typeof this.rawValue === 'boolean' ||
          typeof this.rawValue === 'number') {
      return new JsonPrimitiveImpl(this.rawValue);
    }
    throw new Error('Type Error.');
  }

  jsonObject(): JsonObject {
    this.init();
    if (this.rawValue instanceof RawJsonNode && this.rawValue.getType() === JsonNodeImpl.JSONOBJECT_TYPE) {
      return new JsonObjectImpl(this.rawValue);
    }
    throw new Error('Type Error.');
  }

  jsonArray(): JsonArray {
    this.init();
    if (this.rawValue instanceof RawJsonNode && this.rawValue.getType() === JsonNodeImpl.JSONARRAY_TYPE) {
        return new JsonArrayImpl(this.rawValue);
    }
    throw new Error('Type Error.');
  }

  jsonNull(): JsonNull {
    if (this.rawValue === null) {
      return this;
    }
    throw new Error('Type Error.');
  }

  getObjectValue(key: string): JsonNode {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      const value = this.rawValue.getValue(key);
      if (value === null || value === undefined) {
        return new JsonNullImpl();
      } else if (typeof value === 'string' || typeof value === 'bigint' || typeof value === 'boolean' ||
                  typeof value === 'number') {
        return new JsonPrimitiveImpl(value);
      } else {
        return new JsonNodeImpl(value);
      }
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  getArrayValue(index: number): JsonNode {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      const value = this.rawValue.getArrayValue(index);
      if (value === null || value === undefined) {
        return new JsonNullImpl();
      } else if (typeof value === 'string' || typeof value === 'bigint' || typeof value === 'boolean' ||
                  typeof value === 'number') {
        return new JsonPrimitiveImpl(value);
      } else {
        return new JsonNodeImpl(value);
      }
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  getArrayValues(): List<JsonNode> {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      const valueList: List<JsonNode> = new List();
      const values = this.rawValue.getArrayValues();
      for (let value of values) {
        if (value === null || value === undefined) {
          valueList.add(new JsonNullImpl());
        } else if (typeof value === 'string' || typeof value === 'bigint' || typeof value === 'boolean' ||
                    typeof value === 'number') {
          valueList.add(new JsonPrimitiveImpl(value));
        } else {
          valueList.add(new JsonNodeImpl(value));
        }
      }
      return valueList;
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  getKeys(): List<string> {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      return this.rawValue.keys();
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  getValues(): List<JsonNode> {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      const valueList: List<JsonNode> = new List();
      const values = this.rawValue.values();
      for (let value of values) {
        if (value === null && value === undefined) {
          valueList.add(new JsonNullImpl());
        } else if (typeof value === 'string' || typeof value === 'bigint' || typeof value === 'boolean' ||
                    typeof value === 'number') {
          valueList.add(new JsonPrimitiveImpl(value));
        } else {
          valueList.add(new JsonNodeImpl(value));
        }
      }
      return valueList;
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  hasKey(key: string): boolean {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      return this.rawValue.hasKey(key);
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  getElementCount(): number {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      const elementCount = this.rawValue.elementCount();
      if (elementCount === null || elementCount === undefined) {
        return 0;
      } else {
        return elementCount;
      }
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  jsonType(): JsonNodeType {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      const typeValue = this.rawValue.getType();
      if (typeValue === JsonNodeImpl.JSONOBJECT_TYPE) {
        return JsonNodeType.JSON_OBJECT;
      } else if (typeValue === JsonNodeImpl.JSONARRAY_TYPE) {
        return JsonNodeType.JSON_ARRAY;
      }
      throw new Error('Type Error.');
    } else if (typeof this.rawValue === 'string' || typeof this.rawValue === 'bigint' ||
                typeof this.rawValue === 'boolean' || typeof this.rawValue === 'number') {
      return JsonNodeType.JSON_PRIMITIVE;
    } else {
      return JsonNodeType.JSON_NULL;
    }
  }

  toString(): string {
    this.init();
    if (this.rawValue instanceof RawJsonNode) {
      const str = this.rawValue.toString();
      if (str !== null && str !== undefined) {
        return str;
      }
      throw new Error('Error. toString failed.');
    } else if (typeof this.rawValue === 'bigint' || typeof this.rawValue === 'boolean' ||
                typeof this.rawValue === 'number') {
      return this.rawValue.toString();
    } else if (typeof this.rawValue === 'string') {
      return this.rawValue;
    } else {
      return 'null';
    }
  }
}

class EntryIterator implements IterableIterator<[string, JsonNode]> {
  private index: number;
  private size: number;
  private keyList: List<string>;
  private valueList: List<JsonNode>;

  constructor(size: number, keyList: List<string>, valueList: List<JsonNode>) {
    this.index = 0;
    this.size = size;
    this.keyList = keyList;
    this.valueList = valueList;
  }

  next(): IteratorResult<[string, JsonNode]> {
    if (this.index < this.size) {
      return { value: [this.keyList[this.index], this.valueList[this.index++]], done: false };
    } else {
      return { value: undefined, done: true };
    }
  }

  [Symbol.iterator](): IterableIterator<[string, JsonNode]> {
    return this;
  }
}

class JsonObjectImpl extends JsonNodeImpl implements JsonObject {
  private keyList: List<string> = new List();
  private valueList: List<JsonNode> = new List();
  elementCount: number = 0;

  constructor(rawJsonNode: RawJsonNode, initFlag? : boolean) {
    super(rawJsonNode, initFlag);
  }

  get(key: string): JsonNode {
    // 如果从未获取过 keys 和 values
    if (this.elementCount === 0) {
      return this.getObjectValue(key);
    } else {
      let index = -1;
      for (let i = 0; i < this.elementCount; i++) {
        if (this.keyList[i] === key) {
          index = i;
          break;
        }
      }
      if (index === -1) {
        return new JsonNullImpl();
      }
      return this.valueList[index];
    }
  }

  has(key: string): boolean {
    if (this.keyList.length === 0) {
      return this.hasKey(key);
    } else {
      for (let i = 0; i < this.keyList.length; i++) {
        if (this.keyList[i] === key) {
          return true;
        }
      }
      return false;
    }
  }

  keys(): IterableIterator<string> {
    if (this.keyList.length !== 0) {
      return this.keyList[Symbol.iterator]();
    }
    this.keyList = this.getKeys();
    this.elementCount = this.keyList.length === this.valueList.length ? this.keyList.length : 0;
    return this.keyList[Symbol.iterator]();
  }

  values(): IterableIterator<JsonNode> {
    if (this.valueList.length !== 0) {
      return this.valueList[Symbol.iterator]();
    }
    this.valueList = this.getValues();
    this.elementCount = this.keyList.length === this.valueList.length ? this.keyList.length : 0;
    return this.valueList[Symbol.iterator]();
  }

  private ensureKeyValueListsInitialized(): void {
    if (this.elementCount === 0) {
      this.keys();
      this.values();
    }
  }

  entries(): IterableIterator<[string, JsonNode]> {
    this.ensureKeyValueListsInitialized();
    return new EntryIterator(this.elementCount, this.keyList, this.valueList);
  }

  forEach(callbackfn: (value: JsonNode, key: string) => void): void {
    this.ensureKeyValueListsInitialized();
    for (let i = 0; i < this.elementCount; i++) {
        callbackfn(this.valueList[i], this.keyList[i]);
    }
  }
}

class ArrayEntryIterator implements IterableIterator<[number, JsonNode]> {
  private index: number;
  private size: number;
  private valueList: List<JsonNode>;

  constructor(size: number, valueList: List<JsonNode>) {
    this.index = 0;
    this.size = size;
    this.valueList = valueList;
  }

  next(): IteratorResult<[number, JsonNode]> {
    if (this.index < this.size) {
      return { value: [this.index, this.valueList[this.index++]], done: false };
    } else {
      return { value: undefined, done: true };
    }
  }

  [Symbol.iterator](): IterableIterator<[number, JsonNode]> {
    return this;
  }
}

export class JsonArrayImpl extends JsonNodeImpl implements JsonArray {
  valueList: List<JsonNode> = new List();
  elementCount: number = 0;

  constructor(rawJsonNode: RawJsonNode, initFlag? : boolean) {
    super(rawJsonNode, initFlag)
  }

  get(index: number): JsonNode {
    // 如果从未获取过 values
    if (this.elementCount === 0 || this.valueList.length === 0) {
      return this.getArrayValue(index);
    } else {
      if (index < 0 || index >= this.elementCount) {
        return new JsonNullImpl();
      }
      return this.valueList[index];
    }
  }

  getCapacity(): number {
    if (this.elementCount === 0) {
      this.elementCount = this.getElementCount();
    }
    return this.elementCount;
  }

  values(): IterableIterator<JsonNode> {
    if (this.valueList.length !== 0) {
      return this.valueList[Symbol.iterator]();
    }
    this.valueList = this.getArrayValues();
    this.elementCount = this.valueList.length;
    return this.valueList[Symbol.iterator]();
  }

  private ensureValueListInitialized(): void {
    if (this.elementCount === 0) {
      this.values();
    }
  }

  entries(): IterableIterator<[number, JsonNode]> {
    this.ensureValueListInitialized();
    return new ArrayEntryIterator(this.elementCount, this.valueList);
  }

  forEach(callbackfn: (value: JsonNode, index: number) => void): void {
    this.ensureValueListInitialized();
    for (let i = 0; i < this.elementCount; i++) {
      callbackfn(this.valueList[i], i);
    }
  }
}

export class JsonPrimitiveImpl extends JsonNodeImpl implements JsonPrimitive {
  constructor(value: boolean | number | string | bigint) {
    super(value);
  }

  boolean(defaultValue?: boolean | undefined): boolean;

  boolean(defaultValue: undefined): boolean | undefined;

  boolean(defaultValue: null): boolean | null;

  boolean(defaultValue?: (boolean | undefined) | undefined | null): boolean | null | undefined {
    if (typeof this.rawValue === 'boolean') {
      return this.rawValue;
    } else {
      return defaultValue;
    }
  }

  number(defaultValue?: number | undefined): number;

  number(defaultValue: undefined): number | undefined;

  number(defaultValue: null): number | null;

  number(defaultValue?: (number | undefined) | undefined | null): number | null | undefined {
    if (typeof this.rawValue === 'number') {
      return this.rawValue;
    } else {
      return defaultValue;
    }
  }

  string(defaultValue?: string | undefined): string;

  string(defaultValue: undefined): string | undefined;

  string(defaultValue: null): string | null;

  string(defaultValue?: (string | undefined) | undefined | null): string | null | undefined {
    if (typeof this.rawValue === 'string') {
      return this.rawValue;
    } else {
      return defaultValue;
    }
  }

  bigint(defaultValue?: bigint | undefined): bigint;

  bigint(defaultValue: undefined): bigint | undefined;

  bigint(defaultValue: null): bigint | null;

  bigint(defaultValue?: (bigint | undefined) | undefined | null): bigint | null | undefined {
    if (typeof this.rawValue === 'bigint') {
      return this.rawValue;
    } else {
      return defaultValue;
    }
  }

  PrimitiveType(): PrimitiveType {
    if (typeof this.rawValue === 'string') {
      return PrimitiveType.PRIMITIVE_STRING;
    } else if (typeof this.rawValue === 'number') {
      return PrimitiveType.PRIMITIVE_NUMBER;
    } else if (typeof this.rawValue === 'bigint') {
      return PrimitiveType.PRIMITIVE_BIGINT;
    } else if (typeof this.rawValue === 'boolean') {
      return PrimitiveType.PRIMITIVE_BOOLEAN;
    }
    throw new Error('Type Error. Method not allowed to use.');
  }
}

export class JsonNullImpl extends JsonNodeImpl implements JsonNull {
  constructor() {
    super(null);
  }
}