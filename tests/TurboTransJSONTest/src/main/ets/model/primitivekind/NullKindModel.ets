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

class NullKindModelSerializer extends Serializer<NullKindModel> {
  public static readonly INSTANCE = new NullKindModelSerializer();
  public readonly serialName: string = 'SampleEntry/ets/model/primitivekind/NullKindModel.ets/NullKindModel.class';
  public readonly serialDescriptor = new PrimitiveSerialDescriptor(this.serialName, PrimitiveKind.NULL);

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, _value: NullKindModel): ESObject {
    return encoder.encodeNull(null);
  }

  deserialize(_decoder: Decoder, _plain: ESObject): NullKindModel {
    return new NullKindModel('I like null');
  }
}

/**
 * @brief A model that serializes to `null` kind.
 */
@Serializable({ with: NullKindModelSerializer.INSTANCE, deserializationMode: 'performance' })
export class NullKindModel {
  public p0: string;

  constructor(p0: string) {
    this.p0 = p0;
  }
}