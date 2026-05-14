/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
import { ArkTSUtils } from '@kit.ArkTS';

const CUSTOM_ASYNC_LOCK_SERIAL_NAME = 'custom_async_lock_serial_name';

export class CustomAsyncLockSerializer extends Serializer<ArkTSUtils.locks.AsyncLock> {
  public readonly serialName = CUSTOM_ASYNC_LOCK_SERIAL_NAME;
  public readonly serialDescriptor =
    new PrimitiveSerialDescriptor(CUSTOM_ASYNC_LOCK_SERIAL_NAME, PrimitiveKind.STRING);

  serialize(encoder: Encoder, _value: ArkTSUtils.locks.AsyncLock): ESObject {
    return encoder.encodeString('ArkTSUtils.locks.AsyncLock');
  }

  deserialize(_decoder: Decoder, _plain: ESObject): ArkTSUtils.locks.AsyncLock {
    return new ArkTSUtils.locks.AsyncLock();
  }
}

/**
 * @brief A demonstration model that showcases the usage of custom serializers
 * with properties of unknown types.
 */
@Serializable()
export class CustomSerializerEntryOnUnknownTypePropertyModel {
  /**
   * Applies a custom serializer to an unknown type property.
   */
  @Serializable({ with: new CustomAsyncLockSerializer() })
  public prop0: ArkTSUtils.locks.AsyncLock;

  constructor(prop0: ArkTSUtils.locks.AsyncLock) {
    this.prop0 = prop0;
  }
}

