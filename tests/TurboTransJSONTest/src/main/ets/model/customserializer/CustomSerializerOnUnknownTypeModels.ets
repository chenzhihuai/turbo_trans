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
import { GenericParameterHolder } from './GenericParameterHolder';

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


const CUSTOM_ASYNC_LOCK_SERIAL_NAME_2 = 'custom_async_lock_serial_name_2';

export class CustomAsyncLockSerializer2 extends Serializer<Map<string, ArkTSUtils.locks.AsyncLock>> {
  public readonly serialName = CUSTOM_ASYNC_LOCK_SERIAL_NAME_2;
  public readonly serialDescriptor =
    new PrimitiveSerialDescriptor(CUSTOM_ASYNC_LOCK_SERIAL_NAME_2, PrimitiveKind.STRING);

  serialize(encoder: Encoder, _value: Map<string, ArkTSUtils.locks.AsyncLock>): ESObject {
    return encoder.encodeString('ArkTSUtils.locks.AsyncLock');
  }

  deserialize(_decoder: Decoder, _plain: ESObject): Map<string, ArkTSUtils.locks.AsyncLock> {
    return new Map();
  }
}

const CUSTOM_ASYNC_LOCK_SERIAL_NAME_3 = 'custom_async_lock_serial_name_3';

export class CustomAsyncLockSerializer3 extends Serializer<(x: number) => string> {
  public readonly serialName = CUSTOM_ASYNC_LOCK_SERIAL_NAME_3;
  public readonly serialDescriptor =
    new PrimitiveSerialDescriptor(CUSTOM_ASYNC_LOCK_SERIAL_NAME_3, PrimitiveKind.STRING);

  serialize(encoder: Encoder, _value: (x: number) => string): ESObject {
    return encoder.encodeString('ArkTSUtils.locks.AsyncLock');
  }

  deserialize(_decoder: Decoder, _plain: ESObject): (x: number) => string {
    return (x: number) => '';
  }
}

const CUSTOM_ASYNC_LOCK_SERIAL_NAME_4 = 'custom_async_lock_serial_name_4';

export class CustomAsyncLockSerializer4<T> extends Serializer<GenericParameterHolder<T>> {
  public readonly serialName = CUSTOM_ASYNC_LOCK_SERIAL_NAME_4;
  public readonly serialDescriptor =
    new PrimitiveSerialDescriptor(CUSTOM_ASYNC_LOCK_SERIAL_NAME_4, PrimitiveKind.STRING);

  serialize(encoder: Encoder, _value: GenericParameterHolder<T>): ESObject {
    return encoder.encodeString('ArkTSUtils.locks.AsyncLock');
  }

  deserialize(_decoder: Decoder, _plain: ESObject): GenericParameterHolder<T> {
    return new GenericParameterHolder<string>('') as GenericParameterHolder<T>;
  }
}

const TUPLE_WITH_ASYNC_LOCK_SERIAL_NAME = 'tuple_with_async_lock';

export class TupleWithAsyncLockSerializer extends Serializer<[string, ArkTSUtils.locks.AsyncLock]> {
  public readonly serialName = TUPLE_WITH_ASYNC_LOCK_SERIAL_NAME;
  public readonly serialDescriptor =
    new PrimitiveSerialDescriptor(CUSTOM_ASYNC_LOCK_SERIAL_NAME, PrimitiveKind.STRING);

  serialize(encoder: Encoder, _value: [string, ArkTSUtils.locks.AsyncLock]): ESObject {
    return encoder.encodeString('ArkTSUtils.locks.AsyncLock');
  }

  deserialize(_decoder: Decoder, _plain: ESObject): [string, ArkTSUtils.locks.AsyncLock] {
    return ['11', new ArkTSUtils.locks.AsyncLock()];
  }
}
/**
 * @brief A demonstration model that showcases the usage of custom serializers
 * with properties of unknown types.
 */
@Serializable()
export class CustomSerializerEntryOnUnknownTypePropertyModel<T> {
  /**
   * Applies a custom serializer to an unknown type property.
   */
  @Serializable({ with: new CustomAsyncLockSerializer() })
  public prop0: ArkTSUtils.locks.AsyncLock;

  @Serializable({ with: new TupleWithAsyncLockSerializer() })
  public prop1: [string, ArkTSUtils.locks.AsyncLock];

  @Serializable({ with: new CustomAsyncLockSerializer2() })
  public prop2: Map<string, ArkTSUtils.locks.AsyncLock>;

  @Serializable({ with: new CustomAsyncLockSerializer3() })
  public prop3: (x: number) => string;

  @Serializable({ with: new CustomAsyncLockSerializer4<T>() })
  public prop4: GenericParameterHolder<T>;

  constructor(prop0: ArkTSUtils.locks.AsyncLock, prop1: [string, ArkTSUtils.locks.AsyncLock],
    prop2: Map<string, ArkTSUtils.locks.AsyncLock>, prop3: (x: number) => string,
    prop4: GenericParameterHolder<T>) {
    this.prop0 = prop0;
    this.prop1 = prop1;
    this.prop2 = prop2;
    this.prop3 = prop3;
    this.prop4 = prop4;
  }
}

