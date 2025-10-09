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
import { ClassAndPropertyDecorator } from './DecoratorTypes';

/**
 * @brief Specifies an alternative name for a class or property during serialization and deserialization.
 *
 *  When applied to a class:
 * - Serves as the type discriminator value in polymorphic and union types serialization.
 * - Defaults to the class auto-generated full path and name if not specified.
 * - Must be unique.
 *
 *  When applied to a property:
 * - Defines the JSON property name used instead of the ArkTS property name.
 * - Useful for mapping to different JSON naming conventions (e.g., snake_case vs camelCase).
 * - Maintains the original property name in ArkTS code.
 * - Must be unique in property owner class scope.
 *
 * @note Changing the serial name BREAKS backward compatibility with existing serialized data
 * @note This decorator affects both serialization and deserialization process.
 * @see {@link SerialDiscriminator} for customizing the discriminator field name
 */
export function SerialName(options: SerialNameOptions): ClassAndPropertyDecorator {
  return () => {
  };
}

/**
 * @brief Options for {@link SerialName}.
 */
export interface SerialNameOptions {
  /**
   * The name option.
   */
  name: string;
}