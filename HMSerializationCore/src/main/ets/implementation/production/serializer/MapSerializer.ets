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
import { SerializationError } from '../../../interface/SerializationError';
import { SerializationErrorCodes } from '../../../interface/SerializationErrorCodes';
import { Serializer } from '../../../interface/Serializer';
import { SerializerFactory } from '../../../interface/SerializerFactory';
import { MapSerialDescriptor } from '../descriptor/CollectionDescriptors';

/**
 * The serial name for map type.
 */
const SERIAL_NAME = 'Map';

/**
 * @brief The serializer for map type.
 */
export class MapSerializer<K, V> extends Serializer<Map<K, V>> {
  private readonly keySerializer: Serializer<K>;
  private readonly valueSerializer: Serializer<V>;
  readonly serialName: string = SERIAL_NAME;
  readonly serialDescriptor: SerialDescriptor;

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

  serialize(encoder: Encoder, value: Map<K, V>): void {
    encoder.encodeCollection(this.serialDescriptor, value.size, compositeEncoder => {
      let index = 0;
      for (const entry of value.entries()) {
        compositeEncoder.encodeSerializableElement(this.serialDescriptor, index++, this.keySerializer, entry[0]);
        compositeEncoder.encodeSerializableElement(this.serialDescriptor, index++, this.valueSerializer, entry[1]);
      }
    });
  }

  deserialize(decoder: Decoder): Map<K, V> {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
      const size = compositeDecoder.decodeCollectionSize(this.serialDescriptor);
      const result: Map<K, V> = new Map();
      for (let i = 0; i < size; i += 2) {
        const key = compositeDecoder.decodeSerializableElement(this.serialDescriptor, i, this.keySerializer);
        const value = compositeDecoder.decodeSerializableElement(this.serialDescriptor, i + 1, this.valueSerializer);
        result.set(key, value);
      }
      return result;
    });
  }
}

/**
 * @brief The serializer factory for map type.
 */
export class MapSerializerFactory extends SerializerFactory<Map<ESObject, ESObject>> {
  readonly serialName: string = SERIAL_NAME;
  private static readonly REQUIRED_SERIALIZERS = 2;

  getSerializer(...genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<Map<ESObject, ESObject>> {
    this.validateSerializers(genericArgumentsSerializers);
    return new MapSerializer(genericArgumentsSerializers[0], genericArgumentsSerializers[1]);
  }

  private validateSerializers(genericArgumentsSerializers: Serializer<ESObject>[]): void {
    if (genericArgumentsSerializers.length < MapSerializerFactory.REQUIRED_SERIALIZERS) {
      throw new SerializationError(
        SerializationErrorCodes.TYPE_INFO_INCOMPLETE,
        `${MapSerializer.name} requires ${MapSerializerFactory.REQUIRED_SERIALIZERS} serializer parameter(s) but got ${genericArgumentsSerializers.length}.`
      );
    }
  }
}