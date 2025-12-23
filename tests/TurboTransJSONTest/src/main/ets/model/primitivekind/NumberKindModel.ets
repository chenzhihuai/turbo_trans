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
  Decoder,
  Encoder,
  PrimitiveKind,
  PrimitiveSerialDescriptor,
  Serializable,
  Serializer
} from '@hadss/turbo-trans-core';

class NumberKindModelSerializer extends Serializer<NumberKindModel> {
  public static readonly INSTANCE = new NumberKindModelSerializer();
  public readonly serialName: string = 'SampleEntry/ets/model/primitivekind/NumberKindModel.ets/NumberKindModel.class';
  public readonly serialDescriptor = new PrimitiveSerialDescriptor(this.serialName, PrimitiveKind.NUMBER);

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: NumberKindModel): ESObject {
    return encoder.encodeNumber(value.value);
  }

  deserialize(decoder: Decoder, plain: ESObject): NumberKindModel {
    return new NumberKindModel(decoder.decodeNumber(plain));
  }
}

/**
 * @brief A model that serializes to `number` kind.
 */
@Serializable({ with: NumberKindModelSerializer.INSTANCE, deserializationMode: 'performance' })
export class NumberKindModel {
  public value: number;

  constructor(value: number) {
    this.value = value;
  }
}