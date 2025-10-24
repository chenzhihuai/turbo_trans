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
import { Serializer, SerializeStrategy } from './Serializer';
import { SerializersModule } from './SerializersModule';

/**
 * @brief Defines the contract for encoding structured data into a serializable format (ESObject).
 *
 * This interface provides a comprehensive set of methods for converting various
 * data types into a format suitable for serialization. It handles primitive types, complex collections,
 * enums, and custom objects through integration with serializer strategies.
 */
export interface Encoder {
  /**
   * Serializers module.
   */
  readonly serializersModule: SerializersModule;

  /**
   * Encodes an `undefined` value into a serializable format.
   * @param { undefined } value - The `undefined` value to encode.
   * @returns { ESObject } The serialized representation of `undefined`.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeUndefined(value: undefined): ESObject;

  /**
   * Encodes a `null` value into a serializable format.
   * @param { null } value - The `null` value to encode.
   * @returns { ESObject } The serialized representation of `null`.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeNull(value: null): ESObject;

  /**
   * Encodes a `boolean` value into a serializable format.
   * @param { boolean } value - The `boolean` value to encode.
   * @returns { ESObject } The serialized representation of the `boolean` value.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeBoolean(value: boolean): ESObject;

  /**
   * Encodes a `number` value into a serializable format.
   * @param { number } value - The `number` value to encode.
   * @returns { ESObject } The serialized representation of the `number` value.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeNumber(value: number): ESObject;

  /**
   * Encodes a `string` value into a serializable format.
   * @param { string } value - The `string` value to encode.
   * @returns { ESObject } The serialized representation of the `string` value.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeString(value: string): ESObject;

  /**
   * Encodes a `bigint` value into a serializable format.
   * @param { bigint } value - The `bigint` value to encode.
   * @returns { ESObject } The serialized representation of the `bigint` value.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeBigint(value: bigint): ESObject;

  /**
   * Encodes an enum value (represented by its index) into a serializable format.
   * @param { SerialDescriptor } enumDescriptor - The serial descriptor for the enum type.
   * @param { number } index - The index of the enum element to encode.
   * @returns { ESObject } The serialized representation of the enum value.
   */
  encodeEnum(enumDescriptor: SerialDescriptor, index: number): ESObject;

  /**
   * Encodes an array-like collection into a serializable format.
   * @param { Serializer<T> } elementSerializer - The serializer used to encode individual elements.
   * @param { Array<T> } value - The array-like collection to encode.
   * @returns { ESObject } The serialized representation of the array-like collection.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   * @see { @link SerializeStrategy.serialize } for additional error codes that may be thrown
   * during element serialization.
   */
  encodeArray<T>(elementSerializer: Serializer<T>, value: Array<T>): ESObject;

  /**
   * Encodes a tuple into a serializable format.
   * @param { Serializer<ESObject>[] } elementSerializers - Array of serializers for each tuple element.
   * @param { T } value - The tuple to encode.
   * @returns { ESObject } The serialized representation of the tuple.
   * @throws { SerializationError } 1112 - Indicates that the number of elements in the tuple data to be serialized
   * exceeds the number of available element serializers in the tuple serializer.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   * @see { @link SerializeStrategy.serialize } for additional error codes that may be thrown
   * during element serialization.
   */
  encodeTuple<T extends ESObject[]>(elementSerializers: Serializer<ESObject>[], value: T): ESObject;

  /**
   * Encodes a Set collection into a serializable format.
   * @param { Serializer<T> } elementSerializer - The serializer used to encode individual Set elements.
   * @param { Set<T> } value - The Set collection to encode.
   * @returns { ESObject } The serialized representation of the Set.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   * @see { @link SerializeStrategy.serialize } for additional error codes that may be thrown
   * during element serialization.
   */
  encodeSet<T>(elementSerializer: Serializer<T>, value: Set<T>): ESObject;

  /**
   * Encodes a Map collection into a serializable format.
   * @param { Serializer<K> } keySerializer - The serializer used to encode map keys.
   * @param { Serializer<V> } valueSerializer - The serializer used to encode map values.
   * @param { Map<K, V> } value - The Map collection to encode.
   * @returns { ESObject } The serialized representation of the Map.
   * @throws { SerializationError } 1111 - Cannot encode or decode a non-primitive kind key
   * when `allowStructureTypeKey` option is off.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   * @see { @link SerializeStrategy.serialize } for additional error codes that may be thrown
   * during key and value serialization.
   */
  encodeMap<K, V>(keySerializer: Serializer<K>, valueSerializer: Serializer<V>, value: Map<K, V>): ESObject;

  /**
   * Encodes a Record object into a serializable format.
   * @param { Serializer<V> } valueSerializer - The serializer used to encode record values.
   * @param { Record<K, V> } value - The Record object to encode.
   * @returns { ESObject } The serialized representation of the Record.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeRecord<K extends number | string, V>(valueSerializer: Serializer<V>, value: Record<K, V>): ESObject;

  /**
   * Determines whether the serializer is allowed to reuse the original source object during serialization.
   *
   * This method provides a way for serializers to check if reusing the source object (instead of creating a new one)
   * is permitted, based on the encoder's internal configuration. It decouples the serializer from direct dependencies
   * on the JSON options type definition, while controlling the "source object reuse" optimization.
   *
   * @returns { boolean } - `true` if reusing the source object is allowed (optimization enabled),
   * `false` otherwise (force creating new objects).
   */
  allowSourceReuse(): boolean;

  /**
   * Creates a new empty object to be used as a container for serialized elements.
   * @returns { object } A new empty object ready to receive encoded elements.
   */
  newObject(): object;

  /**
   * Encodes an `undefined` value and adds it to a parent object under the specified key.
   *
   * In fact, this is a no-op. Properties with `undefined` values will not be encoded into serialized data.
   *
   * @param { object } object - The parent object to add the encoded element to.
   * @param { string } key - The key under which to store the encoded element.
   * @param { undefined } element - The `undefined` value to encode and add.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeUndefinedElement(object: object, key: string, element: undefined): void;

  /**
   * Encodes a `null` value and adds it to a parent object under the specified key.
   *
   * Whether the `null` value will be encoded into the parent object depends on the `explicitNulls` option.
   *
   * @param { object } object - The parent object to add the encoded element to.
   * @param { string } key - The key under which to store the encoded element.
   * @param { null } element - The `null` value to encode and add.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeNullElement(object: object, key: string, element: null): void;

  /**
   * Encodes a `boolean` value and adds it to a parent object under the specified key.
   * @param { object } object - The parent object to add the encoded element to.
   * @param { string } key - The key under which to store the encoded element.
   * @param { boolean } element - The `boolean` value to encode and add.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeBooleanElement(object: object, key: string, element: boolean): void;

  /**
   * Encodes a `number` value and adds it to a parent object under the specified key.
   * @param { object } object - The parent object to add the encoded element to.
   * @param { string } key - The key under which to store the encoded element.
   * @param { number } element - The `number` value to encode and add.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeNumberElement(object: object, key: string, element: number): void;

  /**
   * Encodes a `string` value and adds it to a parent object under the specified key.
   * @param { object } object - The parent object to add the encoded element to.
   * @param { string } key - The key under which to store the encoded element.
   * @param { string } element - The `string` value to encode and add.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeStringElement(object: object, key: string, element: string): void;

  /**
   * Encodes a `bigint` value and adds it to a parent object under the specified key.
   * @param { object } object - The parent object to add the encoded element to.
   * @param { string } key - The key under which to store the encoded element.
   * @param { bigint } element - The `bigint` value to encode and add.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  encodeBigintElement(object: object, key: string, element: bigint): void;

  /**
   * Encodes a serializable element using a specific serialization strategy and adds it to a parent object.
   *
   * Special handling for serialized results:
   * When processing the serialized output of the element:
   * - If the serialized result is `undefined`, this method will act as a no-op
   * and the property will not be added to the parent object.
   * - If the serialized result is `null`, whether it will be included in the parent object
   * depends on the `explicitNulls` option.
   *
   * @param { object } object - The parent object to add the encoded element to.
   * @param { string } key - The key under which to store the encoded element.
   * @param { SerializeStrategy<T> } serializer - The serialization strategy to use for encoding the element.
   * @param { T } element - The element to encode and add.
   * @throws { SerializationError } 1210 - Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   * @see { @link SerializeStrategy.serialize } for additional error codes that may be thrown
   * during element serialization.
   */
  encodeSerializableElement<T>(
    object: object,
    key: string,
    serializer: SerializeStrategy<T>,
    element: T,
  ): void;
}