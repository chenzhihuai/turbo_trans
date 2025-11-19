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
   * @param { TypeKey } typeKey - The type key corresponding to the `value` parameter, which indicates
   *   the type of the `value` and its generic parameter types.
   *   - When the `value` is of an `object` type with no generic parameters, the `typeKey` parameter can be omitted.
   * @returns { string } The serialized JSON string.
   * @throws { SerializationError } 1000 - Internal Error.
   * @throws { SerializationError } 1002 - No type information was provided for type without a constructor
   * (e.g. primitive types) during serialization.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1100 - Encounter invalid enum value during serialization.
   * @throws { SerializationError } 1111 - Cannot encode or decode a non-primitive kind key
   * when `allowStructureTypeKey` option is off.
   * @throws { SerializationError } 1112 - Indicates that the number of elements in the tuple data to be serialized
   * exceeds the number of available element serializers in the tuple serializer.
   * @throws { SerializationError } 1300 - Sub type is not registered within the scope of polymorphic root type.
   * @throws { SerializationError } 1301 - Cannot add polymorphic type mark on non-object serialized data
   * during serialization.
   * @throws { SerializationError } 1400 - Invalid union type value detected during serialization or deserialization.
   * By now, we can only handle primitive type and non-generic class type.
   * @throws { SerializationError } 1401 - Cannot process with any member of the union type
   * during serialization or deserialization.
   */
  toString<T>(value: T, typeKey?: TypeKey): string;

  /**
   * Serializes an object to an ArrayBuffer using the serializer associated with the specified `typeKey`.
   *
   * @param { T } value - The object to be serialized.
   * @param { TypeKey } typeKey - The type key corresponding to the `value` parameter, which indicates
   *   the type of the `value` and its generic parameter types.
   *   - When the `value` is of an `object` type with no generic parameters, the `typeKey` parameter can be omitted.
   * @returns { ArrayBuffer } The serialized ArrayBuffer.
   * @throws { SerializationError } 1000 - Internal Error.
   * @throws { SerializationError } 1002 - No type information was provided for type without a constructor
   * (e.g. primitive types) during serialization.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1100 - Encounter invalid enum value during serialization.
   * @throws { SerializationError } 1111 - Cannot encode or decode a non-primitive kind key
   * when `allowStructureTypeKey` option is off.
   * @throws { SerializationError } 1112 - Indicates that the number of elements in the tuple data to be serialized
   * exceeds the number of available element serializers in the tuple serializer.
   * @throws { SerializationError } 1300 - Sub type is not registered within the scope of polymorphic root type.
   * @throws { SerializationError } 1301 - Cannot add polymorphic type mark on non-object serialized data
   * during serialization.
   * @throws { SerializationError } 1400 - Invalid union type value detected during serialization or deserialization.
   * By now, we can only handle primitive type and non-generic class type.
   * @throws { SerializationError } 1401 - Cannot process with any member of the union type
   * during serialization or deserialization.
   */
  toBuffer<T>(value: T, typeKey?: TypeKey): ArrayBuffer;

  /**
   * Deserializes an object from a JSON string using the serializer associated with the specified `typeKey`.
   *
   * @param { string } jsonString - The JSON string from which the object will be deserialized.
   * @param { TypeKey } typeKey - The type key corresponding to the target object type,
   * indicating the type of the resulting object and its generic parameter types.
   * @returns { T } The deserialized object.
   * @throws { SerializationError } 1000 - Internal Error.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1101 - Encounter invalid enum member during deserialization.
   * @throws { SerializationError } 1110 - Map key type mismatch during deserialization.
   * @throws { SerializationError } 1111 - Cannot encode or decode a non-primitive kind key
   * when `allowStructureTypeKey` option is off.
   * @throws { SerializationError } 1113 - Indicating that the number of elements in the serialized tuple data
   * exceeds the number of available element serializers in the tuple serializer.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   * @throws { SerializationError } 1201 - Indicates the decoded value cannot be converted to `bigint`
   * despite having a compatible type.
   * @throws { SerializationError } 1300 - Sub type is not registered within the scope of polymorphic root type.
   * @throws { SerializationError } 1302 - Cannot read polymorphic type mark on non-object serialized data
   * during deserialization.
   * @throws { SerializationError } 1303 - Polymorphic type mark is missing in the serialized data
   * during deserialization.
   * @throws { SerializationError } 1304 - Polymorphic type mark is not valid.
   * @throws { SerializationError } 1400 - Invalid union type value detected during serialization or deserialization.
   * By now, we can only handle primitive type and non-generic class type.
   * @throws { SerializationError } 1401 - Cannot process with any member of the union type
   * during serialization or deserialization.
   * @throws { SerializationError } 1402 - Union type mark is missing in the serialized data.
   * @throws { SerializationError } 1403 - Serializer entry for union type mark value is not registered.
   * @throws { SerializationError } 1404 - Cannot deserialize union type mark value's corresponding type via union type.
   * @throws { SerializationError } 1500 - Cannot begin structure on a non-structure kind
   * during deserialization in `strict` mode.
   * @throws { SerializationError } 1501 - Encountered unknown key during deserialization in `strict` mode
   * when `ignoreUnknownKeys` option is off.
   * @throws { SerializationError } 1502 - Required property is not found in serialized data
   * during deserialization in `strict` mode.
   */
  fromString<T>(jsonString: string, typeKey: TypeKey): T;

  /**
   * Deserializes an object from a JSON ArrayBuffer using the serializer associated with the specified `typeKey`.
   *
   * @param { ArrayBuffer } buffer - The JSON ArrayBuffer from which the object will be deserialized.
   * @param { TypeKey } typeKey - The type key corresponding to the target object type,
   * indicating the type of the resulting object and its generic parameter types.
   * @returns { T } The deserialized object.
   * @throws { SerializationError } 1000 - Internal Error.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1101 - Encounter invalid enum member during deserialization.
   * @throws { SerializationError } 1110 - Map key type mismatch during deserialization.
   * @throws { SerializationError } 1111 - Cannot encode or decode a non-primitive kind key
   * when `allowStructureTypeKey` option is off.
   * @throws { SerializationError } 1113 - Indicating that the number of elements in the serialized tuple data
   * exceeds the number of available element serializers in the tuple serializer.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   * @throws { SerializationError } 1201 - Indicates the decoded value cannot be converted to `bigint`
   * despite having a compatible type.
   * @throws { SerializationError } 1300 - Sub type is not registered within the scope of polymorphic root type.
   * @throws { SerializationError } 1302 - Cannot read polymorphic type mark on non-object serialized data
   * during deserialization.
   * @throws { SerializationError } 1303 - Polymorphic type mark is missing in the serialized data
   * during deserialization.
   * @throws { SerializationError } 1304 - Polymorphic type mark is not valid.
   * @throws { SerializationError } 1400 - Invalid union type value detected during serialization or deserialization.
   * By now, we can only handle primitive type and non-generic class type.
   * @throws { SerializationError } 1401 - Cannot process with any member of the union type
   * during serialization or deserialization.
   * @throws { SerializationError } 1402 - Union type mark is missing in the serialized data.
   * @throws { SerializationError } 1403 - Serializer entry for union type mark value is not registered.
   * @throws { SerializationError } 1404 - Cannot deserialize union type mark value's corresponding type via union type.
   * @throws { SerializationError } 1500 - Cannot begin structure on a non-structure kind
   * during deserialization in `strict` mode.
   * @throws { SerializationError } 1501 - Encountered unknown key during deserialization in `strict` mode
   * when `ignoreUnknownKeys` option is off.
   * @throws { SerializationError } 1502 - Required property is not found in serialized data
   * during deserialization in `strict` mode.
   */
  fromBuffer<T>(buffer: ArrayBuffer, typeKey: TypeKey): T;

  /**
   * Deserializes an object from a JSON ArrayBuffer using the serializer associated with the specified `typeKey`.
   *
   * @param { ArrayBuffer } buffer - The JSON ArrayBuffer from which the object will be deserialized.
   * @param { TypeKey } typeKey - The type key corresponding to the target object type,
   * indicating the type of the resulting object and its generic parameter types.
   * @returns { Promise<T> } A promise that resolves to the deserialized object.
   * @throws { SerializationError } 1000 - Internal Error.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1101 - Encounter invalid enum member during deserialization.
   * @throws { SerializationError } 1110 - Map key type mismatch during deserialization.
   * @throws { SerializationError } 1111 - Cannot encode or decode a non-primitive kind key
   * when `allowStructureTypeKey` option is off.
   * @throws { SerializationError } 1113 - Indicating that the number of elements in the serialized tuple data
   * exceeds the number of available element serializers in the tuple serializer.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   * @throws { SerializationError } 1201 - Indicates the decoded value cannot be converted to `bigint`
   * despite having a compatible type.
   * @throws { SerializationError } 1300 - Sub type is not registered within the scope of polymorphic root type.
   * @throws { SerializationError } 1302 - Cannot read polymorphic type mark on non-object serialized data
   * during deserialization.
   * @throws { SerializationError } 1303 - Polymorphic type mark is missing in the serialized data
   * during deserialization.
   * @throws { SerializationError } 1304 - Polymorphic type mark is not valid.
   * @throws { SerializationError } 1400 - Invalid union type value detected during serialization or deserialization.
   * By now, we can only handle primitive type and non-generic class type.
   * @throws { SerializationError } 1401 - Cannot process with any member of the union type
   * during serialization or deserialization.
   * @throws { SerializationError } 1402 - Union type mark is missing in the serialized data.
   * @throws { SerializationError } 1403 - Serializer entry for union type mark value is not registered.
   * @throws { SerializationError } 1404 - Cannot deserialize union type mark value's corresponding type via union type.
   * @throws { SerializationError } 1500 - Cannot begin structure on a non-structure kind
   * during deserialization in `strict` mode.
   * @throws { SerializationError } 1501 - Encountered unknown key during deserialization in `strict` mode
   * when `ignoreUnknownKeys` option is off.
   * @throws { SerializationError } 1502 - Required property is not found in serialized data
   * during deserialization in `strict` mode.
   */
  fromBufferAsync<T>(buffer: ArrayBuffer, typeKey: TypeKey): Promise<T>;

  /**
   * Deserializes a JsonNode from a JSON string.
   *
   * @param { string } jsonString - The JSON string from which the JsonNode will be deserialized.
   * @returns { JsonNode } The deserialized JsonNode.
   * @throws { SerializationError } 1000 - Internal Error.
   */
  toJsonNodeFromString(jsonString: string): JsonNode;

  /**
   * Deserializes a JsonNode from a JSON ArrayBuffer.
   *
   * @param { ArrayBuffer } buffer - The JSON ArrayBuffer from which the JsonNode will be deserialized.
   * @returns { JsonNode } The deserialized JsonNode.
   * @throws { SerializationError } 1000 - Internal Error.
   */
  toJsonNodeFromBuffer(buffer: ArrayBuffer): JsonNode;

  /**
   * Deserializes an object from a JsonNode.
   *
   * @param { JsonNode } jsonNode - The JsonNode from which the object will be deserialized.
   * @param { TypeKey } typeKey - The type key corresponding to the target object type,
   * indicating the type of the resulting object and its generic parameter types.
   * @returns { T } The deserialized object.
   * @throws { SerializationError } 1000 - Internal Error.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1101 - Encounter invalid enum member during deserialization.
   * @throws { SerializationError } 1110 - Map key type mismatch during deserialization.
   * @throws { SerializationError } 1111 - Cannot encode or decode a non-primitive kind key
   * when `allowStructureTypeKey` option is off.
   * @throws { SerializationError } 1113 - Indicating that the number of elements in the serialized tuple data
   * exceeds the number of available element serializers in the tuple serializer.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   * @throws { SerializationError } 1201 - Indicates the decoded value cannot be converted to `bigint`
   * despite having a compatible type.
   * @throws { SerializationError } 1300 - Sub type is not registered within the scope of polymorphic root type.
   * @throws { SerializationError } 1302 - Cannot read polymorphic type mark on non-object serialized data
   * during deserialization.
   * @throws { SerializationError } 1303 - Polymorphic type mark is missing in the serialized data
   * during deserialization.
   * @throws { SerializationError } 1304 - Polymorphic type mark is not valid.
   * @throws { SerializationError } 1400 - Invalid union type value detected during serialization or deserialization.
   * By now, we can only handle primitive type and non-generic class type.
   * @throws { SerializationError } 1401 - Cannot process with any member of the union type
   * during serialization or deserialization.
   * @throws { SerializationError } 1402 - Union type mark is missing in the serialized data.
   * @throws { SerializationError } 1403 - Serializer entry for union type mark value is not registered.
   * @throws { SerializationError } 1404 - Cannot deserialize union type mark value's corresponding type via union type.
   * @throws { SerializationError } 1500 - Cannot begin structure on a non-structure kind
   * during deserialization in `strict` mode.
   * @throws { SerializationError } 1501 - Encountered unknown key during deserialization in `strict` mode
   * when `ignoreUnknownKeys` option is off.
   * @throws { SerializationError } 1502 - Required property is not found in serialized data
   * during deserialization in `strict` mode.
   * @throws { SerializationError } 1700 - Method cannot be used because of an invalid JsonNode type.
   */
  fromJsonNode<T>(jsonNode: JsonNode, typeKey: TypeKey): T;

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
   * Controls whether to validate type compatibility between the actual value and its declared type
   * during serialization.
   *
   * For any value being serialized (e.g., a class property, a standalone value),
   * it checks if the value's type matches its declared type:
   * - If `true`:
   *   - Proceeds with normal serialization only if the value's type matches the declared type.
   *   - Throws a `SerializationError` immediately on type mismatch (no conversion or fallback attempts).
   * - If `false`:
   *   - Skips type validation and forces serialization according to the declared type,
   *     regardless of the actual value's type.
   *   - This may lead to confusing results. Examples:
   *     - A class property value `[1, 2, 3]` with a declared type of `undefined`
   *       will be serialized by omitting the value entirely.
   *     - The same `[1, 2, 3]` with a declared type of `string` will retain the original array in the serialized data.
   *
   * Note:
   * - This option only affects serialization.
   * - This option affects all serialized values (including class properties, standalone values, etc.).
   * - No type conversion is performed when validation fails; the error is thrown directly.
   *
   * @default false
   */
  verifyEncodingType?: boolean;

  /**
   * Controls whether the serializer is allowed to reuse the source object directly during serialization.
   *
   * Context:
   * Normally, the serializer creates a new object and writes values from the source object into it
   * (considering configurations like the @SerialName decorator). For very simple objects, the serializer
   * may optimize by returning the source object directly (instead of creating a new one) to reduce overhead.
   *
   * Purpose of this option:
   * This optimization SHOULD be disabled when the source class works with state variable mechanisms (V1 and V2).
   * Reusing the source object in such cases may lead to unexpected serialization results.
   * Set this option to `true` to explicitly disable the optimization.
   *
   * Note:
   * - This option only affects serialization.
   *
   * @default false
   */
  disableObjectReuse?: boolean;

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
   * Controls whether to validate type compatibility during deserialization.
   *
   * When a property's declared type conflicts with the actual value in the serialized data:
   * - If `true`: Throws a `SerializationError` to indicate the type mismatch.
   * - If `false`: Skips validation (no error thrown), allowing the property to retain the incompatible value.
   *
   * Note:
   * - This option only affects deserialization.
   *
   * @default false
   */
  verifyDecodingType?: boolean;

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

  /**
   * When set to `true`, a warning level log message will be logged
   * when implicit conversion to `number` type occurs during deserialization.
   *
   * The warning is triggered under the following conditions:
   * 1. The `verifyDecodingType` option is enabled.
   * 2. A `number` type property encounters values of `bigint` or `string` type,
   * which are implicitly converted to `number` type.
   *
   * Notes:
   * - This option only affects deserialization.
   *
   * @default false
   */
  enableNumberImplicitConversionWarning?: boolean;
}