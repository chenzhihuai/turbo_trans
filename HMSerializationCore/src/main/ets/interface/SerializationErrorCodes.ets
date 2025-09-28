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

  // fixme by 叶宁 error code的取值有没有标准？

  /**
   * Error: Internal error, this usually means that the serialization library has a bug.
   */
  export const INTERNAL_ERROR = '-1';

  /**
   * Error: Can't begin structure on a non-structure kind.
   */
  export const CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND = '-2';

  /**
   * Error: CompositeEncoder/CompositeDecoder was ended (endStructure() called), but further operations were attempted.
   * @deprecated No more thrown.
   */
  export const ENDED_COMPOSITE_CODEC_OPERATION_REJECTED = '-3';

  /**
   * Error: Cannot encode or decode a non-primitive kind key.
   */
  export const INVALID_MAP_KEY_TYPE = '-4';

  /**
   * Error: Map key type mismatch during deserialization.
   */
  export const MAP_KEY_TYPE_MISMATCH = '-5';

  /**
   * Error: The serializer entry for specific type is not registered.
   */
  export const SERIALIZER_ENTRY_NOT_REGISTERED = '-6';

  /**
   * Error: Duplicate serial descriptor element name detected during registration.
   */
  export const DUPLICATE_SERIAL_DESCRIPTOR_ELEMENT_NAME = '-7';

  /**
   * Error: Indicating that the decoding value's type does not match the expected type.
   */
  export const DECODE_TYPE_MISMATCH = '-8';

  /**
   * Error: Incomplete type information during serialization.
   *
   * Occurs when:
   * - No type information was provided for type without a constructor (e.g. primitive types) during serialization, or
   * - Generic type parameters are missing (e.g. Array<T> without T) during both serialization and deserialization.
   */
  export const TYPE_INFO_INCOMPLETE = '-9';

  /**
   * Error: Required property is missing in the serialized data during serialization.
   */
  export const REQUIRED_PROPERTY_MISSING = '-10';

  /**
   * Error: Sub type is not registered within the scope of polymorphic root type.
   */
  export const UNREGISTERED_SUBTYPE = '-11';

  /**
   * Error: Polymorphic type mark is missing in the serialized data.
   */
  export const POLYMORPHIC_TYPE_MARK_MISSING = '-11';

  /**
   * Error: Polymorphic type mark is not valid.
   */
  export const INVALID_POLYMORPHIC_TYPE_MARK = '-12';

  /**
   * Error: Duplicate serial name detected during contextual registration.
   */
  export const DUPLICATE_SERIAL_NAME = '-13';

  /**
   * Error: Invalid union type value detected during serialization or deserialization.
   * For now, we can only handle primitive type and non-generic class type.
   */
  export const INVALID_UNION_TYPE_VALUE = '-14';

  /**
   * Error: Cannot process with any member of the union type during serialization or deserialization.
   */
  export const NO_VALID_UNION_TYPE_MEMBER = '-15';

  /**
   * Error: Union type mark is missing in the serialized data.
   */
  export const UNION_TYPE_MARK_MISSING = '-16';

  /**
   * Error: Union type mark value is not valid in the serialized data.
   */
  export const INVALID_UNION_TYPE_MARK_VALUE = '-17';

  /**
   * Error: Cannot add polymorphic type mark on non-class serialized data during serialization.
   */
  export const POLYMORPHIC_SERIALIZATION_ON_NON_CLASS_SERIALIZED_DATA = '-18';

  /**
   * Error: Encountered unsupported type, e.g. symbol.
   */
  export const UNSUPPORTED_TYPE = '-19';

  /**
   * Error: Encountered unknown key during deserialization.
   */
  export const ENCOUNTER_UNKNOWN_KEY = '-20';

  /**
   * Error: Required property is not found in serialized data during deserialization.
   */
  export const MISSING_REQUIRED_PROPERTY = '-21';

  /**
   * Error: Encounter invalid enum value during serialization.
   */
  export const INVALID_ENUM_VALUE = '-22';

  /**
   * Error: Encounter invalid enum member during deserialization.
   */
  export const INVALID_ENUM_MEMBER = '-23';

  /**
   * Error: Cannot convert a non-generated sendable object to origin class object.
   */
  export const CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT = '-24';
}