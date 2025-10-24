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
import { HashSet } from '@kit.ArkTS';
import { Decoder } from '../../../interface/Decoding';
import { Encoder } from '../../../interface/Encoding';
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { Serializer } from '../../../interface/Serializer';
import { SetSerialDescriptor } from '../../descriptor/CollectionDescriptors';
import { BaseSerializerFactory } from '../BaseSerializerFactory';

/**
 * The serial name for @kit.ArkTS.HashSet type.
 */
const SERIAL_NAME = '@kit.ArkTS.HashSet';

/**
 * @brief The serializer for @kit.ArkTS.HashSet type.
 */
export class HashSetSerializer<T> extends Serializer<HashSet<T>> {
  private readonly elementSerializer: Serializer<T>;
  public readonly serialName: string;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<T>) {
    super();
    this.elementSerializer = elementSerializer;
    this.serialName = SERIAL_NAME;
    this.serialDescriptor = new SetSerialDescriptor(SERIAL_NAME, elementSerializer.serialDescriptor);
  }

  serialize(encoder: Encoder, value: HashSet<T>): ESObject {
    const set = new Set(value);
    return encoder.encodeSet(this.elementSerializer, set);
  }

  deserialize(decoder: Decoder, plain: ESObject): HashSet<T> {
    const set = decoder.decodeSet(this.elementSerializer, plain);
    const result = new HashSet<T>();
    set.forEach(value => {
      result.add(value);
    });
    return result;
  }
}

/**
 * @brief The factory for @kit.ArkTS.HashSet serializer.
 */
export class HashSetSerializerFactory extends BaseSerializerFactory<HashSet<ESObject>> {
  protected getSerialName(): string {
    return SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    return 1;
  }

  protected newSerializer(genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<HashSet<ESObject>> {
    return new HashSetSerializer(genericArgumentsSerializers[0]);
  }

  protected getSerializerName(): string {
    return HashSetSerializer.name;
  }
}