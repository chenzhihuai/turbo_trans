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
import { lang } from '@kit.ArkTS';
import { SerializerEntry } from '../interface/SerializerEntry';
import { ClassAndPropertyDecorator } from './DecoratorTypes';

/**
 * @Brief The main entry point to the serialization process.
 * When applied to a class, it means the serialization plugin will automatically generate Serializer and SerializerFactory classes for the class,
 * and thus the class gain the ability to serialize and deserialize with strategy under instructions of decorators and options.
 * When applied to property, it means // todo by 叶宁 后面补充完整.
 * @see {@link Serializer}.         // todo by 叶宁 补齐正确的类型链接.
 * @see {@link SerializerFactory}.  // todo by 叶宁 补齐正确的类型链接.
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
   * Specifies the serializer factory to use.
   * Default: auto-generated serializer factory.
   */
  with?: SerializerEntry<ESObject>;

  /**
   * todo by 叶宁 加一个注释, 说明生成的sendable类会删除所有的注解, 并说明这是@Sendable注解的限制
   * Specifies whether generates a sendable version class for the class or not.
   * Only works when Serializable is applied to class.
   * @example You can get sendable version class instance by following method:
   *   const sendableVersionInstance = (originInstance as object as IHMSerializable).convertToSendable();
   *   Type of sendableVersionInstance is ISendable
   * @default false.
   * @see {@link IHMSerializable}. // todo by 叶宁 补齐正确的类型链接.
   * @see {@link lang.ISendable}.  // todo by 叶宁 考虑如何在不导入的前提下, 链接到ISendable.
   */
  generateSendable?: boolean;

  /**
   * Specifies the deserialization mode.
   * Only works when Serializable is applied to class.
   * - `coarse` mode:
   *     - Prioritizes speed and performance.
   *     - `ignoreUnknownKeys` option is ineffective, functionally equivalent to being permanently `true`.
   *     - `coerceInputValues` option is ineffective, functionally equivalent to being permanently `false`.
   *     - When a property's type is `undefined` or includes `undefined` and has a default value:
   *       If the property exists in the serialized data with a value of `null`,
   *       it will be deserialized to the default value rather than `undefined` value.
   *
   * - `precise` mode:
   *     - Prioritizes accuracy.
   *     - `ignoreUnknownKeys` option functions normally.
   *     - `coerceInputValues` option functions normally.
   *     - When a property's type is `undefined` or includes `undefined` and has a default value:
   *       If the property exists in the serialized data with a value of `null`,
   *       it will be deserialized to `undefined` value rather than the default value.
   */
  deserializationMode?: 'coarse' | 'precise';
}
