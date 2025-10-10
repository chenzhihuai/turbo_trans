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
import { UndefinedSerializer } from './UndefinedSerializer';

/**
 * @brief Serializer for handling values that may be undefined, suitable for union types in the form of `T | undefined`.
 *
 * Applicable scenarios:
 * - Only for binary union types containing undefined (such as `string | undefined`, `Person | undefined`).
 * - Alternative to general union type serializers, providing simpler handling logic in the above scenarios.
 *
 * Advantages:
 * - Reduces type checking overhead compared to serializers handling multi-element union types.
 * - Optimized for "nullable value" scenarios with clearer logic, aligning with the semantics of nullable types in languages like Kotlin (T?).
 *
 * Notes:
 * - Does not support unions containing null or more types (e.g., undefined | null、string | number | undefined is not applicable).
 */
export class OptionalSerializer<T extends Object> extends Serializer<T | undefined> {
  private readonly primarySerializer: Serializer<T>;
  private readonly undefinedSerializer: Serializer<undefined>;
  readonly serialName: string;
  readonly serialDescriptor: SerialDescriptor;

  constructor(primarySerializer: Serializer<T>) {
    super();
    this.primarySerializer = primarySerializer;
    this.undefinedSerializer = UndefinedSerializer.INSTANCE;
    this.serialName = `.Optional<${this.primarySerializer.serialName}>`;
    this.serialDescriptor = buildSerialDescriptor(this.serialName, SerialKind.UNION_TYPE, builder => {
      builder.element({ elementName: '0', descriptor: this.primarySerializer.serialDescriptor });
      builder.element({ elementName: '1', descriptor: this.undefinedSerializer.serialDescriptor });
    });
  }

  serialize(encoder: Encoder, value: T | undefined): ESObject {
    if (value === undefined) {
      return this.undefinedSerializer.serialize(encoder, undefined);
    } else {
      return this.primarySerializer.serialize(encoder, value);
    }
  }

  deserialize(decoder: Decoder, plain: ESObject): T | undefined {
    if (plain === undefined || plain === null) {
      return this.undefinedSerializer.deserialize(decoder, plain);
    } else {
      return this.primarySerializer.deserialize(decoder, plain);
    }
  }
}