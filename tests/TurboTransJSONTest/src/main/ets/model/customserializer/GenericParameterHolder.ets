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
  Serializable,
  Serializer,
  StringSerializer
} from '@hadss/turbo-trans-core';

/**
 * @brief A simple demonstration model class with a single generic parameter, designed to simplify
 * the implementation of custom serializer factories.
 * @param { T } - The generic parameter of the model.
 */
@Serializable()
export class GenericParameterHolder<T> {
  /**
   * Just hold a generic property.
   */
  public prop: T;

  constructor(prop: T) {
    this.prop = prop;
  }
}

const GENERIC_PARAMETER_HOLDER_CUSTOM_SERIAL_NAME = 'GENERIC-PARAMETER-HOLDER-CUSTOM-SERIAL-NAME';

class GenericParameterHolderCustomSerializer<T> extends Serializer<GenericParameterHolder<T>> {
  public readonly serialName: string = GENERIC_PARAMETER_HOLDER_CUSTOM_SERIAL_NAME;
  private readonly propSerializer: Serializer<T>;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(
    propSerializer: Serializer<T>,
  ) {
    super();
    this.propSerializer = propSerializer;
    this.serialDescriptor = buildClassSerialDescriptor(
      GENERIC_PARAMETER_HOLDER_CUSTOM_SERIAL_NAME,
      builder => {
        builder.element({
          elementName: 'content',
          descriptor: StringSerializer.INSTANCE.serialDescriptor
        });
        builder.element({
          elementName: 'prop',
          descriptor: this.propSerializer.serialDescriptor
        });
      });
  }

  serialize(encoder: Encoder, value: GenericParameterHolder<T>): ESObject {
    const keys = this.serialDescriptor.elementNames;
    const result = encoder.newObject();

    encoder.encodeStringElement(result, keys[0], this.propSerializer.serialName);
    encoder.encodeSerializableElement(result, keys[1], this.propSerializer, value.prop);

    return result;
  }

  deserialize(decoder: Decoder, plain: ESObject): GenericParameterHolder<T> {
    const keys = this.serialDescriptor.elementDecodingNames;

    const result = new GenericParameterHolder<T>(
      this.propSerializer.deserialize(decoder, plain[keys[1]]),
    );

    return result;
  }
}

/**
 * @brief A custom serializer factory for `GenericParameterHolder`.
 */
export class GenericParameterHolderCustomSerializerFactory
  extends BaseSerializerFactory<GenericParameterHolder<ESObject>> {
  protected getSerialName(): string {
    return GENERIC_PARAMETER_HOLDER_CUSTOM_SERIAL_NAME;
  }

  protected getRequiredSerializersCount(): number {
    return 1;
  }

  protected newSerializer(
    genericArgumentsSerializers: Serializer<ESObject>[]
  ): Serializer<GenericParameterHolder<ESObject>> {
    return new GenericParameterHolderCustomSerializer(genericArgumentsSerializers[0]);
  }

  protected getSerializerName(): string {
    return GenericParameterHolderCustomSerializer.name;
  }
}