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
import { StructureKind } from '../../interface/SerialKind';
import { buildSerialDescriptor } from '../descriptor/UniversalSerialDescriptor';
import { BaseSerializerFactory } from './BaseSerializerFactory';

/**
 * The serial name for tuple type.
 */
const SERIAL_NAME = 'Tuple';

/**
 * @brief The serializer for tuple type.
 */
export class TupleSerializer<T extends ESObject[]> extends Serializer<T> {
  private readonly elementSerializers: Serializer<ESObject>[];
  public readonly serialName: string = SERIAL_NAME;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializers: Serializer<ESObject>[]) {
    super();
    this.elementSerializers = elementSerializers;
    this.serialDescriptor = buildSerialDescriptor(this.serialName, StructureKind.ARRAY, builder => {
      for (let i = 0; i < elementSerializers.length; i++) {
        const fixedSerializer: Serializer<ESObject> = this.elementSerializers[i];
        builder.element({
          elementName: i.toString(),
          descriptor: fixedSerializer.serialDescriptor
        });
      }
    });
  }

  serialize(encoder: Encoder, value: T): ESObject {
    return encoder.encodeTuple<T>(this.elementSerializers, value);
  }

  deserialize(decoder: Decoder, plain: ESObject): T {
    return decoder.decodeTuple(this.elementSerializers, plain);
  }
}

/**
 * @brief The serializer factory for tuple type.
 */
export class TupleSerializerFactory extends BaseSerializerFactory<ESObject[]> {
  protected getSerialName(): string {
    return SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    // Tuple is not a native TypeScript type,
    // but can be regarded as a special type with variable-length generic parameters.
    return 0;
  }

  protected newSerializer(genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<ESObject[]> {
    return new TupleSerializer(genericArgumentsSerializers);
  }

  protected getSerializerName(): string {
    return TupleSerializer.name;
  }
}