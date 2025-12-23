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

class BigintKindModelSerializer extends Serializer<BigintKindModel> {
  public static readonly INSTANCE = new BigintKindModelSerializer();
  public readonly serialName: string = 'SampleEntry/ets/model/primitivekind/BigintKindModel.ets/BigintKindModel.class';
  public readonly serialDescriptor = new PrimitiveSerialDescriptor(this.serialName, PrimitiveKind.BIGINT);

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: BigintKindModel): ESObject {
    return encoder.encodeBigint(value.value);
  }

  deserialize(decoder: Decoder, plain: ESObject): BigintKindModel {
    return new BigintKindModel(decoder.decodeBigint(plain));
  }
}

/**
 * @brief A model that serializes to `bigint` kind.
 */
@Serializable({ with: BigintKindModelSerializer.INSTANCE, deserializationMode: 'performance' })
export class BigintKindModel {
  public value: bigint;

  constructor(value: bigint) {
    this.value = value;
  }
}
