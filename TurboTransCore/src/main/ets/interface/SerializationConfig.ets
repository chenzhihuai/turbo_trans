/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
import { SerializerEntry } from './SerializerEntry';
import type { ITSendable } from './ITSEndable';
import type { Serializable, SerializableOptions } from '../annotation/Serializable';
import type { SerialName, SerialNameOptions } from '../annotation/SerialName';
import type { Required } from '../annotation/Required';
import type { Transient } from '../annotation/Transient';
import type { PlainValue } from '../annotation/PlainValue';

/**
 * @brief Serialization configuration interface for sendable classes that implement `ITSendable`.
 * This configuration serves as a standalone alternative to decorators
 * (since decorator parameters are ignored for `ITSendable` classes).
 * See {@link ITSendable} for full details.
 * @see { ITSendable }
 * @param { T } - Type of the target sendable class to configure
 */
export interface SerializationConfig<T> {
  /**
   * Class-level serialization configuration (equivalent to decorators applied directly to the class).
   */
  cls?: ClassConfig;

  /**
   * Array of property-level serialization configurations.
   * Each entry maps a class property (key of T) to its corresponding property configuration.
   */
  properties?: [keyof T, PropertyConfig][];
}

/**
 * Class-level serialization configuration options for `ITSendable` implementations.
 * Equivalent to decorators applied directly to the target sendable class.
 */
export interface ClassConfig {
  /**
   * Custom serialization name for the class.
   * Equivalent to the `name` parameter of the `@SerialName` decorator.
   * @see { SerialName }
   * @see { SerialNameOptions }
   */
  serialName?: string;

  /**
   * Custom serializer for the entire class.
   * Equivalent to the `with` parameter of the `@Serializable` decorator.
   * @see { Serializable }
   * @see { SerializableOptions }
   */
  customSerializer?: SerializerEntry<ESObject>;

  /**
   * Deserialization mode for the class.
   * Equivalent to the `deserializationMode` parameter of the `@Serializable` decorator.
   * @see { Serializable }
   * @see { SerializableOptions }
   */
  deserializationMode?: 'performance' | 'strict';
}

/**
 * Property-level serialization configuration options for `ITSendable` implementations.
 * Equivalent to decorators applied to individual properties of the target sendable class.
 */
export interface PropertyConfig {
  /**
   * Custom serialization name for the property.
   * Equivalent to the `name` parameter of the `@SerialName` decorator.
   * @see { SerialName }
   * @see { SerialNameOptions }
   */
  serialName?: string;

  /**
   * Whether the property is required for serialization/deserialization
   * When set to `true`, equivalent to the property being decorated with `@Required`.
   * @see { Required }
   * @default false
   */
  isRequired?: boolean;

  /**
   * Whether the property should be excluded from serialization/deserialization.
   * When set to `true`, equivalent to the property being decorated with `@Transient`
   * @see { Transient }
   * @default false
   */
  isTransient?: boolean;

  /**
   * Whether the property should be deserialized as a plain value.
   * When set to `true`, equivalent to the property being decorated with `@PlainValue`.
   * @see { PlainValue }
   * @default false
   */
  isPlainValue?: boolean;

  /**
   * Custom serializer for the specific property.
   * Equivalent to the `with` parameter of the `@Serializable` decorator.
   * @see { Serializable }
   * @see { SerializableOptions }
   */
  customSerializer?: SerializerEntry<ESObject>;
}