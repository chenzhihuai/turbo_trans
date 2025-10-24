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
 * @brief Serialization error codes.
 */
export namespace SerializationErrorCodes {

  /**
   * Error: Internal Error.
   */
  export const INTERNAL_ERROR = '1000';

  /**
   * Error: Duplicated serial name detected during registration.
   */
  export const DUPLICATED_SERIAL_NAME = '1001';

  /**
   * Error: No type information was provided for type without a constructor (e.g. primitive types) during serialization.
   */
  export const TYPE_INFO_NOT_SPECIFIED = '1002';

  /**
   * Error: Insufficient type information for generic parameters.
   *
   * Occurs when serializing or deserializing generic types that lack complete type parameter details, such as:
   * - `Map<K, V>` without type info for both `K` and `V`.
   * - `Map<K, V>` with type info for `K` but not `V`.
   */
  export const GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT = '1003';

  /**
   * Error: The serializer entry for specific type is not registered.
   */
  export const SERIALIZER_ENTRY_NOT_REGISTERED = '1004';

  /**
   * Error: Duplicated serial descriptor element name detected during registration.
   */
  export const DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME = '1005';

  /**
   * Error: Encounter invalid enum value during serialization.
   */
  export const INVALID_ENUM_VALUE = '1100';

  /**
   * Error: Encounter invalid enum member during deserialization.
   */
  export const INVALID_ENUM_MEMBER = '1101';

  /**
   * Error: Map key type mismatch during deserialization.
   */
  export const MAP_KEY_TYPE_MISMATCH = '1110';

  /**
   * Error: Cannot encode or decode a non-primitive kind key when `allowStructureTypeKey` option is off.
   */
  export const INVALID_MAP_KEY_TYPE = '1111';

  /**
   * Error: Indicates that the number of elements in the tuple data to be serialized exceeds
   * the number of available element serializers in the tuple serializer.
   */
  export const ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH = '1112';

  /**
   * Error: Indicating that the number of elements in the serialized tuple data exceeds
   * the number of available element serializers in the tuple serializer.
   */
  export const DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH = '1113';

  /**
   * Error: Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   */
  export const DECODE_TYPE_MISMATCH = '1200';

  /**
   * Error: Indicates the decoded value cannot be converted to `bigint` despite having a compatible type.
   *
   * This error is triggered when the value's type is theoretically convertible to `bigint` (e.g., `number` or `string`)
   * but contains invalid content that prevents successful conversion.
   *
   * Trigger scenarios:
   * - `number` values that are non-integers (e.g., Number.NaN, Number.Infinity, 12.34).
   * - `string` values that cannot be parsed as integers (e.g., ' ', 'abc', '12.34').
   */
  export const DECODE_INVALID_VALUE_FOR_BIGINT_CONVERSION = '1201';

  /**
   * Error: Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  export const ENCODE_TYPE_MISMATCH = '1210';

  /**
   * Error: Sub type is not registered within the scope of polymorphic root type.
   */
  export const UNREGISTERED_SUBTYPE = '1300';

  /**
   * Error: Cannot add polymorphic type mark on non-object serialized data during serialization.
   */
  export const POLYMORPHIC_SERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA = '1301';

  /**
   * Error: Cannot read polymorphic type mark on non-object serialized data during deserialization.
   */
  export const POLYMORPHIC_DESERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA = '1302';

  /**
   * Error: Polymorphic type mark is missing in the serialized data during deserialization.
   */
  export const POLYMORPHIC_TYPE_MARK_MISSING = '1303';

  /**
   * Error: Polymorphic type mark is not valid.
   */
  export const INVALID_POLYMORPHIC_TYPE_MARK = '1304';

  /**
   * Error: Invalid union type value detected during serialization or deserialization.
   * By now, we can only handle primitive type and non-generic class type.
   */
  export const INVALID_UNION_TYPE_VALUE = '1400';

  /**
   * Error: Cannot process with any member of the union type during serialization or deserialization.
   */
  export const NO_VALID_UNION_TYPE_MEMBER = '1401';

  /**
   * Error: Union type mark is missing in the serialized data.
   */
  export const UNION_TYPE_MARK_MISSING = '1402';

  /**
   * Error: Serializer entry for union type mark value is not registered.
   */
  export const UNION_TYPE_MARK_UNREGISTERED = '1403';

  /**
   * Error: Cannot deserialize union type mark value's corresponding type via union type.
   */
  export const UNION_TYPE_MARK_NOT_VALID = '1404';

  /**
   * Error: Cannot begin structure on a non-structure kind during deserialization in `strict` mode.
   */
  export const CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND = '1500';

  /**
   * Error: Encountered unknown key during deserialization in `strict` mode when `ignoreUnknownKeys` option is off.
   */
  export const ENCOUNTER_UNKNOWN_KEY = '1501';

  /**
   * Error: Required property is not found in serialized data during deserialization in `strict` mode.
   */
  export const MISSING_REQUIRED_PROPERTY = '1502';

  /**
   * Error: Cannot convert a non-generated sendable object to origin class object.
   */
  export const CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT = '1600';

  /**
   * Error: Method cannot be used because of an invalid JsonNode type.
   */
  export const METHOD_CANNOT_BE_USED_BY_INVALID_TYPE = '1700';

  /**
   * Error: The method execution resulted in an unexpected return value.
   */
  export const METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE = '1701';
}