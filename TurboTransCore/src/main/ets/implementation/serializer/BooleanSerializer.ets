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
import { PrimitiveKind } from '../../interface/SerialKind';
import { PrimitiveSerialDescriptor } from '../descriptor/PrimitiveSerialDescriptor';

/**
 * The serial name for boolean type.
 */
const SERIAL_NAME = 'Boolean';

/**
 * @brief The serializer for boolean type.
 */
export class BooleanSerializer extends Serializer<boolean> {
  /**
   * The single instance.
   */
  public static readonly INSTANCE = new BooleanSerializer();
  public readonly serialName: string = SERIAL_NAME;
  public readonly serialDescriptor: SerialDescriptor = new PrimitiveSerialDescriptor(
    SERIAL_NAME,
    PrimitiveKind.BOOLEAN
  );

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: boolean): ESObject {
    return encoder.encodeBoolean(value);
  }

  deserialize(decoder: Decoder, plain: ESObject): boolean {
    return decoder.decodeBoolean(plain);
  }
}