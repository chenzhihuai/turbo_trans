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
import { ArraySerialDescriptor } from '../../descriptor/CollectionDescriptors';
import { BaseSerializerFactory } from '../BaseSerializerFactory';
import { List } from '@kit.ArkTS';

/**
 * The serial name for @kit.ArkTS.List type.
 */
const SERIAL_NAME = '@kit.ArkTS.List';

/**
 * @brief The serializer for @kit.ArkTS.List type.
 */
export class ListSerializer<T> extends Serializer<List<T>> {
  private readonly elementSerializer: Serializer<T>;
  public readonly serialName: string;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<T>) {
    super();
    this.elementSerializer = elementSerializer;
    this.serialName = SERIAL_NAME;
    this.serialDescriptor = new ArraySerialDescriptor(SERIAL_NAME, elementSerializer.serialDescriptor);
  }

  serialize(encoder: Encoder, value: List<T>): ESObject {
    return encoder.encodeArray<T>(this.elementSerializer, value.convertToArray());
  }

  deserialize(decoder: Decoder, plain: ESObject): List<T> {
    const arr = decoder.decodeArray(this.elementSerializer, plain);
    const result = new List<T>();

    // Convert decoded array to List while maintaining original order
    // Using reverse traversal with head insertion since List is implemented as a linked list.
    // Traverse array in reverse and insert at head to preserve original order
    // This optimizes performance for linked list structures (O(1) head insertion vs O(n) tail insertion).
    for (let i = arr.length - 1; i >= 0; i--) {
      result.insert(arr[i], 0);
    }

    return result;
  }
}

/**
 * @brief The serializer factory for @kit.ArkTS.List type.
 */
export class ListSerializerFactory extends BaseSerializerFactory<List<ESObject>> {
  protected getSerialName(): string {
    return SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    return 1;
  }

  protected newSerializer(genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<List<ESObject>> {
    return new ListSerializer(genericArgumentsSerializers[0]);
  }

  protected getSerializerName(): string {
    return ListSerializer.name;
  }
}