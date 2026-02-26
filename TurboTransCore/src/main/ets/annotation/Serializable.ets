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
import { SerializerEntry } from '../interface/SerializerEntry';
import { ClassAndPropertyDecorator } from './DecoratorTypes';

/**
 * @brief The main entry point for the serialization and deserialization process.
 *
 * Behavior when applied:
 * - When applied to a class: Guides the serialization plugin to automatically generate and register
 *   `Serializer` and `SerializerFactory` implementations for the class. This enables the class to
 *   serialize and deserialize using the strategy defined by decorators and configuration options.
 * - When applied to a property: Serves a single purpose (replacing the property's existing serializer
 *   entry with the value specified by the `with` parameter).
 *
 * @see {@link SerializerEntry}
 */
export function Serializable(options: SerializableOptions = {}): ClassAndPropertyDecorator {
  return () => {
  };
}

/**
 * @brief Options for {@link Serializable}.
 */
export interface SerializableOptions {
  /**
   * Specifies the serializer entry to use.
   *
   * Behavior based on type:
   * - If a `Serializer` is provided: Replaces the entire serializer for the class or property.
   * - If a `SerializerFactory` is provided: The serializer for the class or property will still need to be
   * combined with the actual generic parameter serializers to product the final `Serializer` instance.
   *
   * @default auto-generated serializer or factory
   */
  with?: SerializerEntry<ESObject>;

  /**
   * Specifies whether to generate a sendable version class for the target class.
   *
   * This configuration only takes effect when the `Serializable` decorator is applied to a class.
   *
   * If set to `true`, a sendable version class instance can be obtained using the following method:
   * ```
   * const sendableVersionInstance = (originInstance as ITSerializable).toSendable();
   * ```
   *
   * Note: The generated sendable class will include the `@Sendable` decorator
   * (added during generation, as it's not present in the original class)
   * and remove all other decorators from the original class
   * (regardless of where they were applied: on the class itself, its properties, or its methods).
   * This behavior is a limitation imposed by the exclusive nature of the `@Sendable` decorator.
   *
   * IMPORTANT NOTE: When the `Serializable` decorator is applied to a sendable class,
   * this configuration is ALWAYS forced to `false` (regardless of its explicit value).
   *
   * @default false
   * @see {@link ITSerializable}
   */
  generateSendable?: boolean;

  /**
   * Specifies the deserialization mode.
   *
   * This configuration only takes effect when the `Serializable` decorator is applied to a class.
   * It exclusively affects the deserialization process.
   *
   * Available modes:
   * - `performance` mode:
   *   - Prioritizes speed and performance.
   *   - `ignoreUnknownKeys` option is ineffective (functionally equivalent to being permanently `true`).
   *   - `coerceInputValues` option is ineffective (functionally equivalent to being permanently `false`).
   *   - For properties with type `undefined` (or union types including `undefined`) that have a default value:
   *     If the property exists in serialized data with a value of `null`, it will be deserialized to the default value
   *     rather than `undefined`.
   *
   * - `strict` mode:
   *   - Prioritizes accuracy and strict validation.
   *   - `ignoreUnknownKeys` option functions normally.
   *   - `coerceInputValues` option functions normally.
   *   - For properties with type `undefined` (or union types including `undefined`) that have a default value:
   *     If the property exists in serialized data with a value of `null`, it will be deserialized to `undefined`
   *     rather than the default value.
   *
   * @default Follows the deserialization mode configured in the plugin.
   * The mode is set via the `deserializationMode` option in the `turboTransJsonPlugin` configuration,
   * which is located in `${project dir}/hvigorfile.ts`. If not explicitly set, the default value is 'performance'.
   */
  deserializationMode?: 'performance' | 'strict';
}
