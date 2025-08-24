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
import { SetSerialDescriptor } from '../descriptor/CollectionDescriptors';
import { ArrayLikeSerializer } from './ArrayLikeSerializer';

/**
 * The serial name for set type.
 */
const SERIAL_NAME = 'Set';

/**
 * @brief The serializer for set type.
 */
export class SetSerializer<T> extends ArrayLikeSerializer<Set<T>, T> {
  readonly serialName: string = SERIAL_NAME;
  readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<T>) {
    super(elementSerializer);
    this.serialDescriptor = new SetSerialDescriptor(SERIAL_NAME, elementSerializer.serialDescriptor);
  }

  protected getCollectionSize(collection: Set<T>): number {
    return collection.size;
  }

  protected getIterable(collection: Set<T>): Iterable<T> {
    return collection.values();
  }

  protected newCollection(): Set<T> {
    return new Set();
  }

  protected push(collection: Set<T>, item: T): void {
    collection.add(item);
  }
}

export class SetSerializerFactory extends SerializerFactory<Set<ESObject>> {
  readonly serialName: string = SERIAL_NAME;
  private static readonly REQUIRED_SERIALIZERS = 1;

  getSerializer(...genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<Set<ESObject>> {
    this.validateSerializers(genericArgumentsSerializers);
    return new SetSerializer(genericArgumentsSerializers[0]);
  }

  private validateSerializers(genericArgumentsSerializers: Serializer<ESObject>[]): void {
    if (genericArgumentsSerializers.length < SetSerializerFactory.REQUIRED_SERIALIZERS) {
      throw new SerializationError(
        SerializationErrorCodes.TYPE_INFO_INCOMPLETE,
        `${SetSerializer.name} requires ${SetSerializerFactory.REQUIRED_SERIALIZERS} serializer parameter(s) but got ${genericArgumentsSerializers.length}.`
      );
    }
  }
}