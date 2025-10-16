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
import { SerialKind } from '../../interface/SerialKind';
import { buildSerialDescriptor } from '../descriptor/UniversalSerialDescriptor';
import { NullSerializer } from './NullSerializer';
import { UndefinedSerializer } from './UndefinedSerializer';

/**
 * @brief Serializer for handling values that may be null or undefined,
 * suitable for union types in the form of `T | null | undefined`.
 *
 * Applicable scenarios:
 * - For ternary union types containing both null and undefined
 * (such as `string | null | undefined`, `Person | null | undefined`).
 * - Alternative to general union type serializers, providing specialized handling logic for nullable values.
 *
 * Advantages:
 * - Reduces type checking overhead compared to serializers handling multi-element union types.
 * - Optimized for "nullable value" scenarios with clearer logic, covering both null and undefined semantics.
 *
 * Notes:
 * - Specifically designed for unions of `T | null | undefined` only.
 * - Does not support unions with more than three types (e.g., `string | number | null | undefined` is not applicable).
 */
export class OptionalNullableSerializer<T extends Object> extends Serializer<T | null | undefined> {
  private readonly primarySerializer: Serializer<T>;
  private readonly nullSerializer: Serializer<null>;
  private readonly undefinedSerializer: Serializer<undefined>;
  public readonly serialName: string;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(primarySerializer: Serializer<T>) {
    super();
    this.primarySerializer = primarySerializer;
    this.nullSerializer = NullSerializer.INSTANCE;
    this.undefinedSerializer = UndefinedSerializer.INSTANCE;
    this.serialName = `.OptionalNullable<${this.primarySerializer.serialName}>`;
    this.serialDescriptor = buildSerialDescriptor(this.serialName, SerialKind.UNION_TYPE, builder => {
      builder.element({ elementName: '0', descriptor: this.primarySerializer.serialDescriptor });
      builder.element({ elementName: '1', descriptor: this.nullSerializer.serialDescriptor });
      builder.element({ elementName: '2', descriptor: this.undefinedSerializer.serialDescriptor });
    });
  }

  serialize(encoder: Encoder, value: T | null | undefined): ESObject {
    if (value === undefined) {
      return this.undefinedSerializer.serialize(encoder, undefined);
    } else if (value === null) {
      return this.nullSerializer.serialize(encoder, null);
    } else {
      return this.primarySerializer.serialize(encoder, value);
    }
  }

  deserialize(decoder: Decoder, plain: ESObject): T | null | undefined {
    if (plain === undefined) {
      return this.undefinedSerializer.deserialize(decoder, plain);
    } else if (plain === null) {
      return this.nullSerializer.deserialize(decoder, plain);
    } else {
      return this.primarySerializer.deserialize(decoder, plain);
    }
  }
}
