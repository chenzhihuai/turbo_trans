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
import lang from '@arkts.lang';
import {
  AUTO_GENERATED_SERIALIZERS_MODULE,
  BUILT_IN_SERIALIZERS_MODULE,
  emptySerializersModule,
  PlainJsonEncoder,
  serializersModule,
  SerializersModule,
  TypeKey
} from '@hadss/hmserialization-core';
import { HMJSONOptions, IHMJSON } from '../../interface/HMJSON';
import { JsonTransformer } from '../../interface/internal/JsonTransformer';
import { JsonTransformerImpl } from './JsonTransformerImpl';

/**
 * todo by 叶宁 补充注释
 */
export class HMJSONImpl implements IHMJSON {
  private readonly options: HMJSONOptions;
  private readonly serializersModule: SerializersModule;
  private readonly transformer: JsonTransformer;

  constructor(options?: HMJSONOptions) {
    this.options = options ?? {};
    this.serializersModule = this.buildSerializersModule();
    this.transformer = new JsonTransformerImpl();
  }

  private buildSerializersModule(): SerializersModule {
    return serializersModule(builder => {
      builder.include(BUILT_IN_SERIALIZERS_MODULE);
      builder.include(AUTO_GENERATED_SERIALIZERS_MODULE);
      builder.include(this.options.serializersModule ?? emptySerializersModule());
    });
  }

  encodeToString<T extends object>(value: T, typeKey?: TypeKey<T> | undefined): string {
    const serializer = this.serializersModule.resolveSerializer(typeKey ?? value.constructor);
    const encoder = new PlainJsonEncoder(this.serializersModule);
    serializer.serialize(encoder, value);
    return this.transformer.plainJsonObjectToString(encoder.getOutput());
  }

  decodeFromString<T extends object>(jsonString: string, typeKey: TypeKey<T>): T {
    throw new Error('Method not implemented.');
  }

  decodeFromBuffer<T extends object>(buffer: ArrayBuffer, typeKey: TypeKey<T>): T {
    throw new Error('Method not implemented.');
  }

  parseToJsonNodeFromBuffer(buffer: ArrayBuffer): object {
    throw new Error('Method not implemented.');
  }

  decodeFromNode<T extends object>(jsonNode: object, typeKey: TypeKey<T>): T {
    throw new Error('Method not implemented.');
  }

  toOrigin<T extends object>(generatedSendable: lang.ISendable, typeKey?: TypeKey<T> | undefined): T {
    throw new Error('Method not implemented.');
  }
}