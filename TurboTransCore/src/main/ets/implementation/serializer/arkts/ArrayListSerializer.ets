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
import { ArrayList } from '@kit.ArkTS';
import { ArraySerialDescriptor } from '../../descriptor/CollectionDescriptors';
import { BaseSerializerFactory } from '../BaseSerializerFactory';

/**
 * The serial name for @kit.ArkTS.ArrayList type.
 */
const SERIAL_NAME = '@kit.ArkTS.ArrayList';

/**
 * @brief The serializer for @kit.ArkTS.ArrayList type.
 */
export class ArrayListSerializer<T> extends Serializer<ArrayList<T>> {
  private readonly elementSerializer: Serializer<T>;
  public readonly serialName: string;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<T>) {
    super();
    this.elementSerializer = elementSerializer;
    this.serialName = SERIAL_NAME;
    this.serialDescriptor = new ArraySerialDescriptor(SERIAL_NAME, elementSerializer.serialDescriptor);
  }

  serialize(encoder: Encoder, value: ArrayList<T>): ESObject {
    return encoder.encodeArray<T>(this.elementSerializer, value.convertToArray());
  }

  deserialize(decoder: Decoder, plain: ESObject): ArrayList<T> {
    const arr = decoder.decodeArray(this.elementSerializer, plain);
    const result = new ArrayList<T>();
    result.increaseCapacityTo(arr.length);
    return arr.reduce<ArrayList<T>>((previousValue, currentValue) => {
      previousValue.add(currentValue);
      return previousValue;
    }, result);
  }
}

/**
 * @brief The serializer factory for @kit.ArkTS.ArrayList type.
 */
export class ArrayListSerializerFactory extends BaseSerializerFactory<ArrayList<ESObject>> {
  protected getSerialName(): string {
    return SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    return 1;
  }

  protected newSerializer(genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<ArrayList<ESObject>> {
    return new ArrayListSerializer(genericArgumentsSerializers[0]);
  }

  protected getSerializerName(): string {
    return ArrayListSerializer.name;
  }
}