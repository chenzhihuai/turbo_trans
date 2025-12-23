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
import { Decoder } from '../../interface/Decoding';
import { Encoder } from '../../interface/Encoding';
import { SerialDescriptor } from '../../interface/SerialDescriptor';
import { Serializer } from '../../interface/Serializer';
import { ArraySerialDescriptor } from '../descriptor/CollectionDescriptors';
import { BaseSerializerFactory } from './BaseSerializerFactory';

/**
 * The serial name for array type.
 */
const SERIAL_NAME = 'Array';

/**
 * @brief The serializer for array type.
 */
export class ArraySerializer<T> extends Serializer<T[]> {
  private readonly elementSerializer: Serializer<T>;
  public readonly serialName: string = SERIAL_NAME;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<T>) {
    super();
    this.elementSerializer = elementSerializer;
    this.serialDescriptor = new ArraySerialDescriptor(SERIAL_NAME, elementSerializer.serialDescriptor);
  }

  serialize(encoder: Encoder, value: T[]): ESObject {
    return encoder.encodeArray(this.elementSerializer, value);
  }

  deserialize(decoder: Decoder, plain: ESObject): T[] {
    return decoder.decodeArray(this.elementSerializer, plain);
  }
}

/**
 * @brief The serializer factory for array type.
 */
export class ArraySerializerFactory extends BaseSerializerFactory<ESObject[]> {
  protected getSerialName(): string {
    return SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    return 1;
  }

  protected newSerializer(genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<ESObject[]> {
    return new ArraySerializer(genericArgumentsSerializers[0]);
  }

  protected getSerializerName(): string {
    return ArraySerializer.name;
  }
}