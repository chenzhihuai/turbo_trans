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
 * todo by 叶宁 补充该文件的注释
 */
export interface Encoder {

  readonly serializersModule: SerializersModule;

  encodeUndefined(): ESObject;

  encodeNull(): ESObject;

  encodeBoolean(value: boolean): ESObject;

  encodeNumber(value: number): ESObject;

  encodeString(value: string): ESObject;

  encodeBigint(value: bigint): ESObject;

  encodeEnum(enumDescriptor: SerialDescriptor, index: number): ESObject;

  encodeArray<T>(elementSerializer: Serializer<T>, value: ArrayLike<T>): ESObject;

  encodeSet<T>(elementSerializer: Serializer<T>, value: Set<T>): ESObject;

  encodeMap<K, V>(keySerializer: Serializer<K>, valueSerializer: Serializer<V>, value: Map<K, V>): ESObject;

  encodeRecord<K extends number | string, V>(valueSerializer: Serializer<V>, value: Record<K, V>): ESObject;

  newObject(): object;

  encodeUndefinedElement(object: object, key: string): void;

  /**
   * @deprecated Use {@link encodeUndefinedElement} instead.
   */
  encodeUndefinedElementOld(descriptor: SerialDescriptor, index: number, object: object): void;

  encodeNullElement(object: object, key: string): void;

  /**
   * @deprecated Use {@link encodeNullElement} instead.
   */
  encodeNullElementOld(descriptor: SerialDescriptor, index: number, object: object): void;

  encodeBooleanElement(object: object, key: string, element: boolean): void;

  /**
   * @deprecated Use {@link encodeBooleanElement} instead.
   */
  encodeBooleanElementOld(descriptor: SerialDescriptor, index: number, object: object, element: boolean): void;

  encodeNumberElement(object: object, key: string, element: number): void;

  /**
   * @deprecated Use {@link encodeNumberElement} instead.
   */
  encodeNumberElementOld(descriptor: SerialDescriptor, index: number, object: object, element: number): void;

  encodeStringElement(object: object, key: string, element: string): void;

  /**
   * @deprecated Use {@link encodeStringElement} instead.
   */
  encodeStringElementOld(descriptor: SerialDescriptor, index: number, object: object, element: string): void;

  encodeBigintElement(object: object, key: string, element: bigint): void;

  /**
   * @deprecated Use {@link encodeBigintElement} instead.
   */
  encodeBigintElementOld(descriptor: SerialDescriptor, index: number, object: object, element: bigint): void;

  encodeSerializableElement<T>(
    object: object,
    key: string,
    serializer: SerializeStrategy<T>,
    element: T,
  ): void;

  /**
   * @deprecated Use {@link encodeSerializableElement} instead.
   */
  encodeSerializableElementOld<T>(
    descriptor: SerialDescriptor,
    index: number,
    serializer: SerializeStrategy<T>,
    object: object,
    element: T,
  ): void;

}

/**
 * @deprecated Use {@link Encoder} instead.
 */
export interface CompositeEncoder {

  readonly serializersModule: SerializersModule;

  encodeUndefinedElement(descriptor: SerialDescriptor, index: number): void;

  encodeNullElement(descriptor: SerialDescriptor, index: number): void;

  encodeBooleanElement(descriptor: SerialDescriptor, index: number, value: boolean): void;

  encodeNumberElement(descriptor: SerialDescriptor, index: number, value: number): void;

  encodeStringElement(descriptor: SerialDescriptor, index: number, value: string): void;

  encodeBigintElement(descriptor: SerialDescriptor, index: number, value: bigint): void;

  encodeSerializableElement<T>(
    descriptor: SerialDescriptor,
    index: number,
    serializer: SerializeStrategy<T>,
    value: T
  ): void;

  endStructure(descriptor: SerialDescriptor): void;

}

