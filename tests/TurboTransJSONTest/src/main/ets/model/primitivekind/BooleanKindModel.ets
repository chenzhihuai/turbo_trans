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

class BooleanKindModelSerializer extends Serializer<BooleanKindModel> {
  public static readonly INSTANCE = new BooleanKindModelSerializer();
  public readonly serialName: string =
    'SampleEntry/ets/model/primitivekind/BooleanKindModel.ets/BooleanKindModel.class';
  public readonly serialDescriptor = new PrimitiveSerialDescriptor(this.serialName, PrimitiveKind.BOOLEAN);

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: BooleanKindModel): ESObject {
    return encoder.encodeBoolean(value.value);
  }

  deserialize(decoder: Decoder, plain: ESObject): BooleanKindModel {
    return new BooleanKindModel(decoder.decodeBoolean(plain));
  }
}

/**
 * @brief A model that serializes to `boolean` kind.
 */
@Serializable({ with: BooleanKindModelSerializer.INSTANCE, deserializationMode: 'performance' })
export class BooleanKindModel {
  public value: boolean;

  constructor(value: boolean) {
    this.value = value;
  }
}