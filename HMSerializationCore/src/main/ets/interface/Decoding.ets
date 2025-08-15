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
import { DeserializeStrategy, SerializeStrategy } from './Serializer';
import { SerializersModule } from './SerializersModule';

/**
 * todo by 叶宁 补充该文件的注释
 */
export interface Decoder {

  readonly serializersModule: SerializersModule;

  decodeNull(): null | undefined;

  decodeUndefined(): undefined;

  decodeBoolean(): boolean | undefined;

  decodeNumber(): number | undefined;

  decodeString(): string | undefined;

  decodeEnum(enumDescriptor: SerialDescriptor): number | undefined;

  beginStructure(descriptor: SerialDescriptor): CompositeDecoder;

  decodeSerializableValue<T extends object>(deserializer: DeserializeStrategy<T>): T | undefined;

}

export interface CompositeDecoder {

  readonly serializersModule: SerializersModule;

  endStructure(descriptor: SerialDescriptor): void;

  decodeSequentially(): boolean;

  decodeElementIndex(descriptor: SerialDescriptor): number;

  decodeCollectionSize(descriptor: SerialDescriptor): number;

  decodeBooleanElement(descriptor: SerialDescriptor, index: number): boolean | undefined;

  decodeNumberElement(descriptor: SerialDescriptor, index: number): number | undefined;

  decodeStringElement(descriptor: SerialDescriptor, index: number): string | undefined;

  decodeSerializableElement<T extends object>(
    descriptor: SerialDescriptor,
    index: number,
    deserializer: SerializeStrategy<T>,
    previousValue: T | undefined
  ): T | undefined;

}

export namespace CompositeDecoder {

  export const DECODE_DONE = -1;

  export const DECODE_UNKNOWN_NAME = -2;

}