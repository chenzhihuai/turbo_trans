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
import { SerializationErrorCodes } from './SerializationErrorCodes';

/**
 * @brief TurboTrans library error enumerations.
 */
export enum TurboTransError {
  /**
   * Error: Internal error.
   */
  INTERNAL_ERROR = 'INTERNAL_ERROR',
  /**
   * Error: Duplicated serial name detected during registration.
   */
  DUPLICATED_SERIAL_NAME = 'DUPLICATED_SERIAL_NAME',
  /**
   * Error: No type information was provided for type without a constructor (e.g. primitive types) during serialization.
   */
  TYPE_INFO_NOT_SPECIFIED = 'TYPE_INFO_NOT_SPECIFIED',
  /**
   * Error: Insufficient type information for generic parameters.
   *
   * Occurs when serializing or deserializing generic types that lack complete type parameter details, such as:
   * - `Map<K, V>` without type info for both `K` and `V`.
   * - `Map<K, V>` with type info for `K` but not `V`.
   */
  GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT = 'GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT',
  /**
   * Error: The serializer entry for specific type is not registered.
   */
  SERIALIZER_ENTRY_NOT_REGISTERED = 'SERIALIZER_ENTRY_NOT_REGISTERED',
  /**
   * Error: Duplicated serial descriptor element name detected during registration.
   */
  DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME = 'DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME',
  /**
   * Error: Encounter invalid enum value during serialization.
   */
  INVALID_ENUM_VALUE = 'INVALID_ENUM_VALUE',
  /**
   * Error: Encounter invalid enum member during deserialization.
   */
  INVALID_ENUM_MEMBER = 'INVALID_ENUM_MEMBER',
  /**
   * Error: Map key type mismatch during deserialization.
   */
  MAP_KEY_TYPE_MISMATCH = 'MAP_KEY_TYPE_MISMATCH',
  /**
   * Error: Cannot encode or decode a non-primitive kind key when `allowStructureTypeKey` option is off.
   */
  INVALID_MAP_KEY_TYPE = 'INVALID_MAP_KEY_TYPE',
  /**
   * Error: Indicates that the number of elements in the tuple data to be serialized exceeds
   * the number of available element serializers in the tuple serializer.
   */
  ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH = 'ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH',
  /**
   * Error: Indicating that the number of elements in the serialized tuple data exceeds
   * the number of available element serializers in the tuple serializer.
   */
  DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH = 'DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH',
  /**
   * Error: Indicating that the decoding value's type
   * does not match the expected type when `verifyDecodingType` option is on.
   */
  DECODE_TYPE_MISMATCH = 'DECODE_TYPE_MISMATCH',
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
  DECODE_INVALID_VALUE_FOR_BIGINT_CONVERSION = 'DECODE_INVALID_VALUE_FOR_BIGINT_CONVERSION',
  /**
   * Error: Indicating that the encoding value's type
   * does not match the expected type when `verifyEncodingType` option is on.
   */
  ENCODE_TYPE_MISMATCH = 'ENCODE_TYPE_MISMATCH',
  /**
   * Error: Sub type is not registered within the scope of polymorphic root type.
   */
  UNREGISTERED_SUBTYPE = 'UNREGISTERED_SUBTYPE',
  /**
   * Error: Cannot add polymorphic type mark on non-class serialized data during serialization.
   */
  POLYMORPHIC_SERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA = 'POLYMORPHIC_SERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA',
  /**
   * Error: Cannot read polymorphic type mark on non-object serialized data during deserialization.
   */
  POLYMORPHIC_DESERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA = 'POLYMORPHIC_DESERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA',
  /**
   * Error: Polymorphic type mark is missing in the serialized data during deserialization.
   */
  POLYMORPHIC_TYPE_MARK_MISSING = 'POLYMORPHIC_TYPE_MARK_MISSING',
  /**
   * Error: Polymorphic type mark is not valid.
   */
  INVALID_POLYMORPHIC_TYPE_MARK = 'INVALID_POLYMORPHIC_TYPE_MARK',
  /**
   * Error: Invalid union type value detected during serialization or deserialization.
   * By now, we can only handle primitive type and non-generic class type.
   */
  INVALID_UNION_TYPE_VALUE = 'INVALID_UNION_TYPE_VALUE',
  /**
   * Error: Cannot process with any member of the union type during serialization or deserialization.
   */
  NO_VALID_UNION_TYPE_MEMBER = 'NO_VALID_UNION_TYPE_MEMBER',
  /**
   * Error: Union type mark is missing in the serialized data.
   */
  UNION_TYPE_MARK_MISSING = 'UNION_TYPE_MARK_MISSING',
  /**
   * Error: Serializer entry for union type mark value is not registered.
   */
  UNION_TYPE_MARK_UNREGISTERED = 'UNION_TYPE_MARK_UNREGISTERED',
  /**
   * Error: Cannot deserialize union type mark value's corresponding type via union type.
   */
  UNION_TYPE_MARK_NOT_VALID = 'UNION_TYPE_MARK_NOT_VALID',
  /**
   * Error: Cannot begin structure on a non-structure kind during deserialization in `strict` mode.
   */
  CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND = 'CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND',
  /**
   * Error: Encountered unknown key during deserialization in `strict` mode when `ignoreUnknownKeys` option is off.
   */
  ENCOUNTER_UNKNOWN_KEY = 'ENCOUNTER_UNKNOWN_KEY',
  /**
   * Error: Required property is not found in serialized data during deserialization in `strict` mode.
   */
  MISSING_REQUIRED_PROPERTY = 'MISSING_REQUIRED_PROPERTY',
  /**
   * Error: Cannot convert a non-generated sendable object to origin class object.
   */
  CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT = 'CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT',
  /**
   * Error: Method cannot be used because of an invalid JsonNode type.
   */
  METHOD_CANNOT_BE_USED_BY_INVALID_TYPE = 'METHOD_CANNOT_BE_USED_BY_INVALID_TYPE',
  /**
   * Error: The method execution resulted in an unexpected return value.
   */
  METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE = 'METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE'
}

/**
 * @brief Error info.
 */
export interface ErrorInfo {
  /**
   * Error code.
   */
  errorCode: number;

  /**
   * Error message.
   */
  errorMsg: string;
}

/**
 * @brief A lookup map that associates each error with its corresponding error info.
 */
export const DEFINED_ERROR: Map<string, ErrorInfo> = new Map<TurboTransError, ErrorInfo>(
  [
    [TurboTransError.INTERNAL_ERROR, {
      errorCode: Number.parseInt(SerializationErrorCodes.INTERNAL_ERROR),
      errorMsg: 'Internal error: %s.'
    }],
    [TurboTransError.DUPLICATED_SERIAL_NAME, {
      errorCode: Number.parseInt(SerializationErrorCodes.DUPLICATED_SERIAL_NAME),
      errorMsg: 'Class with serial name of `%s` is already registered.'
    }],
    [TurboTransError.TYPE_INFO_NOT_SPECIFIED, {
      errorCode: Number.parseInt(SerializationErrorCodes.TYPE_INFO_NOT_SPECIFIED),
      errorMsg: 'TypeKey parameter must be set when serialize an non-object value.'
    }],
    [TurboTransError.GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT, {
      errorCode: Number.parseInt(SerializationErrorCodes.GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT),
      errorMsg: '`%s` requires %i serializer parameter(s) but got %i.'
    }],
    [TurboTransError.SERIALIZER_ENTRY_NOT_REGISTERED, {
      errorCode: Number.parseInt(SerializationErrorCodes.SERIALIZER_ENTRY_NOT_REGISTERED),
      errorMsg: 'Serializer entry for `%s` is not found.'
    }],
    [TurboTransError.DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME, {
      errorCode: Number.parseInt(SerializationErrorCodes.DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME),
      errorMsg: 'Element name `%s` already exists in `%s` serial descriptor.'
    }],
    [TurboTransError.INVALID_ENUM_VALUE, {
      errorCode: Number.parseInt(SerializationErrorCodes.INVALID_ENUM_VALUE),
      errorMsg: 'Encounter invalid enum value `%s` for enum `%s`.'
    }],
    [TurboTransError.INVALID_ENUM_MEMBER, {
      errorCode: Number.parseInt(SerializationErrorCodes.INVALID_ENUM_MEMBER),
      errorMsg: 'Encounter invalid enum member for enum `%s`.'
    }],
    [TurboTransError.MAP_KEY_TYPE_MISMATCH, {
      errorCode: Number.parseInt(SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH),
      errorMsg: `Expect \`%s\` type map key, but got \`%s\` key instead.`
    }],
    [TurboTransError.INVALID_MAP_KEY_TYPE, {
      errorCode: Number.parseInt(SerializationErrorCodes.INVALID_MAP_KEY_TYPE),
      errorMsg: 'Encounter structure kind map key `%s`, and structure kind map key is not allowed in TJSONOptions.'
    }],
    [TurboTransError.ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH, {
      errorCode: Number.parseInt(SerializationErrorCodes.ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH),
      errorMsg: 'Tuple data of type `%s` to be serialized contains %i elements, but its serializer only has %i element serializers (insufficient for encoding).'
    }],
    [TurboTransError.DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH, {
      errorCode: Number.parseInt(SerializationErrorCodes.DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH),
      errorMsg: 'Tuple serialized data for tuple type `%s` contains %i elements, but its serializer only has %i element serializers (insufficient for decoding).'
    }],
    [TurboTransError.DECODE_TYPE_MISMATCH, {
      errorCode: Number.parseInt(SerializationErrorCodes.DECODE_TYPE_MISMATCH),
      errorMsg: 'Expect `%s`, but got `%s` instead during deserialization.'
    }],
    [TurboTransError.DECODE_INVALID_VALUE_FOR_BIGINT_CONVERSION, {
      errorCode: Number.parseInt(SerializationErrorCodes.DECODE_INVALID_VALUE_FOR_BIGINT_CONVERSION),
      errorMsg: 'Failed to convert to `bigint` when decoding `bigint`: expect a valid integer `number` or `string`, but got `%s` (type: `%s`).'
    }],
    [TurboTransError.ENCODE_TYPE_MISMATCH, {
      errorCode: Number.parseInt(SerializationErrorCodes.ENCODE_TYPE_MISMATCH),
      errorMsg: 'Expect `%s`, but got `%s` instead during serialization.'
    }],
    [TurboTransError.UNREGISTERED_SUBTYPE, {
      errorCode: Number.parseInt(SerializationErrorCodes.UNREGISTERED_SUBTYPE),
      errorMsg: 'Sub type `%s` is not found within `%s` scope.'
    }],
    [TurboTransError.POLYMORPHIC_SERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA, {
      errorCode: Number.parseInt(SerializationErrorCodes.POLYMORPHIC_SERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA),
      errorMsg: 'Cannot add polymorphic type mark for base class `%s` %s.'
    }],
    [TurboTransError.POLYMORPHIC_DESERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA, {
      errorCode: Number.parseInt(SerializationErrorCodes.POLYMORPHIC_DESERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA),
      errorMsg: 'Cannot read polymorphic type mark for base class `%s` on non-object serialized data.'
    }],
    [TurboTransError.POLYMORPHIC_TYPE_MARK_MISSING, {
      errorCode: Number.parseInt(SerializationErrorCodes.POLYMORPHIC_TYPE_MARK_MISSING),
      errorMsg: 'Polymorphic type mark for base class `%s` is not found in serialized data.'
    }],
    [TurboTransError.INVALID_POLYMORPHIC_TYPE_MARK, {
      errorCode: Number.parseInt(SerializationErrorCodes.INVALID_POLYMORPHIC_TYPE_MARK),
      errorMsg: 'Serializer entry for polymorphic type mark value `%s` is not found.'
    }],
    [TurboTransError.INVALID_UNION_TYPE_VALUE, {
      errorCode: Number.parseInt(SerializationErrorCodes.INVALID_UNION_TYPE_VALUE),
      errorMsg: 'Cannot %s `%s` type value via union type `%s`.'
    }],
    [TurboTransError.NO_VALID_UNION_TYPE_MEMBER, {
      errorCode: Number.parseInt(SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER),
      errorMsg: 'Cannot %s `%s` type value via any member of union type `%s`.'
    }],
    [TurboTransError.UNION_TYPE_MARK_MISSING, {
      errorCode: Number.parseInt(SerializationErrorCodes.UNION_TYPE_MARK_MISSING),
      errorMsg: 'Cannot find union type mark for union type `%s` on serialized data.'
    }],
    [TurboTransError.UNION_TYPE_MARK_UNREGISTERED, {
      errorCode: Number.parseInt(SerializationErrorCodes.UNION_TYPE_MARK_UNREGISTERED),
      errorMsg: 'Serializer entry for union type mark value `%s` is not registered.'
    }],
    [TurboTransError.UNION_TYPE_MARK_NOT_VALID, {
      errorCode: Number.parseInt(SerializationErrorCodes.UNION_TYPE_MARK_NOT_VALID),
      errorMsg: 'Cannot deserialize `%s` type via union type.'
    }],
    [TurboTransError.CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND, {
      errorCode: Number.parseInt(SerializationErrorCodes.CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND),
      errorMsg: 'Cannot deserialize `%s` from non-object serialized data in strict deserialization.'
    }],
    [TurboTransError.ENCOUNTER_UNKNOWN_KEY, {
      errorCode: Number.parseInt(SerializationErrorCodes.ENCOUNTER_UNKNOWN_KEY),
      errorMsg: 'Encounter unknown property `%s` when deserialize `%s`.'
    }],
    [TurboTransError.MISSING_REQUIRED_PROPERTY, {
      errorCode: Number.parseInt(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY),
      errorMsg: 'Missing required properties [%s] when deserialize `%s`.'
    }],
    [TurboTransError.CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT, {
      errorCode: Number.parseInt(
        SerializationErrorCodes.CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT
      ),
      errorMsg: 'Cannot convert a non-generated sendable object of `%s` type to origin class object.'
    }],
    [TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE, {
      errorCode: Number.parseInt(SerializationErrorCodes.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE),
      errorMsg: 'Method cannot be used because of an invalid JsonNode type: %s.'
    }],
    [TurboTransError.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE, {
      errorCode: Number.parseInt(SerializationErrorCodes.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE),
      errorMsg: 'The method execution resulted in an unexpected return value: undefined or null.'
    }],
  ]
);