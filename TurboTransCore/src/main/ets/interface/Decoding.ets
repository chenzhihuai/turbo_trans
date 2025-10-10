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
import { DeserializeStrategy, Serializer } from './Serializer';
import { SerializersModule } from './SerializersModule';

/**
 * todo by 叶宁 补充该文件的注释
 */
export interface Decoder {

  readonly serializersModule: SerializersModule;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeUndefined(plain: ESObject): undefined;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeNull(plain: ESObject): null;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeBoolean(plain: ESObject): boolean;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeNumber(plain: ESObject): number;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeBigint(plain: ESObject): bigint;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeString(plain: ESObject): string;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns Element index in enum, may be {@link DecodedElementIndex.UNKNOWN_NAME}.
   */
  decodeEnum(enumDescriptor: SerialDescriptor, plain: ESObject): number;

  decodeArray<T>(elementSerializer: Serializer<T>, plain: ESObject): T[];

  decodeSet<T>(elementSerializer: Serializer<T>, plain: ESObject): Set<T>;

  decodeMap<K, V>(keySerializer: Serializer<K>, valueSerializer: Serializer<V>, plain: ESObject): Map<K, V>;

  decodeRecord<K extends number | string, V>(valueSerializer: Serializer<V>, plain: ESObject): Record<K, V>;

  decodeElementIndex(descriptor: SerialDescriptor, key: string, value: ESObject): number;

  /**
   * @deprecated Use {@link Decoder.decodeUndefined} instead.
   */
  decodeUndefinedElement(plain: ESObject, descriptor: SerialDescriptor, index: number): undefined;

  /**
   * @deprecated Use {@link Decoder.decodeNull} instead.
   */
  decodeNullElement(plain: ESObject, descriptor: SerialDescriptor, index: number): null;

  /**
   * @deprecated Use {@link Decoder.decodeBoolean} instead.
   */
  decodeBooleanElement(plain: ESObject, descriptor: SerialDescriptor, index: number): boolean;

  /**
   * @deprecated Use {@link Decoder.decodeNumber} instead.
   */
  decodeNumberElement(plain: ESObject, descriptor: SerialDescriptor, index: number): number;

  /**
   * @deprecated Use {@link Decoder.decodeString} instead.
   */
  decodeStringElement(plain: ESObject, descriptor: SerialDescriptor, index: number): string;

  /**
   * @deprecated Use {@link Decoder.decodeBigint} instead.
   */
  decodeBigintElement(plain: ESObject, descriptor: SerialDescriptor, index: number): bigint;

  /**
   * @deprecated Use {@link DeserializerStrategy.deserialize} instead.
   */
  decodeSerializableElement<T>(
    plain: ESObject,
    descriptor: SerialDescriptor,
    index: number,
    deserializer: DeserializeStrategy<T>,
  ): T;

}

/**
 * @brief Special decoded element index.
 */
export namespace DecodedElementIndex {

  /**
   * Indicating that the corresponding name element is not exist.
   */
  export const UNKNOWN_NAME = -2;

  /**
   * Indicating that the corresponding name element can be ignored.
   */
  export const IGNORED_NAME = -3;

}

/**
 * @deprecated Use {@link Decoder} instead.
 */
export interface CompositeDecoder {

  readonly serializersModule: SerializersModule;

  decodeSequentially(): boolean;

  decodeElementIndex(descriptor: SerialDescriptor): number;

  decodeCollectionSize(descriptor: SerialDescriptor): number;

  decodeUndefinedElement(descriptor: SerialDescriptor, index: number): undefined;

  decodeNullElement(descriptor: SerialDescriptor, index: number): null;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeBooleanElement(descriptor: SerialDescriptor, index: number): boolean;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeNumberElement(descriptor: SerialDescriptor, index: number): number;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeStringElement(descriptor: SerialDescriptor, index: number): string;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeBigintElement(descriptor: SerialDescriptor, index: number): bigint;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeSerializableElement<T>(
    descriptor: SerialDescriptor,
    index: number,
    deserializer: DeserializeStrategy<T>,
    previousValue?: T | undefined
  ): T;

  endStructure(descriptor: SerialDescriptor): void;

}

/**
 * @deprecated Use {@link DecodedElementIndex} instead.
 */
export namespace CompositeDecoder {

  export const DECODE_DONE = -1;

  export const DECODE_UNKNOWN_NAME = -2;

}