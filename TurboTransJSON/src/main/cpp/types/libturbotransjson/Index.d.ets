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
import { List } from '@kit.ArkTS';

export const parse: (json: string) => ESObject;

export const parseInc: (json: ArrayBuffer) => ESObject;

export const parseIncAsync: (json: ArrayBuffer) => Promise<ESObject>;

export const stringify: (obj: ESObject) => string;

export const stringifyToBuffer: (obj: ESObject) => ArrayBuffer;

export const parseWithOptions: (json: string, options: number) => ESObject;

export const parseIncWithOptions: (json: ArrayBuffer, options: number) => ESObject;

export const parseIncAsyncWithOptions: (json: ArrayBuffer, options: number) => Promise<ESObject>;

export const stringifyWithOptions: (obj: ESObject, options: number) => string;

export const stringifyToBufferWithOptions: (obj: ESObject, options: number) => ArrayBuffer;

@Sendable
export class RawJsonNode {
  constructor(inputJson?: ArrayBuffer | string);

  decodeFromArrayBuffer(): void;

  at(path: string): number | string | bigint | boolean | RawJsonNode | null | undefined;

  keys(): List<string>;

  values(): List<number | string | bigint | boolean | RawJsonNode | null | undefined>;

  getObject(key: string): RawJsonNode | null | undefined;

  getArray(key: string): RawJsonNode | null | undefined;

  getArrayValue(idx: number): number | string | bigint | boolean | RawJsonNode | null | undefined;

  getArrayValues(): List<number | string | bigint | boolean | RawJsonNode | null | undefined>;

  getString(key: string): string | null | undefined;

  getNumber(key: string): number | null | undefined;

  getBigInt(key: string): bigint | null | undefined;

  getBoolean(key: string): boolean | null | undefined;

  elementCount(): number | null | undefined;

  getType(): number | null | undefined; // JsonNodeType

  getValueTypeByKey(key: string): number | null | undefined;

  getValueTypeByIndex(idx: number): number | null | undefined;

  hasKey(key: string): boolean;

  toString(): string | null | undefined;

  toBuffer(): ArrayBuffer | null | undefined;

  getValue(key: string | null): number | string | bigint | boolean | RawJsonNode | null | undefined;

  toESObject(): ESObject;
}