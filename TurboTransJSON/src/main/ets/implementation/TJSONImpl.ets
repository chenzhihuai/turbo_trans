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
  Decoder,
  emptySerializersModule,
  Encoder,
  SerializationError,
  SerializationErrorCodes,
  serializersModule,
  SerializersModule,
  TurboTransError,
  TurboTransLogger,
  TypeKey,
  TypeUtils
} from '@hadss/turbo-trans-core';
import { parse, parseInc, parseIncAsync, RawJsonNode, stringify, stringifyToBuffer } from 'libturbotransjson.so';
import { ITJSON, TJSONOptions } from '../interface/TJSON';
import { JsonNode } from '../interface/JsonNode';
import { PlainJsonDecoder } from './decoding/PlainJsonDecoding';
import { PlainJsonEncoder } from './encoding/PlainJsonEncoding';
import { JsonNodeImpl } from './JsonNodeImpl';

const TRADE_NAME_PREFIX = 'TurboTrans::';
const TRACE_NAME_ENCODE_TO_STRING = `${TRADE_NAME_PREFIX}encodeToString`;
const TRACE_NAME_ENCODE_TO_BUFFER = `${TRADE_NAME_PREFIX}encodeToBuffer`;
const TRACE_NAME_DECODE_FROM_STRING = `${TRADE_NAME_PREFIX}decodeFromString`;
const TRACE_NAME_DECODE_FROM_BUFFER = `${TRADE_NAME_PREFIX}decodeFromBuffer`;
const TRACE_NAME_DECODE_FROM_BUFFER_ASYNC = `${TRADE_NAME_PREFIX}decodeFromBufferAsync`;
const TRACE_NAME_DECODE_TO_JSON_NODE_FROM_STRING = `${TRADE_NAME_PREFIX}decodeToJsonNodeFromString`;
const TRACE_NAME_DECODE_TO_JSON_NODE_FROM_BUFFER = `${TRADE_NAME_PREFIX}decodeToJsonNodeFromBuffer`;
const TRACE_NAME_DECODE_FROM_JSON_NODE = `${TRADE_NAME_PREFIX}decodeFromJsonNode`;
const TRACE_NAME_TO_ORIGIN = `${TRADE_NAME_PREFIX}toOrigin`;
const TRACE_TASK_ID_ARK_TS = 0;
const TRACE_TASK_ID_NAPI = 1;

/**
 * @brief Implement class of `ITJSON`.
 */
export class TJSONImpl implements ITJSON {
  readonly options: Required<TJSONOptions>;
  readonly serializersModule: SerializersModule;
  private encoder: Encoder;
  private decoder: Decoder;

  constructor(options?: TJSONOptions) {
    this.options = {
      explicitNulls: options?.explicitNulls ?? true,
      verifyEncodingType: options?.verifyEncodingType ?? false,
      disableSourceReuse: options?.disableSourceReuse ?? false,
      ignoreUnknownKeys: options?.ignoreUnknownKeys ?? false,
      verifyDecodingType: options?.verifyDecodingType ?? false,
      coerceInputValues: options?.coerceInputValues ?? false,
      serializersModule: options?.serializersModule ?? emptySerializersModule(),
    };
    this.serializersModule = this.buildSerializersModule();
    this.encoder = new PlainJsonEncoder(this);
    this.decoder = new PlainJsonDecoder(this);
  }

  private buildSerializersModule(): SerializersModule {
    return serializersModule(builder => {
      builder.include(BUILT_IN_SERIALIZERS_MODULE);
      builder.include(this.options.serializersModule);
    });
  }

  encodeToString<T>(value: T, typeKey?: TypeKey<T> | undefined): string {
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_ENCODE_TO_STRING, TRACE_TASK_ID_ARK_TS);
    let plain: ESObject = undefined;
    try {
      const completeTypeKey = this.completeTypeKeyForSerialization<T>(value, typeKey);
      const serializer = this.serializersModule.resolveSerializer(completeTypeKey);
      plain = serializer.serialize(this.encoder, value);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_ENCODE_TO_STRING, TRACE_TASK_ID_ARK_TS);
    }
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_ENCODE_TO_STRING, TRACE_TASK_ID_NAPI);
    try {
      return stringify(plain);
    } catch (e) {
      this.onInternalError(e);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_ENCODE_TO_STRING, TRACE_TASK_ID_NAPI);
    }
  }

  private onInternalError(e: ESObject): never {
    const error = e instanceof Error ? e : new Error(String(e));
    TurboTransLogger.internalError(error);
    throw new SerializationError(
      SerializationErrorCodes.INTERNAL_ERROR,
      `Internal error: ${error.message}\n${error.stack}`
    );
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
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_ENCODE_TO_BUFFER, TRACE_TASK_ID_ARK_TS);
    let plain: ESObject = undefined;
    try {
      const completeTypeKey = this.completeTypeKeyForSerialization<T>(value, typeKey);
      const serializer = this.serializersModule.resolveSerializer(completeTypeKey);
      plain = serializer.serialize(this.encoder, value);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_ENCODE_TO_BUFFER, TRACE_TASK_ID_ARK_TS);
    }
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_ENCODE_TO_BUFFER, TRACE_TASK_ID_NAPI);
    try {
      return stringifyToBuffer(plain);
    } catch (e) {
      this.onInternalError(e);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_ENCODE_TO_BUFFER, TRACE_TASK_ID_NAPI);
    }
  }

  decodeFromString<T>(jsonString: string, typeKey: TypeKey<T>): T {
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_FROM_STRING, TRACE_TASK_ID_NAPI);
    let plainJsonObject: ESObject;
    try {
      plainJsonObject = parse(jsonString);
    } catch (e) {
      this.onInternalError(e);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_FROM_STRING, TRACE_TASK_ID_NAPI);
    }
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_FROM_STRING, TRACE_TASK_ID_ARK_TS);
    try {
      const serializer = this.serializersModule.resolveSerializer(typeKey);
      return serializer.deserialize(this.decoder, plainJsonObject);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_FROM_STRING, TRACE_TASK_ID_ARK_TS);
    }
  }

  decodeFromBuffer<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): T {
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_FROM_BUFFER, TRACE_TASK_ID_NAPI);
    let plainJsonObject: ESObject;
    try {
      plainJsonObject = parseInc(buffer);
    } catch (e) {
      this.onInternalError(e);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_FROM_BUFFER, TRACE_TASK_ID_NAPI);
    }
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_FROM_BUFFER, TRACE_TASK_ID_ARK_TS);
    try {
      const serializer = this.serializersModule.resolveSerializer(typeKey);
      return serializer.deserialize(this.decoder, plainJsonObject);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_FROM_BUFFER, TRACE_TASK_ID_ARK_TS);
    }
  }

  async decodeFromBufferAsync<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): Promise<T> {
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_FROM_BUFFER_ASYNC, TRACE_TASK_ID_NAPI);
    let plainJsonObject: ESObject;
    try {
      plainJsonObject = await parseIncAsync(buffer);
    } catch (e) {
      this.onInternalError(e);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_FROM_BUFFER_ASYNC, TRACE_TASK_ID_NAPI);
    }
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_FROM_BUFFER_ASYNC, TRACE_TASK_ID_ARK_TS);
    try {
      const serializer = this.serializersModule.resolveSerializer(typeKey);
      return serializer.deserialize(this.decoder, plainJsonObject);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_FROM_BUFFER_ASYNC, TRACE_TASK_ID_ARK_TS);
    }
  }

  decodeToJsonNodeFromString(jsonString: string): JsonNode {
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_TO_JSON_NODE_FROM_STRING, TRACE_TASK_ID_NAPI);
    let rawJsonNode: RawJsonNode | undefined = undefined;
    try {
      rawJsonNode = new RawJsonNode(jsonString);
    } catch (e) {
      this.onInternalError(e);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_TO_JSON_NODE_FROM_STRING, TRACE_TASK_ID_NAPI);
    }
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_TO_JSON_NODE_FROM_STRING, TRACE_TASK_ID_ARK_TS);
    try {
      return new JsonNodeImpl(rawJsonNode, false);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_TO_JSON_NODE_FROM_STRING, TRACE_TASK_ID_ARK_TS);
    }
  }

  decodeToJsonNodeFromBuffer(buffer: ArrayBuffer): JsonNode {
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_TO_JSON_NODE_FROM_BUFFER, TRACE_TASK_ID_NAPI);
    let rawJsonNode: RawJsonNode | undefined = undefined;
    try {
      rawJsonNode = new RawJsonNode(buffer);
    } catch (e) {
      this.onInternalError(e);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_TO_JSON_NODE_FROM_BUFFER, TRACE_TASK_ID_NAPI);
    }
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_TO_JSON_NODE_FROM_BUFFER, TRACE_TASK_ID_ARK_TS);
    try {
      return new JsonNodeImpl(rawJsonNode, false);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_TO_JSON_NODE_FROM_BUFFER, TRACE_TASK_ID_ARK_TS);
    }
  }

  decodeFromJsonNode<T>(jsonNode: JsonNode, typeKey: TypeKey<T>): T {
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_FROM_JSON_NODE, TRACE_TASK_ID_NAPI);
    let plainJsonObject: ESObject = undefined;
    try {
      plainJsonObject = jsonNode.toPlainObject();
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_FROM_JSON_NODE, TRACE_TASK_ID_NAPI);
    }
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_DECODE_FROM_JSON_NODE, TRACE_TASK_ID_ARK_TS);
    try {
      const serializer = this.serializersModule.resolveSerializer(typeKey);
      return serializer.deserialize(this.decoder, plainJsonObject);
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_DECODE_FROM_JSON_NODE, TRACE_TASK_ID_ARK_TS);
    }
  }

  toOrigin<T>(generatedSendable: lang.ISendable): T {
    TurboTransLogger.startAsyncTraceCompat(TRACE_NAME_TO_ORIGIN, TRACE_TASK_ID_ARK_TS);
    try {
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
    } finally {
      TurboTransLogger.finishAsyncTraceCompat(TRACE_NAME_TO_ORIGIN, TRACE_TASK_ID_ARK_TS);
    }
  }
}