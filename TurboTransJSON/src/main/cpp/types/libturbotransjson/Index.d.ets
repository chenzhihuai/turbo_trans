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

export const registerObject: (key: string, value: ESObject) => void;
export const getObject: (key: string) => ESObject;

/**
 * Deserialize a JSON string into an ESObject object.
 * @note This function is internal to the serialization library.
 * @param json JSON-formatted string to be parsed.
 * @return An ESObject instance parsed from the input JSON data.
 */
export const parse: (json: string) => ESObject;

/**
 * Incrementally parse JSON data from an ArrayBuffer into an ESObject object.
 * @note This function is internal to the serialization library.
 * @param json ArrayBuffer containing JSON-encoded bytes.
 * @return An ESObject instance parsed from the input JSON data.
 */
export const parseInc: (json: ArrayBuffer) => ESObject;

/**
 * Asynchronous operation: incrementally parse JSON data from an ArrayBuffer into an ESObject object.
 * @note This function is internal to the serialization library.
 * @param json ArrayBuffer containing JSON-encoded bytes.
 * @return A Promise that resolves to an ESObject instance parsed from the input JSON data.
 */
export const parseIncAsync: (json: ArrayBuffer) => Promise<ESObject>;

/**
 * Serialize an ESObject object into a JSON string.
 * @note This function is internal to the serialization library.
 * @param obj The ESObject instance to be serialized.
 * @return A JSON-formatted string representing the given ESObject.
 */
export const stringify: (obj: ESObject) => string;

/**
 * Serialize an ESObject object into an ArrayBuffer.
 * @note This function is internal to the serialization library.
 * @param obj The ESObject instance to be serialized.
 * @return An ArrayBuffer containing the given ESObject.
 */
export const stringifyToBuffer: (obj: ESObject) => ArrayBuffer;

/**
 * Deserialize a JSON string into an ESObject object with options.
 * @note This function is internal to the serialization library.
 * @param json JSON-formatted string to be parsed.
 * @param options Bitwise flags that modify parse behavior.
 * @return An ESObject instance parsed from the input JSON data.
 */
export const parseWithOptions: (json: string, options: number) => ESObject;

/**
 * Incrementally parse JSON data from an ArrayBuffer into an ESObject object with options.
 * @note This function is internal to the serialization library.
 * @param json ArrayBuffer containing JSON-encoded bytes.
 * @param options Bitwise flags that modify parse behavior.
 * @return An ESObject instance parsed from the input JSON data.
 */
export const parseIncWithOptions: (json: ArrayBuffer, options: number) => ESObject;

/**
 * Asynchronous operation: incrementally parse JSON data from an ArrayBuffer into an ESObject object with options.
 * @note This function is internal to the serialization library.
 * @param json ArrayBuffer containing JSON-encoded bytes.
 * @param options Bitwise flags that modify parse behavior.
 * @return A Promise that resolves to an ESObject instance parsed from the input JSON data.
 */
export const parseIncAsyncWithOptions: (json: ArrayBuffer, options: number) => Promise<ESObject>;

/**
 * Serialize an ESObject object into a JSON string with options.
 * @note This function is internal to the serialization library.
 * @param obj The ESObject instance to be serialized.
 * @param options Bitwise flags that modify stringify behavior.
 * @return A JSON-formatted string representing the given ESObject.
 */
export const stringifyWithOptions: (obj: ESObject, options: number) => string;

/**
 * Serialize an ESObject object into an ArrayBuffer with options.
 * @note This function is internal to the serialization library.
 * @param obj The ESObject instance to be serialized.
 * @param options Bitwise flags that modify stringify behavior.
 * @return An ArrayBuffer containing the given ESObject.
 */
export const stringifyToBufferWithOptions: (obj: ESObject, options: number) => ArrayBuffer;

/**
 * Set an ESObject for cross-thread communication using a unique identifier within a category.
 * @note This function is used internally to set objects that need to be accessed across threads.
 * @param category A string representing the category or context for the cross-thread object.
 * @param key A string key within the given category that uniquely identifies the object.
 * @param crossThreadObject The ESObject instance to be set for cross-thread use.
 */
export const setCrossThreadObject: (category: string, key: string, crossThreadObject: ESObject) => void;

/**
 * Get a cross-thread ESObject using a unique identifier within a category.
 * @note This function is used internally to access an ESObject that was set for cross-thread communication.
 * @param category A string representing the category or context for the cross-thread object.
 * @param key A string key within the given category that uniquely identifies the object.
 * @return The ESObject instance associated with the given category and key.
 */
export const getCrossThreadObject: (category: string, key: string) => ESObject;

@Sendable
export class RawJsonNode {
  /**
   * Constructs a RawJsonNode instance.
   * @note This function is internal to the serialization library.
   * @param inputJson Optional JSON data. Can be a string or an ArrayBuffer containing encoded JSON bytes.
   */
  constructor(inputJson?: ArrayBuffer | string);

  /**
   * Deserialize json data into yyjson format data.
   * @note This function is internal to the serialization library.
   */
  decodeFromArrayBuffer(): void;

  /**
   * Asynchronous operation: Deserialize json data into yyjson format data.
   * @note This function is internal to the serialization library.
   */
  decodeFromArrayBufferAsync(): Promise<void>;

  /**
   * Retrieves the value at the specified JSON path.
   * @note This function is internal to the serialization library.
   * @param path JSON path string (for example: `"user.name"` or `"items[0].id"`).
   * @returns The value located at the specified path, which may be a primitive, RawJsonNode, null, or undefined.
   */
  at(path: string): number | string | bigint | boolean | RawJsonNode | null | undefined;

  /**
   * Gets all property names (keys) from the current JSON object node.
   * @note This function is internal to the serialization library.
   * @returns A List of string keys.
   */
  keys(): List<string>;

  /**
   * Gets all property values from current JSON object node.
   * @note This function is internal to the serialization library.
   * @returns A List of values (primitives or RawJsonNode). Returns an empty list if the node is not iterable.
   */
  values(): List<number | string | bigint | boolean | RawJsonNode | null | undefined>;

  /**
   * Retrieves a nested JSON object node by key.
   * @note This function is internal to the serialization library.
   * @param key The property key name.
   * @returns A RawJsonNode representing the object, or null/undefined if the key does not exist or is not an object.
   */
  getObject(key: string): RawJsonNode | null | undefined;

  /**
   * Retrieves a nested JSON array node by key.
   * @note This function is internal to the serialization library.
   * @param key The property key name.
   * @returns A RawJsonNode representing the array, or null/undefined if the key does not exist or is not an array.
   */
  getArray(key: string): RawJsonNode | null | undefined;

  /**
   * Retrieves an array element by index.
   * @note This function is internal to the serialization library.
   * @param idx The zero-based index.
   * @returns The element value at the specified index, or undefined if out of bounds.
   */
  getArrayValue(idx: number): number | string | bigint | boolean | RawJsonNode | null | undefined;

  /**
   * Retrieves all array elements as a list.
   * @note This function is internal to the serialization library.
   * @returns A List of all array values, or an empty list if the node is not an array.
   */
  getArrayValues(): List<number | string | bigint | boolean | RawJsonNode | null | undefined>;

  /**
   * Retrieves a string value by key.
   * @note This function is internal to the serialization library.
   * @param key The property key name.
   * @returns The string value if present and of string type, otherwise null or undefined.
   */
  getString(key: string): string | null | undefined;

  /**
   * Retrieves a numeric value by key.
   * @note This function is internal to the serialization library.
   * @param key The property key name.
   * @returns The number value if present and of number type, otherwise null or undefined.
   */
  getNumber(key: string): number | null | undefined;

  /**
   * Retrieves a bigint value by key.
   * @note This function is internal to the serialization library.
   * @param key The property key name.
   * @returns The bigint value if present and of bigint type, otherwise null or undefined.
   */
  getBigInt(key: string): bigint | null | undefined;

  /**
   * Retrieves a boolean value by key.
   * @note This function is internal to the serialization library.
   * @param key The property key name.
   * @returns The boolean value if present and of boolean type, otherwise null or undefined.
   */
  getBoolean(key: string): boolean | null | undefined;

  /**
   * Gets the number of elements in the current JSON array.
   * @note This function is internal to the serialization library.
   * @returns The element count, or null/undefined if the node is not an array.
   */
  elementCount(): number | null | undefined;

  /**
   * Gets the type of the current JSON node.
   * @note This function is internal to the serialization library.
   * @returns A numeric code representing the node type (see JsonNodeType enumeration).
   */
  getType(): number | null | undefined; // JsonNodeType

  /**
   * Gets the type of a value by key in an object node.
   * @note This function is internal to the serialization library.
   * @param key The property key name.
   * @returns A numeric code representing the value type, or null/undefined if the key does not exist.
   */
  getValueTypeByKey(key: string): number | null | undefined;

  /**
   * Gets the type of a value by index in an array node.
   * @note This function is internal to the serialization library.
   * @param idx The zero-based index.
   * @returns A numeric code representing the value type, or null/undefined if out of range.
   */
  getValueTypeByIndex(idx: number): number | null | undefined;

  /**
   * Checks whether the current object node contains a given key.
   * @note This function is internal to the serialization library.
   * @param key The property key name.
   * @returns True if the key exists in the object, false otherwise.
   */
  hasKey(key: string): boolean;

  /**
   * Converts the current JSON node to a JSON string.
   * @note This function is internal to the serialization library.
   * @returns A JSON-formatted string, or null/undefined if conversion fails.
   */
  toString(): string | null | undefined;

  /**
   * Converts the current JSON node to an ArrayBuffer.
   * @note This function is internal to the serialization library.
   * @returns An ArrayBuffer containing the serialized JSON data, or null/undefined if conversion fails.
   */
  toBuffer(): ArrayBuffer | null | undefined;

  /**
   * Retrieves a value from the current node by key.
   * @note This function is internal to the serialization library.
   * @param key The property key name, or null to return the current node value.
   * @returns The value associated with the given key, or undefined if not found.
   */
  getValue(key: string | null): number | string | bigint | boolean | RawJsonNode | null | undefined;

  /**
   * Converts the current node into an ESObject for further serialization or processing.
   * @note This function is internal to the serialization library.
   * @returns The ESObject instance representing the current JSON node.
   */
  toESObject(): ESObject;
}