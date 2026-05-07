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
import { Decoder } from '../../../../interface/Decoding';
import { Encoder } from '../../../../interface/Encoding';
import { SerialDescriptor } from '../../../../interface/SerialDescriptor';
import { Serializer } from '../../../../interface/Serializer';
import { ArraySerialDescriptor } from '../../../descriptor/CollectionDescriptors';
import { ArraySerializer } from '../../ArraySerializer';
import { BaseSerializerFactory } from '../../BaseSerializerFactory';
import { collections } from '@kit.ArkTS';
import { AllSendableTypes } from '../../../../type/Sendable';

/**
 * The serial name for collections.Array type.
 */
const SERIAL_NAME = '@kit.ArkTS.collections.Array';

/**
 * @brief The serializer for collections.Array type.
 */
export class CollectionsArraySerializer<T> extends Serializer<collections.Array<T>> {
  private readonly elementSerializer: Serializer<T>;
  public readonly serialName: string = SERIAL_NAME;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<T>) {
    super();
    this.elementSerializer = elementSerializer;
    this.serialDescriptor = new ArraySerialDescriptor(SERIAL_NAME, elementSerializer.serialDescriptor);
  }

  serialize(encoder: Encoder, value: collections.Array<T>): ESObject {
    const arr = [...value];
    return encoder.encodeArray(this.elementSerializer, arr);
  }

  deserialize(decoder: Decoder, plain: ESObject): collections.Array<T> {
    const decodedArray = decoder.decodeArray(this.elementSerializer, plain);
    return new collections.Array(...decodedArray);
  }
}

/**
 * @brief The serializer factory for collections.Array type.
 */
export class CollectionsArraySerializerFactory extends BaseSerializerFactory<collections.Array<AllSendableTypes>> {
  protected getSerialName(): string {
    return SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    return 1;
  }

  protected newSerializer(
    genericArgumentsSerializers: Serializer<ESObject>[]
  ): Serializer<collections.Array<AllSendableTypes>> {
    return new CollectionsArraySerializer<AllSendableTypes>(genericArgumentsSerializers[0]);
  }

  protected getSerializerName(): string {
    return ArraySerializer.name;
  }
}