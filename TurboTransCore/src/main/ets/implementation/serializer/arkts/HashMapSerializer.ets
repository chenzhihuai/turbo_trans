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
import { Decoder } from '../../../interface/Decoding';
import { Encoder } from '../../../interface/Encoding';
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { Serializer } from '../../../interface/Serializer';
import { MapSerialDescriptor } from '../../descriptor/CollectionDescriptors';
import { BaseSerializerFactory } from '../BaseSerializerFactory';
import { HashMap } from '@kit.ArkTS';

/**
 * The serial name for @kit.ArkTS.HashMap type.
 */
const SERIAL_NAME = '@kit.ArkTS.HashMap';

/**
 * @brief The serializer for @kit.ArkTS.HashMap type.
 */
export class HashMapSerializer<K, V> extends Serializer<HashMap<K, V>> {
  private readonly keySerializer: Serializer<K>;
  private readonly valueSerializer: Serializer<V>;
  public readonly serialName: string;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(keySerializer: Serializer<K>, valueSerializer: Serializer<V>) {
    super();
    this.keySerializer = keySerializer;
    this.valueSerializer = valueSerializer;
    this.serialName = SERIAL_NAME;
    this.serialDescriptor = new MapSerialDescriptor(
      SERIAL_NAME,
      this.keySerializer.serialDescriptor,
      this.valueSerializer.serialDescriptor
    );
  }

  serialize(encoder: Encoder, value: HashMap<K, V>): ESObject {
    const map = new Map(value);
    return encoder.encodeMap(this.keySerializer, this.valueSerializer, map);
  }

  deserialize(decoder: Decoder, plain: ESObject): HashMap<K, V> {
    const map = decoder.decodeMap(this.keySerializer, this.valueSerializer, plain);
    const result = new HashMap<K, V>();
    for (const entry of map) {
      result.set(entry[0], entry[1]);
    }
    return result;
  }
}

/**
 * @brief The serializer factory for @kit.ArkTS.HashMap type.
 */
export class HashMapSerializerFactory extends BaseSerializerFactory<HashMap<ESObject, ESObject>> {
  protected getSerialName(): string {
    return SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    return 2;
  }

  protected newSerializer(
    genericArgumentsSerializers: Serializer<ESObject>[]
  ): Serializer<HashMap<ESObject, ESObject>> {
    return new HashMapSerializer(genericArgumentsSerializers[0], genericArgumentsSerializers[1]);
  }

  protected getSerializerName(): string {
    return HashMapSerializer.name;
  }
}