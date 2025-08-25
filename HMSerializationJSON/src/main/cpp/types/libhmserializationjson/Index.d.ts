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
import { List } from '@kit.ArkTS'

export const parse: (json: string) => ESObject;
export const parseInc: (json: ArrayBuffer) => ESObject;
export const stringify: (obj: ESObject) => string;

@Sendable
export class RawJsonNode {
  constructor(inputJson?: ArrayBuffer | string);

  decodeFromArrayBuffer: () => void;
  at: (path: string) => RawJsonNode | null;
  keys: () => List<string>;
  getObject: (key: string) => RawJsonNode | null;
  getArray: (key: string) => RawJsonNode | null;
  getArrayValue: (idx: number) => number | string | bigint | boolean | RawJsonNode | null;
  getString: (key: string) => string | null;
  getNumber: (key: string) => number | null;
  getBigInt: (key: string) => bigint | null;
  getBoolean: (key: string) => boolean | null;
  elementCount: () => number | null;
  getType: () => number | null; // JsonNodeType
  getValueTypeByKey: (key: string) => number | null;
  getValueTypeByIndex: (idx: number) => number | null;
  hasKey: (key: string) => boolean;
  toString: () => string | null;
  getValue: (key: string | null) => number | string | bigint | boolean | RawJsonNode | null;
  values: () => List<number | string | bigint | boolean | RawJsonNode | null>;
}