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
import { TypeKey } from '@hadss/turbo-trans-core';
import { lang } from '@kit.ArkTS';

/**
 * @brief Interface automatically implemented by classes marked with the `@Serializable` decorator
 * through the compilation plugin.
 *
 * This interface provides a unified set of additional operations for all serializable classes,
 * including standardized methods for JSON serialization, and conversion to `lang.ISendable` objects.
 */
export interface ITSerializable {

  /**
   * Converts the object to a JSON string representation.
   *
   * @param { T } - The type of the object being serialized.
   * @param { TypeKey<T> } typeKey - Same as the typeKey parameter in the `ITJSON.encodeToString` method,
   * specifying the type information to use for serialization.
   * @returns { string } A JSON string representing the object.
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
   * @see { ITJSON.encodeToString } - Follows the same `typeKey` parameter definition as this method.
   */
  toJson<T>(typeKey?: TypeKey<T>): string;

  /**
   * Converts the object to a `lang.ISendable` object.
   *
   * @returns { lang.ISendable | undefined } A sendable version object of the object;
   * returns undefined if `generateSendable` option in origin class is `false`.
   */
  convertToSendable(): lang.ISendable | undefined;

}