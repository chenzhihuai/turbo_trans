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
import { SerializersModule } from '../../interface/SerializersModule';
import { SerialKind } from '../../interface/SerialKind';
import { TypeKey } from '../../interface/TypeKey';
import { buildSerialDescriptor } from '../descriptor/UniversalSerialDescriptor';

/**
 * @brief A wrapper serializer that create actual serializer each time serialize/deserialize is called.
 */
export class WithEntryContextualSerializer<T> extends Serializer<T> {
  private readonly withEntry: SerializerEntry<T>;
  private readonly genericTypes: readonly TypeKey<ESObject>[];
  readonly serialName: string;
  readonly serialDescriptor: SerialDescriptor;

  constructor(
    withEntry: SerializerEntry<T>,
    genericTypes: readonly TypeKey<ESObject>[]
  ) {
    super();
    this.withEntry = withEntry;
    this.genericTypes = genericTypes;
    this.serialName = this.withEntry.serialName;
    this.serialDescriptor = buildSerialDescriptor('TurboTrans.WithEntrySerializer', SerialKind.CONTEXTUAL);
  }

  serialize(encoder: Encoder, value: T): ESObject {
    const actualSerializer = this.getActualSerializer(encoder.serializersModule);
    return actualSerializer.serialize(encoder, value);
  }

  deserialize(decoder: Decoder, plain: ESObject): T {
    const actualSerializer = this.getActualSerializer(decoder.serializersModule);
    return actualSerializer.deserialize(decoder, plain);
  }

  private getActualSerializer(serializersModel: SerializersModule): Serializer<T> {
    if (this.withEntry.entryType === 'serializer') {
      return this.withEntry;
    }
    const genericSerializers: readonly Serializer<ESObject>[] = this.genericTypes.map(genericType => {
      return serializersModel.resolveSerializer(genericType);
    });
    return this.withEntry.getSerializer(...genericSerializers);
  }
}