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
import {
  BaseSerializerFactory,
  buildClassSerialDescriptor,
  Decoder,
  Encoder,
  SerialDescriptor,
  Serializer,
  StringSerializer
} from '@hadss/hmserialization-core';
import { WithCustomEntry } from './WithCustomEntry';

/**
 * Serial name of WithCustomEntry class.
 */
const SERIAL_NAME = "WithCustomEntry";

/**
 * @brief The serializer for WithCustomEntry.
 */
export class WithCustomEntrySerializer<T> extends Serializer<WithCustomEntry<T>> {
  private readonly theOnlyGenericParameterSerializer: Serializer<T>;
  readonly serialName: string;
  readonly serialDescriptor: SerialDescriptor;

  constructor(theOnlyGenericParameterSerializer: Serializer<T>) {
    super();
    this.theOnlyGenericParameterSerializer = theOnlyGenericParameterSerializer;
    this.serialName = SERIAL_NAME;
    this.serialDescriptor = buildClassSerialDescriptor(
      SERIAL_NAME,
      builder => {
        builder.element({
          elementName: 'concreteTypeProperty',
          descriptor: StringSerializer.INSTANCE.serialDescriptor
        });
        builder.element({
          elementName: 'genericTypeProperty',
          descriptor: this.theOnlyGenericParameterSerializer.serialDescriptor
        });
      }
    );
  }

  serialize(encoder: Encoder, value: WithCustomEntry<T>): void {
    encoder.encodeStructure(this.serialDescriptor, compositeEncoder => {
      compositeEncoder.encodeStringElement(
        this.serialDescriptor,
        0,
        value.concreteTypeProperty
      );
      compositeEncoder.encodeSerializableElement(
        this.serialDescriptor,
        1,
        this.theOnlyGenericParameterSerializer,
        value.genericTypeProperty
      );
    });
  }

  deserialize(decoder: Decoder): WithCustomEntry<T> {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
      return new WithCustomEntry(
        compositeDecoder.decodeStringElement(
          this.serialDescriptor,
          0
        ),
        compositeDecoder.decodeSerializableElement(
          this.serialDescriptor,
          1,
          this.theOnlyGenericParameterSerializer
        )
      );
    });
  }
}

/**
 * @brief The serializer factory for WithCustomEntry.
 */
export class WithCustomEntrySerializerFactory extends BaseSerializerFactory<WithCustomEntry<ESObject>> {
  protected getSerialName(): string {
    return SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    return 1;
  }

  protected newSerializer(genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<WithCustomEntry<ESObject>> {
    return new WithCustomEntrySerializer(genericArgumentsSerializers[0]);
  }

  protected getSerializerName(): string {
    return WithCustomEntrySerializer.name;
  }
}