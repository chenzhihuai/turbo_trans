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

import { collections } from '@kit.ArkTS';
import { Decoder } from '../../../../interface/Decoding';
import { Encoder } from '../../../../interface/Encoding';
import { SerialDescriptor } from '../../../../interface/SerialDescriptor';
import { Serializer } from '../../../../interface/Serializer';
import { AllSendableTypes } from '../../../../type/Sendable';
import { MapSerialDescriptor } from '../../../descriptor/CollectionDescriptors';
import { BaseSerializerFactory } from '../../BaseSerializerFactory';

/**
 * The serial name for collections.Map type.
 */
const SERIAL_NAME = '@kit.ArkTS.collections.Map';

/**
 * @brief The serializer for collections.Map type.
 */
export class CollectionsMapSerializer<K, V>
  extends Serializer<collections.Map<K, V>> {
  private readonly keySerializer: Serializer<K>;
  private readonly valueSerializer: Serializer<V>;
  public readonly serialName: string = SERIAL_NAME;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(keySerializer: Serializer<K>, valueSerializer: Serializer<V>) {
    super();
    this.keySerializer = keySerializer;
    this.valueSerializer = valueSerializer;
    this.serialDescriptor = new MapSerialDescriptor(
      SERIAL_NAME,
      this.keySerializer.serialDescriptor,
      this.valueSerializer.serialDescriptor
    );
  }

  serialize(encoder: Encoder, value: collections.Map<K, V>): ESObject {
    const map = new Map(value);
    return encoder.encodeMap(this.keySerializer, this.valueSerializer, map);
  }

  deserialize(decoder: Decoder, plain: ESObject): collections.Map<K, V> {
    const decodedMap = decoder.decodeMap(this.keySerializer, this.valueSerializer, plain);
    return new collections.Map(decodedMap);
  }
}

/**
 * @brief The serializer factory for collections.Map type.
 */
export class CollectionsMapSerializerFactory
  extends BaseSerializerFactory<collections.Map<AllSendableTypes, AllSendableTypes>> {
  protected getSerialName(): string {
    return SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    return 2;
  }

  protected newSerializer(
    genericArgumentsSerializers: Serializer<ESObject>[]
  ): Serializer<collections.Map<AllSendableTypes, AllSendableTypes>> {
    return new CollectionsMapSerializer(genericArgumentsSerializers[0], genericArgumentsSerializers[1]);
  }

  protected getSerializerName(): string {
    return CollectionsMapSerializer.name;
  }
}