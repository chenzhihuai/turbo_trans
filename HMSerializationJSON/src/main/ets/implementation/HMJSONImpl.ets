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
  BUILT_IN_SERIALIZERS_MODULE,
  emptySerializersModule,
  SerializationError,
  serializersModule,
  SerializersModule,
  TurboTransError,
  TurboTransLogger,
  TypeKey,
  TypeUtils
} from '@hadss/hmserialization-core';
import { SerializationErrorCodes } from '@hadss/hmserialization-core/src/main/ets/interface/SerializationErrorCodes';
import { parse, parseInc, parseIncAsync, RawJsonNode, stringify, stringifyToBuffer } from '../../../../Index';
import { HMJSONOptions, IHMJSON } from '../interface/HMJSON';
import { JsonNode } from '../interface/JsonNode';
import { PlainJsonDecoder } from './decoding/PlainJsonDecoding';
import { PlainJsonEncoder } from './encoding/PlainJsonEncoding';
import { JsonNodeImpl } from './JsonNodeImpl';

/**
 * todo by 叶宁 补充注释
 */
export class HMJSONImpl implements IHMJSON {
  readonly options: Required<HMJSONOptions>;
  readonly serializersModule: SerializersModule;

  constructor(options?: HMJSONOptions) {
    this.options = {
      explicitNulls: options?.explicitNulls ?? true,
      ignoreUnkownKeys: options?.ignoreUnkownKeys ?? false,
      verifyType: options?.verifyType ?? false,
      coerceInputValues: options?.coerceInputValues ?? false,
      serializersModule: options?.serializersModule ?? emptySerializersModule()
    };
    this.serializersModule = this.buildSerializersModule();
  }

  private buildSerializersModule(): SerializersModule {
    return serializersModule(builder => {
      builder.include(BUILT_IN_SERIALIZERS_MODULE);
      builder.include(this.options.serializersModule);
    });
  }

  encodeToString<T>(value: T, typeKey?: TypeKey<T> | undefined): string {
    const completeTypeKey = this.completeTypeKeyForSerialization<T>(value, typeKey);
    const serializer = this.serializersModule.resolveSerializer(completeTypeKey);
    const encoder = new PlainJsonEncoder(this);
    const plain: ESObject = serializer.serialize(encoder, value);
    return stringify(plain);
  }

  private completeTypeKeyForSerialization<T>(value: T, typeKey: TypeKey<T> | undefined): TypeKey<T> {
    if (!TypeUtils.isObject(value) && typeKey === undefined) {
      TurboTransLogger.error(TurboTransError.TYPE_INFO_NOT_SPECIFIED);
      throw new SerializationError(
        SerializationErrorCodes.TYPE_INFO_NOT_SPECIFIED,
        'TypeKey parameter must be set when serialize an non-object value.'
      );
    }
    return typeKey ?? TypeUtils.getClassKey<T>(value as object);
  }

  encodeToBuffer<T>(value: T, typeKey?: TypeKey<T> | undefined): ArrayBuffer {
    const completeTypeKey = this.completeTypeKeyForSerialization<T>(value, typeKey);
    const serializer = this.serializersModule.resolveSerializer(completeTypeKey);
    const encoder = new PlainJsonEncoder(this);
    const plain: ESObject = serializer.serialize(encoder, value);
    return stringifyToBuffer(plain);
  }

  decodeFromString<T>(jsonString: string, typeKey: TypeKey<T>): T {
    const plainJsonObject: ESObject = parse(jsonString);
    const serializer = this.serializersModule.resolveSerializer(typeKey);
    const decoder = new PlainJsonDecoder(this);
    return serializer.deserialize(decoder, plainJsonObject);
  }

  decodeFromBuffer<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): T {
    const plainJsonObject: ESObject = parseInc(buffer);
    const serializer = this.serializersModule.resolveSerializer(typeKey);
    const decoder = new PlainJsonDecoder(this);
    return serializer.deserialize(decoder, plainJsonObject);
  }

  async decodeFromBufferAsync<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): Promise<T> {
    const plainJsonObject: ESObject = await parseIncAsync(buffer);
    const serializer = this.serializersModule.resolveSerializer(typeKey);
    const decoder = new PlainJsonDecoder(this);
    return serializer.deserialize(decoder, plainJsonObject);
  }

  parseToJsonNodeFromBuffer(buffer: ArrayBuffer): JsonNode {
    const rawJsonNode = new RawJsonNode(buffer);
    return new JsonNodeImpl(rawJsonNode, false);
  }

  parseToJsonNodeFromString(jsonStr: string): JsonNode {
    const rawJsonNode = new RawJsonNode(jsonStr);
    return new JsonNodeImpl(rawJsonNode, false);
  }

  decodeFromJsonNode<T>(jsonNode: JsonNode, typeKey: TypeKey<T>): T {
    const plainJsonObject: ESObject = jsonNode.toESObject();
    const serializer = this.serializersModule.resolveSerializer(typeKey);
    const decoder = new PlainJsonDecoder(this);
    return serializer.deserialize(decoder, plainJsonObject);
  }

  toOrigin<T>(generatedSendable: lang.ISendable): T {
    const toOrigin: ESObject = (generatedSendable as object)?.['toOrigin'];
    if (toOrigin === undefined) {
      const typeName = TypeUtils.getDisplayNameOfValue(generatedSendable);
      TurboTransLogger.error(
        TurboTransError.CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT, typeName);
      throw new SerializationError(
        SerializationErrorCodes.CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT,
        `Cannot convert a non-generated sendable object of \`${typeName}\` type to origin class object.`
      );
    }
    // Avoid calling toOrigin() directly, as this would change the `this` context inside the function
    // (should reference the original object instead of global/undefined).
    return (generatedSendable as object)['toOrigin']();
  }

  streamDecodeAsync(buffer: ArrayBuffer): Promise<ESObject> {
    return parseIncAsync(buffer);
  }
}