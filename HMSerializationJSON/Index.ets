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

export { IHMJSON, HMJSON, json, HMJSONOptions } from './src/main/ets/interface/HMJSON';

export { IHMSerializable } from './src/main/ets/interface/IHMSerializable';

export {
  JsonNodeType,
  JsonNode,
  JsonPrimitive,
  JsonObject,
  JsonArray,
  JsonNull,
  PrimitiveType
} from './src/main/ets/interface/JsonNode';

export { RawJsonNode } from 'libhmserializationjson.so';

export {
  parse,
  parseInc,
  parseIncAsync,
  stringify,
  stringifyToBuffer,
  parseWithOptions,
  parseIncWithOptions,
  parseIncAsyncWithOptions,
  stringifyWithOptions,
  stringifyToBufferWithOptions,
} from 'libhmserializationjson.so';