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

import { SerializersModule, TypeKey } from '@hadss/turbo-trans-core';
import { lang } from '@kit.ArkTS';
import { TJSONImpl } from '../implementation/TJSONImpl';
import { JsonNode } from './JsonNode';

/**
 * @brief TurboTrans entry interface for JSON serialization.
 */
export interface ITJSON {

  /**
   * Options.
   */
  readonly options: Required<TJSONOptions>;

  /**
   * Serializers module.
   */
  readonly serializersModule: SerializersModule;

  /**
   * Serializes an object to a string using the serializer associated with the specified `typeKey`.
   *
   * @param { T } value - The object to be serialized.
   * @param { TypeKey<T> } typeKey - The type key corresponding to the `value` parameter, which indicates
   *   the type of the `value` and its generic parameter types.
   *   - When the `value` is of an `object` type with no generic parameters, the `typeKey` parameter can be omitted.
   * @returns { string } The serialized JSON string.
   * @see { SerializeStrategy.serialize  } - for additional error codes that may be thrown during value serialization.
   */
  encodeToString<T>(value: T, typeKey?: TypeKey<T>): string;

  /**
   * Serializes an object to an ArrayBuffer using the serializer associated with the specified `typeKey`.
   *
   * @param { T } value - The object to be serialized.
   * @param { TypeKey<T> } typeKey - The type key corresponding to the `value` parameter, which indicates
   *   the type of the `value` and its generic parameter types.
   *   - When the `value` is of an `object` type with no generic parameters, the `typeKey` parameter can be omitted.
   * @returns { ArrayBuffer } The serialized ArrayBuffer.
   * @see { SerializeStrategy.serialize  } - for additional error codes that may be thrown during value serialization.
   */
  encodeToBuffer<T>(value: T, typeKey?: TypeKey<T>): ArrayBuffer;

  /**
   * Deserializes an object from a JSON string using the serializer associated with the specified `typeKey`.
   *
   * @param { string } jsonString - The JSON string from which the object will be deserialized.
   * @param { TypeKey<T> } typeKey - The type key corresponding to the target object type, indicating the type of the resulting object and its generic parameter types.
   * @returns { T } The deserialized object.
   * @see { DeserializeStrategy.deserialize } - for additional error codes that may be thrown during JSON string deserialization.
   */
  decodeFromString<T>(jsonString: string, typeKey: TypeKey<T>): T;

  /**
   * Deserializes an object from a JSON ArrayBuffer using the serializer associated with the specified `typeKey`.
   *
   * @param { ArrayBuffer } buffer - The JSON ArrayBuffer from which the object will be deserialized.
   * @param { TypeKey<T> } typeKey - The type key corresponding to the target object type, indicating the type of the resulting object and its generic parameter types.
   * @returns { T } The deserialized object.
   * @see { DeserializeStrategy.deserialize } - for additional error codes that may be thrown during buffer deserialization.
   */
  decodeFromBuffer<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): T;

  /**
   * Deserializes an object from a JSON ArrayBuffer using the serializer associated with the specified `typeKey`.
   *
   * @param { ArrayBuffer } buffer - The JSON ArrayBuffer from which the object will be deserialized.
   * @param { TypeKey<T> } typeKey - The type key corresponding to the target object type, indicating the type of the resulting object and its generic parameter types.
   * @returns { Promise<T> } A promise that resolves to the deserialized object.
   * @see { DeserializeStrategy.deserialize } - for additional error codes that may be thrown during buffer deserialization.
   */
  decodeFromBufferAsync<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): Promise<T>;

  /**
   * Deserializes a JsonNode from a JSON string.
   *
   * @param { string } jsonString - The JSON string from which the JsonNode will be deserialized.
   * @returns { JsonNode } The deserialized JsonNode.
   * // todo by 叶宁 补充错误码@贺纪元
   */
  decodeToJsonNodeFromString(jsonString: string): JsonNode;

  /**
   * Deserializes a JsonNode from a JSON ArrayBuffer.
   *
   * @param { ArrayBuffer } buffer - The JSON ArrayBuffer from which the JsonNode will be deserialized.
   * @returns { JsonNode } The deserialized JsonNode.
   * // todo by 叶宁 补充错误码@贺纪元
   */
  decodeToJsonNodeFromBuffer(buffer: ArrayBuffer): JsonNode;

  /**
   * Deserializes an object from a JsonNode.
   *
   * @param { JsonNode } jsonNode - The JsonNode from which the object will be deserialized.
   * @param { TypeKey<T> } typeKey - The type key corresponding to the target object type, indicating the type of the resulting object and its generic parameter types.
   * @returns { T } The deserialized object.
   * @see { DeserializeStrategy.deserialize } - for additional error codes that may be thrown during JSON node deserialization.
   * // todo by 叶宁 补充错误码@贺纪元
   */
  decodeFromJsonNode<T>(jsonNode: JsonNode, typeKey: TypeKey<T>): T;

  /**
   * Converts a generated sendable version class object into its original class object.
   *
   * @param { lang.ISendable } generatedSendable - The generated sendable version class object to convert.
   * @returns { T } The original class object.
   * @throws { SerializationError } 1600 - Cannot convert a non-generated sendable object to origin class object.
   */
  toOrigin<T>(generatedSendable: lang.ISendable): T;
}

/**
 * @brief ITJSON instance with default options.
 */
export const TJSON: ITJSON = json();

/**
 * Build a new `ITJSON` instance with the specified options.
 * @param { TJSONOptions } options - The specified options.
 * @returns { ITJSON } The new `ITJSON` instance with the specified options.
 */
export function json(options: TJSONOptions = {}): ITJSON {
  return new TJSONImpl(options);
}

/**
 * @Brief TurboTrans options.
 */
export interface TJSONOptions {
  /**
   * Controls whether properties with `null` values are included in the serialized data.
   *
   * Note:
   * - This option only affects serialization.
   *
   * @default true
   */
  explicitNulls?: boolean;

  /**
   * Controls whether unknown properties in serialized data are ignored during deserialization.
   *
   * Behavior:
   * - If `true`: Unknown properties (not defined in the target type) are silently ignored.
   * - If `false`: Throws a `SerializationError` when unknown properties are encountered.
   *
   * Note:
   * - This option only affects deserialization.
   * - In `performance` mode: Always behaves as `true`.
   * - In `strict` mode: Respects the configured value.
   *
   * @default false
   */
  ignoreUnknownKeys?: boolean;

  /**
   * Controls whether to validate type compatibility during serialization.
   *
   * When a property's declared type conflicts with the actual value in the serialized data:
   * - If `true`: Throws a `SerializationError` to indicate the type mismatch.
   * - If `false`: Skips validation (no error thrown), allowing the property to retain the incompatible value.
   *
   * Note:
   * - This option only affects serialization.
   *
   * @default false
   */
  verifyType?: boolean;

  /**
   * When set to `true`, mismatched values in serialized data will be ignored during deserialization,
   * allowing the corresponding properties to use their default values (if available) instead of throwing an error.
   *
   * Specific scenarios where values are ignored:
   * - For enum-typed properties: If the serialized value is a string that doesn't exist in the target enum.
   * - For properties with non-nullable/non-undefined types: If the serialized value is `null`.
   *
   * Note:
   * - This option only affects deserialization.
   * - In `performance` mode: Always behaves as `false`.
   * - In `strict` mode: Respects the configured value.
   *
   * @default false
   */
  coerceInputValues?: boolean;

  /**
   * A module containing contextual serializer entries and polymorphic extension relationships.
   *
   * This module manages serializer contexts and the inheritance hierarchy for polymorphic types.
   *
   * Note:
   * - This option affects both serialization and deserialization.
   *
   * @default An empty serializers module
   */
  serializersModule?: SerializersModule;
}