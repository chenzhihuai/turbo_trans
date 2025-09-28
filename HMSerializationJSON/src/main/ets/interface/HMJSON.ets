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

  /**
   * 将业务对象序列化为JSON字符串
   * @param value
   * @param typeKey
   * @returns
   */
  encodeToString<T>(value: T, typeKey?: TypeKey<T>): string;

  /**
   *
   * @param value
   * @param typeKey
   * @returns
   */
  encodeToBuffer<T>(value: T, typeKey?: TypeKey<T>): ArrayBuffer;

  /**
   * 将JSON字符串反序列化为业务对象
   * @param value
   * @param typeKey
   * @returns
   */
  decodeFromString<T>(jsonString: string, typeKey: TypeKey<T>): T;

  /**
   * 将JSON缓冲区反序列化为业务对象
   * @param buffer
   * @param typeKey
   * @returns
   */
  decodeFromBuffer<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): T;

  /**
   * 异步操作，将JSON缓冲区反序列化为业务对象
   * @param buffer
   * @param typeKey
   * @returns
   */
  decodeFromBufferAsync<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): Promise<T>

  /**
   * 从JSON缓冲区创建JsonNode
   * @param buffer
   * @returns
   */
  parseToJsonNodeFromBuffer(buffer: ArrayBuffer): JsonNode;

  /**
   * 从JSON字符串创建JsonNode
   * @param jsonStr
   * @returns
   */
  parseToJsonNodeFromString(jsonStr: string): JsonNode;

  /**
   * 将JsonNode反序列化为业务对象
   * @param jsonNode
   * @param typeKey
   * @returns
   */
  decodeFromJsonNode<T>(jsonNode: JsonNode, typeKey: TypeKey<T>): T;

  toOrigin<T>(generatedSendable: lang.ISendable): T;

  /**
   * 将大文件数据反序列化为ESObject，当只关注部分数据而不想构造业务对象时使用，例如BigJsonFileDecode
   * @param buffer 文件数据流
   * @returns
   */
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




