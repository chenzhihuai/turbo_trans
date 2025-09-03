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

import { CompositeDecoder, Decoder } from '@hadss/hmserialization-core/ets/interface/Decoding';
import { Encoder } from '@hadss/hmserialization-core/ets/interface/Encoding';
import { SerialDescriptor } from '@hadss/hmserialization-core/ets/interface/SerialDescriptor';
import { SerializationError } from '../../../interface/SerializationError';
import { SerializationErrorCodes } from '../../../interface/SerializationErrorCodes';
import { Serializer } from '../../../interface/Serializer';
import { buildEnumSerialDescriptor } from '../descriptor/EnumSerialDescriptor';

/**
 * @brief A universal serializer for enum.
 */
export class EnumSerializer<T extends string | number> extends Serializer<T> {
  readonly serialName: string;
  private readonly enumMembers: readonly (readonly [string, T])[];
  readonly serialDescriptor: SerialDescriptor;

  constructor(serialName: string, enumMembers: readonly (readonly [string, T])[]) {
    super();
    this.serialName = serialName;
    this.enumMembers = enumMembers;
    this.serialDescriptor = buildEnumSerialDescriptor(serialName, this.enumMembers);
  }

  serialize(encoder: Encoder, value: T): void {
    const index = this.enumMembers.findIndex(member => member[1] === value);
    if (index === -1) {
      throw new SerializationError(
        SerializationErrorCodes.INVALID_ENUM_VALUE,
        `Encounter invalid enum value: ${value} for enum ${this.serialName}.`
      );
    }
    encoder.encodeEnum(this.serialDescriptor, index);
  }

  deserialize(decoder: Decoder): T {
    const index = decoder.decodeEnum(this.serialDescriptor);
    if (index === CompositeDecoder.DECODE_UNKNOWN_NAME) {
      throw new SerializationError(
        SerializationErrorCodes.INVALID_ENUM_MEMBER,
        `Encounter invalid enum member for enum ${this.serialName}.`
      );
    }
    return this.enumMembers[index][1];
  }
}

