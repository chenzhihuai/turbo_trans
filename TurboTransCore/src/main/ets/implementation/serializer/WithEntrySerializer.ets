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
import { Decoder } from '../../interface/Decoding';
import { Encoder } from '../../interface/Encoding';
import { SerialDescriptor } from '../../interface/SerialDescriptor';
import { Serializer } from '../../interface/Serializer';
import { SerializerEntry } from '../../interface/SerializerEntry';

/**
 * @brief A wrapper serializer that creates actual serializer immediately.
 */
export class WithEntrySerializer<T> extends Serializer<T> {
  private readonly actualSerializer: Serializer<T>;
  public readonly serialName: string;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(
    withEntry: SerializerEntry<T>,
    genericParameterSerializers: readonly Serializer<ESObject>[]
  ) {
    super();
    this.actualSerializer = this.getActualSerializer(withEntry, genericParameterSerializers);
    this.serialName = this.actualSerializer.serialName;
    this.serialDescriptor = this.actualSerializer.serialDescriptor;
  }

  serialize(encoder: Encoder, value: T): ESObject {
    return this.actualSerializer.serialize(encoder, value);
  }

  deserialize(decoder: Decoder, plain: ESObject): T {
    return this.actualSerializer.deserialize(decoder, plain);
  }

  private getActualSerializer(
    entry: SerializerEntry<T>,
    genericParameterSerializers: readonly Serializer<ESObject>[]
  ): Serializer<T> {
    if (entry.entryType === 'serializer') {
      return entry;
    }
    return entry.getSerializer(...genericParameterSerializers);
  }
}