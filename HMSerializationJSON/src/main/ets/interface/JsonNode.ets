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

/**
 * JsonNode 类型枚举
 */
export enum JsonNodeType {
  JSON_OBJECT,
  JSON_ARRAY,
  JSON_PRIMITIVE,
  JSON_NULL
};

/**
 * JsonPrimitive 类型枚举
 */
export enum PrimitiveType {
  PRIMITIVE_STRING,
  PRIMITIVE_NUMBER,
  PRIMITIVE_BIGINT,
  PRIMITIVE_BOOLEAN
};

/**
 * JsonNode 通用接口
 */
export interface JsonNode {
  at(pointer: string): JsonNode;

  exists(): boolean;

  jsonPrimitive(): JsonPrimitive;

  jsonObject(): JsonObject;

  jsonArray(): JsonArray;

  jsonNull(): JsonNull;

  jsonType(): JsonNodeType;

  toString(): string;
}

/**
 * JsonPrimitive 通用接口
 */
export interface JsonPrimitive extends JsonNode {
  boolean(defaultValue?: boolean): boolean;

  boolean(defaultValue: undefined): boolean | undefined;

  boolean(defaultValue: null): boolean | null;

  number(defaultValue?: number): number;

  number(defaultValue: undefined): number | undefined;

  number(defaultValue: null): number | null;

  string(defaultValue?: string): string;

  string(defaultValue: undefined): string | undefined;

  string(defaultValue: null): string | null;

  bigint(defaultValue?: bigint): bigint;

  bigint(defaultValue: undefined): bigint | undefined;

  bigint(defaultValue: null): bigint | null;

  PrimitiveType(): PrimitiveType;
}

/**
 * JsonObject 通用接口
 */
export interface JsonObject extends JsonNode {
  has(key: string): boolean;

  get(key: string): JsonNode;

  keys(): IterableIterator<string>;

  values(): IterableIterator<JsonNode>;

  entries(): IterableIterator<[string, JsonNode]>;

  forEach(callbackfn: (value: JsonNode, key: string) => void): void;
}

/**
 * JsonArray 通用接口
 */
export interface JsonArray extends JsonNode {
  get(index: number): JsonNode;

  getCapacity(): number;

  values(): IterableIterator<JsonNode>;

  entries(): IterableIterator<[number, JsonNode]>;

  forEach(callbackfn: (value: JsonNode, index: number) => void): void;
}

export interface JsonNull extends JsonNode {}