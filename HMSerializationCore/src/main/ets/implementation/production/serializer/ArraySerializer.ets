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
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { SerializationError } from '../../../interface/SerializationError';
import { SerializationErrorCodes } from '../../../interface/SerializationErrorCodes';
import { Serializer } from '../../../interface/Serializer';
import { SerializerFactory } from '../../../interface/SerializerFactory';
import { ArraySerialDescriptor } from '../descriptor/CollectionDescriptors';
import { ArrayLikeSerializer } from './ArrayLikeSerializer';

/**
 * The serial name for array type.
 */
const SERIAL_NAME = 'Array';

/**
 * @brief The serializer for array type.
 */
export class ArraySerializer<T> extends ArrayLikeSerializer<Array<T>, T> {
  readonly serialName: string = SERIAL_NAME;
  readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<T>) {
    super(elementSerializer);
    this.serialDescriptor = new ArraySerialDescriptor(SERIAL_NAME, elementSerializer.serialDescriptor);
  }

  protected getCollectionSize(collection: T[]): number {
    return collection.length;
  }

  protected getIterable(collection: T[]): Iterable<T> {
    return collection[Symbol.iterator]();
  }

  protected newCollection(): T[] {
    return [];
  }

  protected push(collection: T[], item: T): void {
    collection.push(item);
  }
}

/**
 * @brief The serializer factory for array type.
 */
export class ArraySerializerFactory extends SerializerFactory<Array<ESObject>> {
  readonly serialName = SERIAL_NAME;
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