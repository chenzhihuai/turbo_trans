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
  BooleanSerializer,
  buildClassSerialDescriptor,
  Decoder,
  Encoder,
  NumberSerializer,
  SerialDescriptor,
  Serializer,
  StringSerializer
} from '@hadss/turbo-trans-core';
import {
  CustomClassSerializerDemoModel
} from 'turbotransjsontest/ets/model/customserializer/CustomClassSerializerDemoModel';

/**
 * Serial name of `CustomClassSerializerDemoModel` class.
 */
const SERIAL_NAME = 'CustomClassSerializerDemoModel';

/**
 * @brief The serializer for `CustomClassSerializerDemoModel`.
 */
export class CustomClassSerializerDemoModelSerializer extends Serializer<CustomClassSerializerDemoModel> {
  public static INSTANCE = new CustomClassSerializerDemoModelSerializer();
  public readonly serialName: string;
  public readonly serialDescriptor: SerialDescriptor;

  constructor() {
    super();
    this.serialName = SERIAL_NAME;
    this.serialDescriptor = buildClassSerialDescriptor(
      SERIAL_NAME,
      builder => {
        builder.element({
          elementName: 'reserved1',
          descriptor: StringSerializer.INSTANCE.serialDescriptor
        });
        builder.element({
          elementName: 'reserved2',
          descriptor: NumberSerializer.INSTANCE.serialDescriptor
        });
        builder.element({
          elementName: 'reserved3',
          descriptor: BooleanSerializer.INSTANCE.serialDescriptor
        });
      }
    );
  }

  serialize(encoder: Encoder, value: CustomClassSerializerDemoModel): ESObject {
    const keys = this.serialDescriptor.elementNames;
    const result = encoder.newObject();
    encoder.encodeStringElement(result, keys[0], value.name);
    encoder.encodeNumberElement(result, keys[1], value.age);
    encoder.encodeBooleanElement(result, keys[2], value.gender);
    return result;
  }

  deserialize(decoder: Decoder, plain: ESObject): CustomClassSerializerDemoModel {
    const keys = this.serialDescriptor.elementDecodingNames;
    return new CustomClassSerializerDemoModel(
      decoder.decodeString(plain[keys[0]]),
      decoder.decodeNumber(plain[keys[1]]),
      decoder.decodeBoolean(plain[keys[2]])
    );
  }
}