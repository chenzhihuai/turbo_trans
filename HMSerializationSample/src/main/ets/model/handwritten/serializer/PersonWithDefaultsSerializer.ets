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
  BigintSerializer,
  BooleanSerializer,
  buildClassSerialDescriptor,
  Decoder,
  Encoder,
  NumberSerializer,
  SerialDescriptor,
  Serializer,
  StringSerializer
} from '@hadss/hmserialization-core';
import { PersonWithDefaults } from '../../PersonWithDefaults';

/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
export class PersonWithDefaultsSerializer extends Serializer<PersonWithDefaults> {
  static readonly INSTANCE = new PersonWithDefaultsSerializer();
  serialDescriptor: SerialDescriptor = buildClassSerialDescriptor(
    'hmserializationsample/ets/model/PersonWithDefaults/PersonWithDefaults.class', // todo by 叶宁，这样定的好不好，注意没加main!
    builder => {
      builder.element({ elementName: 'gender', descriptor: BooleanSerializer.INSTANCE.serialDescriptor });
      builder.element({ elementName: 'age', descriptor: NumberSerializer.INSTANCE.serialDescriptor });
      builder.element({ elementName: 'name', descriptor: StringSerializer.INSTANCE.serialDescriptor });
      builder.element({ elementName: 'money', descriptor: BigintSerializer.INSTANCE.serialDescriptor });
    }
  );

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: PersonWithDefaults): void {
    encoder.encodeStructure(this.serialDescriptor, compositeEncoder => {
      compositeEncoder.encodeBooleanElement(this.serialDescriptor, 0, value.gender);
      compositeEncoder.encodeNumberElement(this.serialDescriptor, 1, value.age);
      compositeEncoder.encodeStringElement(this.serialDescriptor, 2, value.name);
      compositeEncoder.encodeBigintElement(this.serialDescriptor, 3, value.money);
    });
  }

  deserialize(decoder: Decoder): PersonWithDefaults {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
      const gender = compositeDecoder.decodeBooleanElement(this.serialDescriptor, 0);
      const age = compositeDecoder.decodeNumberElement(this.serialDescriptor, 1);
      const name = compositeDecoder.decodeStringElement(this.serialDescriptor, 2);
      const money = compositeDecoder.decodeBigintElement(this.serialDescriptor, 3);
      const result = new PersonWithDefaults();
      result.gender = gender;
      result.age = age;
      result.name = name;
      result.money = money;
      return result;
    });
  }
}