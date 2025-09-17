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

import { SerializersModule, TypeKey } from '@hadss/hmserialization-core';
import { lang } from '@kit.ArkTS';
import { HMJSONImpl } from '../implementation/HMJSONImpl';
import { JsonNode } from './JsonNode';

/**
 * @brief HMSerialization entry interface for JSON serialization.
 * todo by 叶宁 补充该文件的注释
 */
export interface IHMJSON { // fixme by 叶宁 暂定该名称，后续可能修改

  readonly options: Required<HMJSONOptions>;
  readonly serializersModule: SerializersModule;

  encodeToString<T>(value: T, typeKey?: TypeKey<T>): string;

  decodeFromString<T>(jsonString: string, typeKey: TypeKey<T>): T;

  decodeFromBuffer<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): T;

  parseToJsonNodeFromBuffer(buffer: ArrayBuffer): JsonNode;

  parseToJsonNodeFromString(jsonStr: string): JsonNode;

  decodeFromNode<T>(jsonNode: JsonNode, typeKey: TypeKey<T>): T;

  toOrigin<T>(generatedSendable: lang.ISendable, typeKey?: TypeKey<T>): T;

  streamDecode(buffer: ArrayBuffer): ESObject;

  streamDecodeAsync(buffer: ArrayBuffer): Promise<ESObject>;
}

/**
 * default HMSerialization for JSON instance.
 */
export const HMJSON: IHMJSON = json();

export function json(options: HMJSONOptions = {}): IHMJSON {
  return new HMJSONImpl(options);
}

export interface HMJSONOptions {
  explicitNulls?: boolean;
  ignoreUnkownKeys?: boolean;
  verifyType?: boolean;
  coerceInputValues?: boolean;
  serializersModule?: SerializersModule;
}




