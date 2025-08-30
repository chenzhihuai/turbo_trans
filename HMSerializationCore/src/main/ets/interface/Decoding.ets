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
import { DeserializeStrategy } from './Serializer';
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
  decodeUndefined(): undefined;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeNull(): null;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeBoolean(): boolean;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeNumber(): number;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeBigint(): bigint;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeString(): string;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeEnum(enumDescriptor: SerialDescriptor): number;

  beginStructure(descriptor: SerialDescriptor): CompositeDecoder;

  decodeStructure<T>(descriptor: SerialDescriptor, block: (compositeDecoder: CompositeDecoder) => T): T;

  /**
   * todo by 叶宁 暂定：无法返回合法的返回值时，抛出异常
   * @returns
   */
  decodeSerializableValue<T>(deserializer: DeserializeStrategy<T>): T;

}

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

export namespace CompositeDecoder {

  export const DECODE_DONE = -1;

  export const DECODE_UNKNOWN_NAME = -2;

}