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

import { SerialDescriptor } from './SerialDescriptor';
import { Serializer } from './Serializer';
import { SerializersModule } from './SerializersModule';

/**
 * @brief Defines the contract for decoding serialized data during the deserialization process.
 *
 * Implementations of this interface handle the conversion of serialized data (such as JSON, binary, or other formats)
 * into structured objects or values. It serves as a core component in the deserialization pipeline,
 * responsible for parsing, validating, and transforming raw input data into the appropriate target types.
 */
export interface Decoder {

  /**
   * Serializers module.
   */
  readonly serializersModule: SerializersModule;

  /**
   * Decodes the provided plain data to an `undefined` type value.
   *
   * @param { ESObject } plain - The plain data to be decoded into `undefined` type.
   * @returns { undefined } The decoded `undefined` type value.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   */
  decodeUndefined(plain: ESObject): undefined;

  /**
   * Decodes the provided plain data to a `null` type value.
   *
   * @param { ESObject } plain - The plain data to be decoded into `null` type.
   * @returns { null } The decoded `null` type value.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   */
  decodeNull(plain: ESObject): null;

  /**
   * Decodes the provided plain data to a `boolean` type value.
   *
   * @param { ESObject } plain - The plain data to be decoded into `boolean` type.
   * @returns { boolean } The decoded `boolean` type value.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   */
  decodeBoolean(plain: ESObject): boolean;

  /**
   * Decodes the provided plain data to a `number` type value.
   *
   * @param { ESObject } plain - The plain data to be decoded into `number` type.
   * @returns { number } The decoded `number` type value.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   *
   * @note JSON-specific behavior: When the provided plain data is `bigint` or `string` type, JSON implementations
   * will automatically convert it to a `number` using `Number(plain)` during the decoding process.
   */
  decodeNumber(plain: ESObject): number;

  /**
   * Decodes the provided plain data to a `string` type value.
   *
   * @param { ESObject } plain - The plain data to be decoded into `string` type.
   * @returns { string } The decoded `string` type value.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   */
  decodeString(plain: ESObject): string;

  /**
   * Decodes the provided plain data to a `bigint` type value.
   *
   * @param { ESObject } plain - The plain data to be decoded into `bigint` type.
   * @returns { bigint } The decoded `bigint` type value.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   * @throws { SerializationError } 1201 - Indicates the decoded value cannot be converted to `bigint`
   * despite having a compatible type.
   *
   * @note JSON-specific behavior: When the provided plain data is `number` or `string` type, JSON implementations
   * will automatically convert it to a `bigint` using `Bigint(plain)` during the decoding process.
   */
  decodeBigint(plain: ESObject): bigint;

  /**
   * Decodes the provided plain data into an element index corresponding to the target `enum` type.
   *
   * @param { SerialDescriptor } enumDescriptor - Serial descriptor of the target `enum` type,
   * used to resolve enum metadata for decoding.
   * @param { ESObject } plain - Plain data to be decoded into an element index of the `enum` type.
   * @returns The element index of the `enum` type; may return {@link DecodedElementIndex.UNKNOWN_NAME}
   * if the plain data does not map to a known enum element.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   */
  decodeEnum(enumDescriptor: SerialDescriptor, plain: ESObject): number;

  /**
   * Decodes the provided plain data to an `Array<T>` type value.
   *
   * @param { Serializer<T> } elementSerializer - The element serializer used to deserialize individual element values.
   * @param { ESObject } plain - The plain data to be decoded into an `Array<T>` type value.
   * @returns { Array<T> } The decoded `Array<T>` type value.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   *
   * @see {@link DeserializeStrategy.deserialize } for additional error codes
   * that may be thrown during element deserialization.
   */
  decodeArray<T>(elementSerializer: Serializer<T>, plain: ESObject): T[];

  /**
   * Decodes the provided plain data to a `tuple` type value.
   *
   * @param { Serializer<ESObject>[] } elementSerializers - Array of serializers for each element in the tuple,
   * used to deserialize individual element values.
   * @param { ESObject } plain - The plain data to be decoded into a `tuple` type value.
   * @returns { T } The decoded `tuple` type value, where `T` is a tuple type matching the structure
   * defined by the element serializers.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   * @throws { SerializationError } 1113 - Indicating that the number of elements in the serialized tuple data exceeds
   * the number of available element serializers in the tuple serializer.
   *
   * @see {@link DeserializeStrategy.deserialize } for additional error codes that may be thrown
   * during element deserialization.
   */
  decodeTuple<T extends ESObject[]>(elementSerializers: Serializer<ESObject>[], plain: ESObject): T;

  /**
   * Decodes the provided plain data to an `Set<T>` type value.
   *
   * @param { Serializer<T> } elementSerializer - The element serializer used to deserialize individual element values.
   * @param { ESObject } plain - The plain data to be decoded into an `Set<T>` type value.
   * @returns { Set<T> } The decoded `Set<T>` type value.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   *
   * @see {@link DeserializeStrategy.deserialize } for additional error codes that may be thrown
   * during element deserialization.
   */
  decodeSet<T>(elementSerializer: Serializer<T>, plain: ESObject): Set<T>;

  /**
   * Decodes the provided plain data to a `Map<K, V>` type value.
   *
   * @param { Serializer<K> } keySerializer - The serializer used to deserialize each key in the map.
   * @param { Serializer<V> } valueSerializer - The serializer used to deserialize each corresponding value in the map.
   * @param { ESObject } plain - The plain data to be decoded into a `Map<K, V>` type value.
   * @returns { Map<K, V> } The decoded `Map<K, V>` type value.
   * @throws { SerializationError } 1110 - Map key type mismatch during deserialization.
   * @throws { SerializationError } 1111 - Cannot encode or decode a non-primitive kind key
   * when `allowStructureTypeKey` option is off.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   *
   * @see {@link DeserializeStrategy.deserialize } for additional error codes that may be thrown
   * during key and value deserialization.
   */
  decodeMap<K, V>(keySerializer: Serializer<K>, valueSerializer: Serializer<V>, plain: ESObject): Map<K, V>;

  /**
   * Decodes the provided plain data to a `Record<K, V>` type value.
   *
   * @param { Serializer<V> } valueSerializer - The serializer used to deserialize each value in the record.
   * @param { ESObject } plain - The plain data to be decoded into a `Record<K, V>` type value.
   * @returns { Record<K, V> } The decoded `Record<K, V>` type value containing deserialized key-value pairs.
   * @throws { SerializationError } 1200 - Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   *
   * @see {@link DeserializeStrategy.deserialize } for additional error codes that may be thrown
   * during value deserialization.
   */
  decodeRecord<K extends number | string, V>(valueSerializer: Serializer<V>, plain: ESObject): Record<K, V>;

  /**
   * Finds the index corresponding to the specified key in the descriptor.
   *
   * When the `coerceInputValues` option is enabled, a coercion operation will be attempted.
   * If coercion is performed, `DecodedElementIndex.IGNORED_NAME` will be returned.
   *
   * @param { SerialDescriptor } descriptor - Serial descriptor containing metadata used to resolve the key's index.
   * @param { string } key - The key to find the corresponding index for in the descriptor.
   * @param { ESObject } value - The value associated with the key, used for potential coercion operations.
   * @returns The element index corresponding to the key;
   * may return {@link DecodedElementIndex.UNKNOWN_NAME} if the key does not map to a known property,
   * or {@link DecodedElementIndex.IGNORED_NAME} to indicate the property should be ignored.
   */
  decodeElementIndex(descriptor: SerialDescriptor, key: string, value: ESObject): number;

  /**
   * Returns whether the decoder's `verifyDecodingType` option is enabled.
   * @returns { boolean } `true` if the options is enabled; `false` otherwise.
   */
  verifyDecodingType(): boolean;

}

/**
 * @brief Special decoded element index.
 */
export namespace DecodedElementIndex {

  /**
   * Indicating that the corresponding name element is not exist.
   */
  export const UNKNOWN_NAME = -2;

  /**
   * Indicating that the corresponding name element can be ignored.
   */
  export const IGNORED_NAME = -3;

}