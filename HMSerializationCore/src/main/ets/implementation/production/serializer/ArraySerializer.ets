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
import { ArraySerializerDescriptor } from '../descriptor/CollectionDescriptors';

/**
 * todo by 叶宁 补充注释
 */
export class ArraySerializer<T> extends Serializer<Array<T>> {
  private readonly elementSerializer: Serializer<T>;
  readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<T>) {
    super();
    this.elementSerializer = elementSerializer;
    this.serialDescriptor = new ArraySerializerDescriptor(this.elementSerializer.serialDescriptor);
  }

  serialize(encoder: Encoder, value: Array<T>): void {
    encoder.encodeCollection(this.serialDescriptor, value.length, compositeEncoder => {
      value.forEach((item, index) => {
        return compositeEncoder.encodeSerializableElement(this.serialDescriptor, index, this.elementSerializer, item);
      });
    });
  }

  deserialize(decoder: Decoder): Array<T> {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
      const size = compositeDecoder.decodeCollectionSize(this.serialDescriptor);
      const result: Array<T> = [];
      for (let i = 0; i < size; i++) {
        result.push(compositeDecoder.decodeSerializableElement(this.serialDescriptor, i, this.elementSerializer));
      }
      return result;
    });
  }
}

export class ArraySerializerFactory extends SerializerFactory<Array<ESObject>> {
  private static readonly REQUIRED_SERIALIZERS = 1;

  getSerializer(...genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<Array<ESObject>> {
    this.validateSerializers(genericArgumentsSerializers);
    return new ArraySerializer(genericArgumentsSerializers[0]);
  }

  private validateSerializers(genericArgumentsSerializers: Serializer<ESObject>[]): void {
    if (genericArgumentsSerializers.length < ArraySerializerFactory.REQUIRED_SERIALIZERS) {
      throw new SerializationError(
        SerializationErrorCodes.TYPE_INFO_INCOMPLETE,
        `${ArraySerializer.name} requires ${ArraySerializerFactory.REQUIRED_SERIALIZERS} serializer parameter(s) but got ${genericArgumentsSerializers.length}.`
      );
    }
  }
}