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
  JsonUndefined,
  JsonNodeType,
  PrimitiveType
} from '../../interface/JsonNode'

export class JsonNodeImpl implements JsonNode {
  public rawValue: RawJsonNode | boolean | number | string | bigint | null | undefined;

  constructor(rawValue: RawJsonNode | boolean | number | string | bigint | null | undefined,
                alreadyInit: boolean = true) {
    this.rawValue = rawValue;
    if (!alreadyInit && this.rawValue instanceof RawJsonNode) {
      this.rawValue.decodeFromArrayBuffer();
    }
  }

  at(pointer: string): JsonNode {
    if (this.rawValue instanceof RawJsonNode) {
      const newJsonNode = this.rawValue.at(pointer);
      if (newJsonNode == null) {
        // TODO，目前没能力区分二者，只能都处理为 undefined
        return new JsonUndefinedImpl();
      } else if (newJsonNode == undefined) {
        return new JsonUndefinedImpl();
      }
      return new JsonNodeImpl(newJsonNode);
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  exists(): boolean {
    return this.rawValue != null && this.rawValue != undefined;
  }

  jsonPrimitive(): JsonPrimitive {
    if (typeof this.rawValue == 'string' || typeof this.rawValue == 'bigint' || typeof this.rawValue == 'boolean' ||
          typeof this.rawValue == 'number') {
      return new JsonPrimitiveImpl(this.rawValue);
    }
    throw new Error('Type Error.');
  }

  jsonObject(): JsonObject {
    if (this.rawValue instanceof RawJsonNode) {
      if (this.rawValue.getType() == 7) {
        return new JsonObjectImpl(this.rawValue);
      } else {
        throw new Error('Type Error.');
      }
    }
    throw new Error('Type Error.');
  }

  jsonArray(): JsonArray {
    if (this.rawValue instanceof RawJsonNode) {
      if (this.rawValue.getType() == 6) {
        return new JsonArrayImpl(this.rawValue);
      } else {
        throw new Error('Type Error.');
      }
    }
    throw new Error('Type Error.');
  }

  jsonNull(): JsonNull {
    // undefined == null 为 true
    if (this.rawValue == null) {
      return new JsonNullImpl();
    }
    throw new Error('Type Error.');
  }

  jsonUndefined(): JsonUndefined {
    if (this.rawValue == undefined) {
      return new JsonUndefinedImpl();
    }
    throw new Error('Type Error.');
  }

  getObjectValue(key: string): JsonNode {
    if (this.rawValue instanceof RawJsonNode) {
      const value = this.rawValue.getValue(key);
      if (value == null) {
        // TODO，目前没能力区分二者，只能都处理为 undefined
        return new JsonUndefinedImpl();
      } else if (value == undefined) {
        return new JsonUndefinedImpl();
      } else if (typeof value == 'string' || typeof value == 'bigint' || typeof value == 'boolean' ||
                  typeof value == 'number') {
        return new JsonPrimitiveImpl(value);
      } else {
        return new JsonNodeImpl(value);
      }
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  getArrayValue(index: number): JsonNode {
    if (this.rawValue instanceof RawJsonNode) {
      const value = this.rawValue.getArrayValue(index);
      if (value == null) {
        // TODO，目前没能力区分二者，只能都处理为 undefined
        return new JsonUndefinedImpl();
      } else if (value == undefined) {
        return new JsonUndefinedImpl();
      } else if (typeof value == 'string' || typeof value == 'bigint' || typeof value == 'boolean' ||
                  typeof value == 'number') {
        return new JsonPrimitiveImpl(value);
      } else {
        return new JsonNodeImpl(value);
      }
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  keys(): List<string> {
    if (this.rawValue instanceof RawJsonNode) {
      return this.rawValue.keys();
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  values(): List<JsonNode> {
    if (this.rawValue instanceof RawJsonNode) {
      const valueList: List<JsonNode> = new List();
      const values = this.rawValue.values();
      for (let value of values) {
        if (value instanceof RawJsonNode) {
          valueList.add(new JsonNodeImpl(value, true));
        } else if (typeof value == 'string' || typeof value == 'bigint' || typeof value == 'boolean' ||
                    typeof value == 'number') {
          valueList.add(new JsonPrimitiveImpl(value));
        } else if (value == null){
          // TODO，目前没能力区分二者，只能都处理为 undefined
          valueList.add(new JsonUndefinedImpl());
        } else {
          valueList.add(new JsonUndefinedImpl());
        }
      }
      return valueList;
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  hasKey(key: string): boolean {
    if (this.rawValue instanceof RawJsonNode) {
      return this.rawValue.hasKey(key);
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  getElementCount(): number {
    if (this.rawValue instanceof RawJsonNode) {
      const elementCount = this.rawValue.elementCount();
      if (elementCount == null) {
        return 0;
      } else {
        return elementCount;
      }
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  jsonType(): JsonNodeType {
    if (this.rawValue instanceof RawJsonNode) {
      const typeValue = this.rawValue.getType();
      if (typeValue == 7) {
        return JsonNodeType.JSON_OBJECT;
      } else if (typeValue == 6) {
        return JsonNodeType.JSON_ARRAY;
      } else {
        return JsonNodeType.JSON_UNDEFINED;
      }
    } else if (typeof this.rawValue == 'string' || typeof this.rawValue == 'bigint' ||
      typeof this.rawValue == 'boolean' || typeof this.rawValue == 'number') {
      return JsonNodeType.JSON_PRIMITIVE;
    } else if (this.rawValue == null) {
      // TODO，目前没能力区分二者，只能都处理为 undefined
      return JsonNodeType.JSON_UNDEFINED;
    } else {
      return JsonNodeType.JSON_UNDEFINED;
    }
  }

  toString(): string {
    if (this.rawValue instanceof RawJsonNode) {
      const str = this.rawValue.toString();
      if (str != null) {
        return str;
      }
      throw new Error('Error. toString failed.');
    } else if (typeof this.rawValue == 'bigint' || typeof this.rawValue == 'boolean' ||
      typeof this.rawValue == 'number') {
      return this.rawValue.toString();
    } else if (typeof this.rawValue == 'string') {
      return this.rawValue;
    } else if (this.rawValue == undefined) {
      return 'undefined';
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

class JsonObjectImpl implements JsonObject {
  private jsonNodeImpl: JsonNodeImpl;
  elementCount: number = 0;
  private keyList: List<string> = new List();
  private valueList: List<JsonNode> = new List();

  size: number = 0;   // 弃用

  constructor(rawJsonnode: RawJsonNode, initFlag? : boolean) {
    this.jsonNodeImpl = new JsonNodeImpl(rawJsonnode, initFlag);
  }

  get(key: string): JsonNode {
    // 如果从未获取过 keys 和 values
    if (this.elementCount == 0) {
      return this.jsonNodeImpl.getObjectValue(key);
    } else {
      let index = -1;
      for (let i = 0; i < this.elementCount; i++) {
        if (this.keyList[i] == key) {
          index = i;
          break;
        }
      }
      if (index == -1) {
        // TODO，目前没能力区分二者，只能都处理为 undefined
        return new JsonUndefinedImpl();
      }
      return this.valueList[index];
    }
  }

  has(key: string): boolean {
    if (this.keyList.length == 0) {
      return this.jsonNodeImpl.hasKey(key);
    } else {
      for (let i = 0; i < this.keyList.length; i++) {
        if (this.keyList[i] == key) {
          return true;
        }
      }
      return false;
    }
  }

  keys(): IterableIterator<string> {
    if (this.keyList.length != 0) {
      return this.keyList[Symbol.iterator]();
    }

    this.keyList = this.jsonNodeImpl.keys();
    this.elementCount = this.keyList.length == this.valueList.length ? this.keyList.length : 0;
    this.size = this.elementCount;
    return this.keyList[Symbol.iterator]();
  }

  values(): IterableIterator<JsonNode> {
    if (this.valueList.length != 0) {
      return this.valueList[Symbol.iterator]();
    }
    this.valueList = this.jsonNodeImpl.values();
    this.elementCount = this.keyList.length == this.valueList.length ? this.keyList.length : 0;
    this.size = this.elementCount;
    return this.valueList[Symbol.iterator]();
  }

  private ensureKeyValueListsInitialized(): void {
    if (this.elementCount == 0) {
      this.keys();
      this.values();
    }
  }

  forEach(callbackfn: (value: JsonNode, key: string, map: ReadonlyMap<string, JsonNode>) => void, thisArg?: ESObject): void {
    this.ensureKeyValueListsInitialized();

    const map = new Map<string, JsonNode>();
    for (let i = 0; i < this.elementCount; i++) {
      map.set(this.keyList[i], this.valueList[i]);
    }

    for (let i = 0; i < this.elementCount; i++) {
      if (thisArg) {
        callbackfn.bind(thisArg)(this.valueList[i], this.keyList[i], map);
      } else {
        callbackfn(this.valueList[i], this.keyList[i], map);
      }
    }
  }

  entries(): IterableIterator<[string, JsonNode]> {
    this.ensureKeyValueListsInitialized();
    return new EntryIterator(this.elementCount, this.keyList, this.valueList);
  }

  [Symbol.iterator](): IterableIterator<[string, JsonNode]> {
    return this.entries();
  }

  at(pointer: string): JsonNode {
    return this.jsonNodeImpl.at(pointer);
  }

  exists(): boolean {
    return this.jsonNodeImpl.exists();
  }

  jsonPrimitive(): JsonPrimitive {
    return this.jsonNodeImpl.jsonPrimitive();
  }

  jsonObject(): JsonObject {
    return this.jsonNodeImpl.jsonObject();
  }

  jsonArray(): JsonArray {
    return this.jsonNodeImpl.jsonArray();
  }

  jsonNull(): JsonNull {
    return this.jsonNodeImpl.jsonNull();
  }

  jsonUndefined(): JsonUndefined {
    return this.jsonNodeImpl.jsonUndefined();
  }

  jsonType(): JsonNodeType {
    return this.jsonNodeImpl.jsonType();
  }

  toString(): string {
    return this.jsonNodeImpl.toString();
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

export class JsonArrayImpl extends Array<JsonNode> implements JsonArray {
  private jsonNodeImpl: JsonNodeImpl;

  elementCount: number = 0;

  valueList: List<JsonNode> = new List();

  constructor(rawJsonNode: RawJsonNode, initFlag? : boolean) {
    super();
    this.jsonNodeImpl = new JsonNodeImpl(rawJsonNode, initFlag);
  }

  get(index: number): JsonNode {
    // 如果从未获取过 values
    if (this.elementCount == 0 || this.valueList.length == 0) {
      return this.jsonNodeImpl.getArrayValue(index);
    } else {
      if (index < 0 || index >= this.elementCount) {
        return new JsonUndefinedImpl();
      }
      return this.valueList[index];
    }
  }

  getCapacity(): number {
    if (this.elementCount == 0) {
      this.elementCount = this.jsonNodeImpl.getElementCount();
    }
    return this.elementCount;
  }

  values(): IterableIterator<JsonNode> {
    if (this.valueList.length != 0) {
      return this.valueList[Symbol.iterator]();
    }

    this.elementCount = this.jsonNodeImpl.getElementCount();
    for (let i = 0; i < this.elementCount; i++) {
      const value = this.jsonNodeImpl.getArrayValue(i);
      this.valueList.add(value);
    }

    return this.valueList[Symbol.iterator]();
  }

  private ensureValueListInitialized(): void {
    if (this.elementCount == 0) {
      this.values();
    }
  }

  entries(): IterableIterator<[number, JsonNode]> {
    this.ensureValueListInitialized();
    return new ArrayEntryIterator(this.length, this.valueList);
  }

  at(pointer: string): JsonNode {
    return this.jsonNodeImpl.at(pointer);
  }

  exists(): boolean {
    return this.jsonNodeImpl.exists();
  }

  jsonPrimitive(): JsonPrimitive {
    return this.jsonNodeImpl.jsonPrimitive();
  }

  jsonObject(): JsonObject {
    return this.jsonNodeImpl.jsonObject();
  }

  jsonArray(): JsonArray {
    return this.jsonNodeImpl.jsonArray();
  }

  jsonNull(): JsonNull {
    return this.jsonNodeImpl.jsonNull();
  }

  jsonUndefined(): JsonUndefined {
    return this.jsonNodeImpl.jsonUndefined();
  }

  jsonType(): JsonNodeType {
    return this.jsonNodeImpl.jsonType();
  }

  toString(): string {
    return this.jsonNodeImpl.toString();
  }
}

export class JsonPrimitiveImpl implements JsonPrimitive {
  private jsonNodeImpl: JsonNodeImpl;

  constructor(value: boolean | number | string | bigint) {
    this.jsonNodeImpl = new JsonNodeImpl(value);
  }

  boolean(defaultValue?: boolean | undefined): boolean;

  boolean(defaultValue: undefined): boolean | undefined;

  boolean(defaultValue: null): boolean | null;

  boolean(defaultValue?: (boolean | undefined) | undefined | null): boolean | null | undefined {
    if (typeof this.jsonNodeImpl.rawValue == 'boolean') {
      return this.jsonNodeImpl.rawValue;
    } else {
      return defaultValue;
    }
  }

  number(defaultValue?: number | undefined): number;

  number(defaultValue: undefined): number | undefined;

  number(defaultValue: null): number | null;

  number(defaultValue?: (number | undefined) | undefined | null): number | null | undefined {
    if (typeof this.jsonNodeImpl.rawValue == 'number') {
      return this.jsonNodeImpl.rawValue;
    } else {
      return defaultValue;
    }
  }

  string(defaultValue?: string | undefined): string;

  string(defaultValue: undefined): string | undefined;

  string(defaultValue: null): string | null;

  string(defaultValue?: (string | undefined) | undefined | null): string | null | undefined {
    if (typeof this.jsonNodeImpl.rawValue == 'string') {
      return this.jsonNodeImpl.rawValue;
    } else {
      return defaultValue;
    }
  }

  bigint(defaultValue?: bigint | undefined): bigint;

  bigint(defaultValue: undefined): bigint | undefined;

  bigint(defaultValue: null): bigint | null;

  bigint(defaultValue?: (bigint | undefined) | undefined | null): bigint | null | undefined {
    if (typeof this.jsonNodeImpl.rawValue == 'bigint') {
      return this.jsonNodeImpl.rawValue;
    } else {
      return defaultValue;
    }
  }

  PrimitiveType(): PrimitiveType {
    if (typeof this.jsonNodeImpl.rawValue == 'string') {
      return PrimitiveType.PRIMITIVE_STRING;
    } else if (typeof this.jsonNodeImpl.rawValue == 'number') {
      return PrimitiveType.PRIMITIVE_NUMBER;
    } else if (typeof this.jsonNodeImpl.rawValue == 'bigint') {
      return PrimitiveType.PRIMITIVE_BIGINT;
    } else if (typeof this.jsonNodeImpl.rawValue == 'boolean') {
      return PrimitiveType.PRIMITIVE_BOOLEAN;
    }
    throw new Error('Type Error. Method not allowed to use.');
  }

  at(pointer: string): JsonNode {
    return this.jsonNodeImpl.at(pointer);
  }

  exists(): boolean {
    return this.jsonNodeImpl.exists();
  }

  jsonPrimitive(): JsonPrimitive {
    return this.jsonNodeImpl.jsonPrimitive();
  }

  jsonObject(): JsonObject {
    return this.jsonNodeImpl.jsonObject();
  }

  jsonArray(): JsonArray {
    return this.jsonNodeImpl.jsonArray();
  }

  jsonNull(): JsonNull {
    return this.jsonNodeImpl.jsonNull();
  }

  jsonUndefined(): JsonUndefined {
    return this.jsonNodeImpl.jsonUndefined();
  }

  jsonType(): JsonNodeType {
    return this.jsonNodeImpl.jsonType();
  }

  toString(): string {
    return this.jsonNodeImpl.toString();
  }
}

export class JsonNullImpl implements JsonNull {
  private jsonNodeImpl: JsonNodeImpl;

  constructor() {
    this.jsonNodeImpl = new JsonNodeImpl(null);
  }

  at(pointer: string): JsonNode {
    return this.jsonNodeImpl.at(pointer);
  }

  exists(): boolean {
    return this.jsonNodeImpl.exists();
  }

  jsonPrimitive(): JsonPrimitive {
    return this.jsonNodeImpl.jsonPrimitive();
  }

  jsonObject(): JsonObject {
    return this.jsonNodeImpl.jsonObject();
  }

  jsonArray(): JsonArray {
    return this.jsonNodeImpl.jsonArray();
  }

  jsonNull(): JsonNull {
    return this.jsonNodeImpl.jsonNull();
  }

  jsonUndefined(): JsonUndefined {
    return this.jsonNodeImpl.jsonUndefined();
  }

  jsonType(): JsonNodeType {
    return this.jsonNodeImpl.jsonType();
  }

  toString(): string {
    return this.jsonNodeImpl.toString();
  }

}

export class JsonUndefinedImpl implements JsonUndefined {
  private jsonNodeImpl: JsonNodeImpl;

  constructor() {
    this.jsonNodeImpl = new JsonNodeImpl(undefined);
  }

  at(pointer: string): JsonNode {
    return this.jsonNodeImpl.at(pointer);
  }

  exists(): boolean {
    return this.jsonNodeImpl.exists();
  }

  jsonPrimitive(): JsonPrimitive {
    return this.jsonNodeImpl.jsonPrimitive();
  }

  jsonObject(): JsonObject {
    return this.jsonNodeImpl.jsonObject();
  }

  jsonArray(): JsonArray {
    return this.jsonNodeImpl.jsonArray();
  }

  jsonNull(): JsonNull {
    return this.jsonNodeImpl.jsonNull();
  }

  jsonUndefined(): JsonUndefined {
    return this.jsonNodeImpl.jsonUndefined();
  }

  jsonType(): JsonNodeType {
    return this.jsonNodeImpl.jsonType();
  }

  toString(): string {
    return this.jsonNodeImpl.toString();
  }
}