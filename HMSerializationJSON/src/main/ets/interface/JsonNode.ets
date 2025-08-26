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

export enum JsonNodeType {
  JSON_OBJECT,
  JSON_ARRAY,
  JSON_PRIMITIVE,
  JSON_NULL,
  JSON_UNDEFINED
};

/**
 * todo by 叶宁 补充注释
 */
export interface JsonNode {
  at(pointer: string): JsonNode;

  exists(): boolean;

  jsonPrimitive(): JsonPrimitive;

  jsonObject(): JsonObject;

  jsonArray(): JsonArray;

  jsonNull(): JsonNull;

  jsonUndefined(): JsonUndefined;

  jsonType(): JsonNodeType;

  toString(): string;
}

export enum PrimitiveType {
  PRIMITIVE_STRING,
  PRIMITIVE_NUMBER,
  PRIMITIVE_BIGINT,
  PRIMITIVE_BOOLEAN
};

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

export interface JsonObject extends JsonNode, ReadonlyMap<string, JsonNode> {}

export interface JsonArray extends JsonNode {
  get(index: number): JsonNode | null;

  getCapacity(): number;

  values(): IterableIterator<JsonNode>;

  entries(): IterableIterator<[number, JsonNode]>;
}

export interface JsonNull extends JsonNode {}

export interface JsonUndefined extends JsonNode {}