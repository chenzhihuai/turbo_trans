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

/**
 * JsonNode type enum
 */
export enum JsonNodeType {
  JSON_OBJECT,
  JSON_ARRAY,
  JSON_PRIMITIVE,
  JSON_NULL
};

/**
 * JsonPrimitive type enum
 */
export enum PrimitiveType {
  PRIMITIVE_STRING,
  PRIMITIVE_NUMBER,
  PRIMITIVE_BIGINT,
  PRIMITIVE_BOOLEAN
};

/**
 * JsonNode interface
 */
export interface JsonNode {
  /**
   * Performs a JSON Pointer search.
   * This method can only be used with JsonObject and JsonArray types.
   * @param pointer
   * @returns
   */
  at(pointer: string): JsonNode;

  /**
   * Checks whether the JsonNode has a value.
   * @returns Returns false if the value is null; otherwise, returns true.
   */
  exists(): boolean;

  /**
   * Converts the JsonNode to a JsonPrimitive.
   * @returns Returns the JsonPrimitive if the type matches; otherwise, throws an exception.
   */
  jsonPrimitive(): JsonPrimitive;

  /**
   * Converts the JsonNode to a JsonObject.
   * @returns Returns the JsonObject if the type matches; otherwise, throws an exception.
   */
  jsonObject(): JsonObject;

  /**
   * Converts the JsonNode to a JsonArray.
   * @returns Returns the JsonArray if the type matches; otherwise, throws an exception.
   */
  jsonArray(): JsonArray;

  /**
   * Converts the JsonNode to a JsonNull.
   * @returns Returns the JsonNull if the type matches; otherwise, throws an exception.
   */
  jsonNull(): JsonNull;

  /**
   * Gets the JsonNodeType of the current JsonNode.
   *  JSON_OBJECT: Object type
   *  JSON_ARRAY: Array type
   *  JSON_PRIMITIVE: Primitive type, including number, bigint, string, and boolean
   *  JSON_NULL: Null type
   * @returns The JsonNodeType of this JsonNode.
   */
  jsonType(): JsonNodeType;

  /**
   * Prints the JsonNode in a formatted style.
   * @returns The formatted JSON string.
   */
  toString(): string;

  /**
   * Converts the JsonNode to an ArrayBuffer.
   * @returns The ArrayBuffer representation of this JsonNode.
   */
  toBuffer(): ArrayBuffer;

  /**
   * Deserializes the JsonNode into an ESObject.
   * @returns The ESObject deserialized from this JsonNode.
   */
  toPlainObject(): ESObject;

  /**
   * Asynchronous operation: Deserializes the JsonNode into an ESObject.
   * @returns The ESObject deserialized from this JsonNode.
   */
  toPlainObjectAsync(): Promise<ESObject>;
}

/**
 * Represents a JSON primitive node, which can be a number, bigint, string, or boolean.
 */
export interface JsonPrimitive extends JsonNode {
  /**
   * Gets the boolean value of this JsonPrimitive.
   * @returns The boolean value if the type matches; otherwise, throws an exception.
   */
  booleanOrThrow(): boolean;

  /**
   * Gets the boolean value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a boolean.
   * @returns The boolean value, or the specified default value if the type does not match.
   */
  boolean(defaultValue: boolean): boolean;

  /**
   * Gets the boolean value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a boolean.
   * @returns The boolean value, or undefined if the type does not match.
   */
  boolean(defaultValue: undefined): boolean | undefined;

  /**
   * Gets the boolean value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a boolean.
   * @returns The boolean value, or null if the type does not match.
   */
  boolean(defaultValue: null): boolean | null;

  /**
   * Gets the numeric value of this JsonPrimitive.
   * @returns The number value if the type matches; otherwise, throws an exception.
   */
  numberOrThrow(): number;

  /**
   * Gets the numeric value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a number.
   * @returns The number value, or the specified default value if the type does not match.
   */
  number(defaultValue: number): number;

  /**
   * Gets the numeric value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a number.
   * @returns The number value, or undefined if the type does not match.
   */
  number(defaultValue: undefined): number | undefined;

  /**
   * Gets the numeric value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a number.
   * @returns The number value, or null if the type does not match.
   */
  number(defaultValue: null): number | null;

  /**
   * Gets the string value of this JsonPrimitive.
   * @returns The string value if the type matches; otherwise, throws an exception.
   */
  stringOrThrow(): string;

  /**
   * Gets the string value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a string.
   * @returns The string value, or the specified default value if the type does not match.
   */
  string(defaultValue: string): string;

  /**
   * Gets the string value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a string.
   * @returns The string value, or undefined if the type does not match.
   */
  string(defaultValue: undefined): string | undefined;

  /**
   * Gets the string value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a string.
   * @returns The string value, or null if the type does not match.
   */
  string(defaultValue: null): string | null;

  /**
   * Gets the bigint value of this JsonPrimitive.
   * @returns The bigint value if the type matches; otherwise, throws an exception.
   */
  bigintOrThrow(): bigint;

  /**
   * Gets the bigint value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a bigint.
   * @returns The bigint value, or the specified default value if the type does not match.
   */
  bigint(defaultValue: bigint): bigint;

  /**
   * Gets the bigint value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a bigint.
   * @returns The bigint value, or undefined if the type does not match.
   */
  bigint(defaultValue: undefined): bigint | undefined;

  /**
   * Gets the bigint value of this JsonPrimitive.
   * @param defaultValue The default value to return if this node is not a bigint.
   * @returns The bigint value, or null if the type does not match.
   */
  bigint(defaultValue: null): bigint | null;

  /**
   * Gets the primitive type of this JsonPrimitive.
   * @returns The PrimitiveType that represents the type of this JsonPrimitive.
   */
  PrimitiveType(): PrimitiveType;
}

/**
 * Represents a JSON object node, which stores key–value pairs where keys are strings and values are JsonNode instances.
 */
export interface JsonObject extends JsonNode {
  /**
   * Determines whether the specified key exists in this JsonObject.
   * @param key The property name to check for existence.
   * @returns `true` if the key exists; otherwise, `false`.
   */
  has(key: string): boolean;

  /**
   * Retrieves the JsonNode associated with the specified key.
   * @param key The property name whose value is to be retrieved.
   * @returns The corresponding JsonNode if the key exists; otherwise, returns a JsonNull node.
   */
  get(key: string): JsonNode;

  /**
   * Returns an iterator that yields all keys contained in this JsonObject.
   * @returns An iterator over all property names as strings.
   */
  keys(): IterableIterator<string>;

  /**
   * Returns an iterator that yields all values contained in this JsonObject.
   * @returns An iterator over all values as JsonNode instances.
   */
  values(): IterableIterator<JsonNode>;

  /**
   * Returns an iterator that yields all key–value pairs contained in this JsonObject.
   * @returns An iterator of [key, value] tuples where `key` is a string and `value` is a JsonNode.
   */
  entries(): IterableIterator<[string, JsonNode]>;

  /**
   * Executes a provided callback function once for each key–value pair in this JsonObject.
   * @param callbackfn A function that is called for each entry. Receives the value and the key as arguments.
   */
  forEach(callbackfn: (value: JsonNode, key: string) => void): void;
}

/**
 * Represents a JSON array node, which stores an collection of JsonNode elements.
 */
export interface JsonArray extends JsonNode {
  /**
   * Retrieves the JsonNode at the specified index in this JsonArray.
   * @param index The zero-based index of the element to retrieve.
   * @returns The JsonNode at the given index. If the index is out of range, an exception may be thrown.
   */
  get(index: number): JsonNode;

  /**
   * Gets the total number of elements contained in this JsonArray.
   * @returns The number of elements in the array.
   */
  getCapacity(): number;

  /**
   * Returns an iterator that yields all elements contained in this JsonArray.
   * @returns An iterator over all values as JsonNode instances.
   */
  values(): IterableIterator<JsonNode>;

  /**
   * Returns an iterator that yields all index–value pairs contained in this JsonArray.
   * @returns An iterator of [index, value] tuples, where `index` is a number and `value` is a JsonNode.
   */
  entries(): IterableIterator<[number, JsonNode]>;

  /**
   * Executes a provided callback function once for each element in this JsonArray.
   * @param callbackfn A function that is called for each element. Receives the value and the index as arguments.
   */
  forEach(callbackfn: (value: JsonNode, index: number) => void): void;
}

/**
 * Represents a JSON null node, corresponding to the `null` value in JSON.
 */
export interface JsonNull extends JsonNode {}