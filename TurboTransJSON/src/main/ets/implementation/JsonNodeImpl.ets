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
import { RawJsonNode } from 'libturbotransjson.so';
import {
  JsonArray,
  JsonNode,
  JsonNodeType,
  JsonNull,
  JsonObject,
  JsonPrimitive,
  PrimitiveType
} from '../interface/JsonNode';
import buffer from '@ohos.buffer';
import {
  SerializationError,
  SerializationErrorCodes,
  TurboTransError,
  TurboTransLogger
} from '@hadss/turbo-trans-core';

enum NATIVE_TYPE {
  JSON_NODE_TYPE_STRING,
  JSON_NODE_TYPE_INT, // retain
  JSON_NODE_TYPE_UBIGINT,
  JSON_NODE_TYPE_BIGINT,
  JSON_NODE_TYPE_DOUBLE,
  JSON_NODE_TYPE_BOOLEAN,
  JSON_NODE_TYPE_ARRAY,
  JSON_NODE_TYPE_OBJECT,
  JSON_NODE_TYPE_NULL,
};

export class JsonNodeImpl implements JsonNode {
  public rawValue: RawJsonNode | boolean | number | string | bigint | null;
  // Whether the value has already been parsed at the native layer.
  private alreadyInit: boolean = false;
  private rawJsonNodeType: JsonNodeType | undefined;

  private changeRawValue(): void {
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      const type = this.rawValue.getType();
      if (type === null || type === undefined || type === NATIVE_TYPE.JSON_NODE_TYPE_NULL) {
        this.rawJsonNodeType = JsonNodeType.JSON_NULL;
        this.rawValue = null;
      } else if (type === NATIVE_TYPE.JSON_NODE_TYPE_ARRAY) {
        // If the node itself is an object or array, keep the rawValue as a RawJsonNode.
        this.rawJsonNodeType = JsonNodeType.JSON_ARRAY;
      } else if (type === NATIVE_TYPE.JSON_NODE_TYPE_OBJECT) {
        this.rawJsonNodeType = JsonNodeType.JSON_OBJECT;
      } else {
        // If the node itself is a primitive type, convert the rawValue to its primitive value.
        const value = this.rawValue.getValue(null);
        if (value === null || value === undefined) {
          this.rawJsonNodeType = JsonNodeType.JSON_NULL;
          this.rawValue = null;
        } else if (typeof value === 'string' || typeof value === 'bigint' || typeof value === 'boolean' ||
          typeof value === 'number') {
          this.rawJsonNodeType = JsonNodeType.JSON_PRIMITIVE;
          this.rawValue = value;
        }
      }
    } else if (this.rawValue === null) {
      this.rawJsonNodeType = JsonNodeType.JSON_NULL;
    } else {
      this.rawJsonNodeType = JsonNodeType.JSON_PRIMITIVE;
    }
  }

  private init(): void {
    if (typeof this.rawValue === 'object' && this.rawValue !== null && !this.alreadyInit) {
      this.rawValue.decodeFromArrayBuffer();
      this.alreadyInit = true;
    }
    if (this.rawJsonNodeType === undefined) {
      this.changeRawValue();
    }
  }

  constructor(rawValue: RawJsonNode | boolean | number | string | bigint | null, initFlag = true) {
    this.rawValue = rawValue;
    this.alreadyInit = initFlag;
  }

  getJsonNodeTypeStringValue(): string {
    if (this.rawJsonNodeType === undefined || this.rawJsonNodeType === JsonNodeType.JSON_NULL) {
      return 'JsonNull'
    } else if (this.rawJsonNodeType === JsonNodeType.JSON_ARRAY) {
      return 'JsonArray';
    } else if (this.rawJsonNodeType === JsonNodeType.JSON_OBJECT) {
      return 'JsonObject';
    } else {
      return 'JsonPrimitive';
    }
  }

  at(pointer: string): JsonNode {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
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
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  exists(): boolean {
    this.init();
    return this.rawValue !== null;
  }

  jsonPrimitive(): JsonPrimitive {
    this.init();
    if (typeof this.rawValue === 'string' || typeof this.rawValue === 'bigint' || typeof this.rawValue === 'boolean' ||
      typeof this.rawValue === 'number') {
      return new JsonPrimitiveImpl(this.rawValue);
    }
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  jsonObject(): JsonObject {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null && this.rawJsonNodeType === JsonNodeType.JSON_OBJECT) {
      return new JsonObjectImpl(this.rawValue);
    }
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  jsonArray(): JsonArray {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null && this.rawJsonNodeType === JsonNodeType.JSON_ARRAY) {
      return new JsonArrayImpl(this.rawValue);
    }
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  jsonNull(): JsonNull {
    this.init();
    if (this.rawValue === null) {
      return this;
    }
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  getObjectValue(key: string): JsonNode {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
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
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  getArrayValue(index: number): JsonNode {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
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
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  getArrayValues(): List<JsonNode> {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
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
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  getKeys(): List<string> {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      return this.rawValue.keys();
    }
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  getValues(): List<JsonNode> {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      const valueList: List<JsonNode> = new List();
      const values = this.rawValue.values();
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
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  hasKey(key: string): boolean {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      return this.rawValue.hasKey(key);
    }
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  getElementCount(): number {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      const elementCount = this.rawValue.elementCount();
      if (elementCount === null || elementCount === undefined) {
        return 0;
      } else {
        return elementCount;
      }
    }
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }

  jsonType(): JsonNodeType {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      const typeValue = this.rawJsonNodeType;
      if (typeValue === JsonNodeType.JSON_OBJECT || typeValue === JsonNodeType.JSON_ARRAY) {
        return typeValue;
      }
      TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
      throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
        `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
    } else if (typeof this.rawValue === 'string' || typeof this.rawValue === 'bigint' ||
      typeof this.rawValue === 'boolean' || typeof this.rawValue === 'number') {
      return JsonNodeType.JSON_PRIMITIVE;
    } else {
      return JsonNodeType.JSON_NULL;
    }
  }

  toString(): string {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      const str = this.rawValue.toString();
      if (str !== null && str !== undefined) {
        return str;
      }
      TurboTransLogger.error(TurboTransError.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE);
      throw new SerializationError(SerializationErrorCodes.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE,
        'The method execution resulted in an unexpected return value: undefined or null.');
    } else if (typeof this.rawValue === 'bigint' || typeof this.rawValue === 'boolean' ||
      typeof this.rawValue === 'number') {
      return this.rawValue.toString();
    } else if (typeof this.rawValue === 'string') {
      return this.rawValue;
    } else {
      return 'null';
    }
  }

  toBuffer(): ArrayBuffer {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      const buffer = this.rawValue.toBuffer();
      if (buffer !== null && buffer !== undefined) {
        return buffer;
      }
      TurboTransLogger.error(TurboTransError.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE);
      throw new SerializationError(SerializationErrorCodes.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE,
        'The method execution resulted in an unexpected return value: undefined or null.');
    } else if (typeof this.rawValue === 'bigint' || typeof this.rawValue === 'boolean' ||
      typeof this.rawValue === 'number') {
      return buffer.from(this.rawValue.toString(), 'utf8').buffer;
    } else if (typeof this.rawValue === 'string') {
      return buffer.from(this.rawValue, 'utf8').buffer;
    } else {
      return buffer.from('null', 'utf8').buffer;
    }
  }

  toPlainObject(): ESObject {
    this.init();
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      return this.rawValue.toESObject();
    } else {
      TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
      throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
        `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
    }
  }

  async toPlainObjectAsync(): Promise<ESObject> {
    if (typeof this.rawValue === 'object' && this.rawValue !== null) {
      if (!this.alreadyInit) {
        await this.rawValue.decodeFromArrayBufferAsync();
        this.alreadyInit = true;
      }
      if (this.rawJsonNodeType === undefined) {
        this.changeRawValue();
      }
      return this.rawValue.toESObject();
    } else {
      TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
      throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
        `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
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

  constructor(rawJsonNode: RawJsonNode, initFlag?: boolean) {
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

  constructor(rawJsonNode: RawJsonNode, initFlag?: boolean) {
    super(rawJsonNode, initFlag);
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

  booleanOrThrow(): boolean {
    if (typeof this.rawValue === 'boolean') {
      return this.rawValue;
    } else {
      TurboTransLogger.error(TurboTransError.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE);
      throw new SerializationError(SerializationErrorCodes.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE,
        'The method execution resulted in an unexpected return value: undefined or null.');
    }
  }

  boolean(defaultValue: boolean): boolean;

  boolean(defaultValue: undefined): boolean | undefined;

  boolean(defaultValue: null): boolean | null;

  boolean(defaultValue: boolean | undefined | null): boolean | null | undefined {
    if (typeof this.rawValue === 'boolean') {
      return this.rawValue;
    } else {
      return defaultValue;
    }
  }

  numberOrThrow(): number {
    if (typeof this.rawValue === 'number') {
      return this.rawValue;
    } else {
      TurboTransLogger.error(TurboTransError.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE);
      throw new SerializationError(SerializationErrorCodes.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE,
        'The method execution resulted in an unexpected return value: undefined or null.');
    }
  }

  number(defaultValue: number): number;

  number(defaultValue: undefined): number | undefined;

  number(defaultValue: null): number | null;

  number(defaultValue: number | undefined | null): number | null | undefined {
    if (typeof this.rawValue === 'number') {
      return this.rawValue;
    } else {
      return defaultValue;
    }
  }

  stringOrThrow(): string {
    if (typeof this.rawValue === 'string') {
      return this.rawValue;
    } else {
      TurboTransLogger.error(TurboTransError.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE);
      throw new SerializationError(SerializationErrorCodes.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE,
        'The method execution resulted in an unexpected return value: undefined or null.');
    }
  }

  string(defaultValue: string): string;

  string(defaultValue: undefined): string | undefined;

  string(defaultValue: null): string | null;

  string(defaultValue: string | undefined | null): string | null | undefined {
    if (typeof this.rawValue === 'string') {
      return this.rawValue;
    } else {
      return defaultValue;
    }
  }

  bigintOrThrow(): bigint {
    if (typeof this.rawValue === 'bigint') {
      return this.rawValue;
    } else {
      TurboTransLogger.error(TurboTransError.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE);
      throw new SerializationError(SerializationErrorCodes.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE,
        'The method execution resulted in an unexpected return value: undefined or null.');
    }
  }

  bigint(defaultValue: bigint): bigint;

  bigint(defaultValue: undefined): bigint | undefined;

  bigint(defaultValue: null): bigint | null;

  bigint(defaultValue: bigint | undefined | null): bigint | null | undefined {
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
    TurboTransLogger.error(TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, this.getJsonNodeTypeStringValue());
    throw new SerializationError(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
      `Method cannot be used because of an invalid JsonNode type: ${this.getJsonNodeTypeStringValue()}.`);
  }
}

export class JsonNullImpl extends JsonNodeImpl implements JsonNull {
  constructor() {
    super(null);
  }
}