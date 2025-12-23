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
import { InternalConstants } from '../InternalConstants';
import { Decoder } from './Decoding';
import { Encoder } from './Encoding';
import { SerialDescriptor } from './SerialDescriptor';

/**
 * @brief Abstract base class that implements both serialization and deserialization strategies for a specific type.
 *
 * Serves as a base for creating type-specific serializers, combining both serialization and deserialization
 * logic in a single class. Provides a utility method for handling special element name cases.
 * @param { T } - The type that this serializer can handle.
 */
export abstract class Serializer<T> implements SerializeStrategy<T>, DeserializeStrategy<T> {
  /**
   * Identifies this as a serializer entry type, used for type discrimination.
   */
  public readonly entryType = 'serializer';
  /**
   * The canonical name used to identify this serializer during serialization and deserialization operations.
   */
  abstract readonly serialName: string;
  /**
   * The metadata descriptor that defines the structure of the type handled by this serializer.
   *
   * Note: This property is typically built by calling the `buildClassSerialDescriptor` method in most cases.
   * We also provide built-in implementations like `PrimitiveSerialDescriptor` and `ArraySerialDescriptor`,
   * though they are seldom used.
   *
   * Important note: When constructing a serial descriptor, if an element's name is a non-negative integer string,
   * the `ClassElement.elementDecodingName` property must be explicitly specified. This property should use the
   * `fixNonNegativeIntegerElementName` method provided by this abstract class to fix the key.
   *
   * @see { buildClassSerialDescriptor } - Method used to build serial descriptors for classes.
   * @see { PrimitiveSerialDescriptor } - Built-in serial descriptor implementation for primitives.
   * @see { ArraySerialDescriptor } - Built-in serial descriptor implementation for arrays.
   * @see { SetSerialDescriptor } - Built-in serial descriptor implementation for sets.
   * @see { MapSerialDescriptor } - Built-in serial descriptor implementation for maps.
   * @see { fixNonNegativeIntegerElementName } - Method used to fix non-negative integer element names.
   */
  abstract readonly serialDescriptor: SerialDescriptor;

  /** @inheritDoc */
  abstract serialize(encoder: Encoder, value: T): ESObject;

  /** @inheritDoc */
  abstract deserialize(decoder: Decoder, plain: ESObject): T;

  /**
   * Utility method used to fix non-negative integer element names.
   *
   * This method modifies element names that are non-negative integers by prefixing them,
   * ensuring proper handling during deserialization where numeric names might
   * be misinterpreted.
   * @param { string } elementName - A non-negative integer element name to fix.
   * @returns { string } The fixed element name with appropriate prefixing.
   */
  protected fixNonNegativeIntegerElementName(elementName: string): string {
    return `${InternalConstants.NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX}${elementName}`;
  }
}

/**
 * @brief Defines the interface for a serialization strategy for a specific type.
 *
 * Implementations provide logic to convert values of type `T` into a serializable format
 * using the provided encoder.
 * @param { T } - The type that this strategy can serialize.
 */
export interface SerializeStrategy<T> {
  /**
   * The metadata descriptor that defines the structure of the type handled by this strategy.
   */
  readonly serialDescriptor: SerialDescriptor;

  /**
   * Converts a value of type `T` into a serializable format (ESObject).
   * @param { Encoder } encoder - The encoder instance to use for serialization.
   * @param { T } value - The value to serialize.
   * @returns { ESObject } The serialized representation of the value.
   * @throws Cannot convert a non-generated sendable object to origin class object.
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
   * @throws { SerializationError } 1401 - Cannot process with any member of the union type during
   * serialization or deserialization.
   */
  serialize(encoder: Encoder, value: T): ESObject;
}

/**
 * @brief Defines the interface for a deserialization strategy for a specific type.
 *
 * Implementations provide logic to convert serialized data (ESObject) back into values of type `T`
 * using the provided decoder.
 * @param { T } - The type that this strategy can deserialize.
 */
export interface DeserializeStrategy<T> {
  /**
   * The metadata descriptor that defines the structure of the type handled by this strategy.
   */
  readonly serialDescriptor: SerialDescriptor;

  /**
   * Converts a serialized format (ESObject) back into a value of type `T`.
   * @param { Decoder } decoder - The decoder instance to use for deserialization.
   * @param { ESObject } plain - The serialized data to deserialize.
   * @returns { T } The deserialized value of type T.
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
  deserialize(decoder: Decoder, plain: ESObject): T;
}