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
import { ArraySerialDescriptor } from '../descriptor/CollectionDescriptors';

/**
 * The serial name for this serializer.
 */
const SERIAL_NAME = '.LazyArray';

/**
 * @brief A serializer decorator for array types that skips deserialization (returns plain object directly instead)
 * when the decoder's `verifyDecodingType` option is disabled.
 */
export class LazyArraySerializer<T> extends Serializer<T[]> {
  private readonly elementSerializer: Serializer<T>;
  readonly serialName: string = SERIAL_NAME;
  readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<T>) {
    super();
    this.elementSerializer = elementSerializer;
    this.serialDescriptor = new ArraySerialDescriptor(SERIAL_NAME, elementSerializer.serialDescriptor);
  }

  serialize(encoder: Encoder, value: T[]): ESObject {
    return encoder.encodeArray(this.elementSerializer, value);
  }

  deserialize(decoder: Decoder, plain: ESObject): T[] {
    if (decoder.verifyDecodingType()) {
      return decoder.decodeArray(this.elementSerializer, plain);
    } else {
      return plain;
    }
  }
}