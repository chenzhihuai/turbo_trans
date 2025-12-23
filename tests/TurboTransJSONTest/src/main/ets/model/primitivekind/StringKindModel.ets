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

class StringKindModelSerializer extends Serializer<StringKindModel> {
  public static readonly INSTANCE = new StringKindModelSerializer();
  public readonly serialName: string = 'SampleEntry/ets/model/primitivekind/StringKindModel.ets/StringKindModel.class';
  public readonly serialDescriptor = new PrimitiveSerialDescriptor(this.serialName, PrimitiveKind.STRING);

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: StringKindModel): ESObject {
    return encoder.encodeString(value.content);
  }

  deserialize(decoder: Decoder, plain: ESObject): StringKindModel {
    return new StringKindModel(decoder.decodeString(plain));
  }
}

/**
 * @brief A model that serializes to `string` kind.
 */
@Serializable({ with: StringKindModelSerializer.INSTANCE, deserializationMode: 'performance' })
export class StringKindModel {
  public content: string;

  constructor(content: string) {
    this.content = content;
  }
}