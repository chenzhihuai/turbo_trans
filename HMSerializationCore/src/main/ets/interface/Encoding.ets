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
import { SerializeStrategy } from './Serializer';
import { SerializersModule } from './SerializersModule';

/**
 * todo by 叶宁 补充该文件的注释
 */
export interface Encoder {

  readonly serializersModule: SerializersModule;

  encodeUndefined(): void;

  encodeNull(): void;

  encodeBoolean(value: boolean): void;

  encodeNumber(value: number): void;

  encodeString(value: string): void;

  encodeBigint(value: bigint): void;

  encodeEnum(enumDescriptor: SerialDescriptor, index: number): void;

  beginStructure(descriptor: SerialDescriptor): CompositeEncoder;

  encodeStructure(descriptor: SerialDescriptor, block: (encoder: CompositeEncoder) => void): void;

  beginCollection(descriptor: SerialDescriptor, collectionSize: number): CompositeEncoder;

  encodeCollection(
    descriptor: SerialDescriptor,
    collectionSize: number,
    block: (encoder: CompositeEncoder) => void
  ): void;

  encodeSerializableValue<T>(serializer: SerializeStrategy<T>, value: T): void;

}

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

