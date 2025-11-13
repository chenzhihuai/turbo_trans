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
import { parse, stringify } from '@hadss/turbo-trans-json/src/main/ets/napi/Index';
import { MemoryTestCase } from '../utils/MemoryTestScaffold';

export const smallUsingYyjson: MemoryTestCase<ESObject> = {
  name: 'small using yyjson',
  fileName: 'small.json',
  encodeBlock: (obj: ESObject) => stringify(obj),
  decodeBlock: (jsonString): ESObject => parse(jsonString)
};

export const mediumUsingYyjson: MemoryTestCase<ESObject> = {
  name: 'medium using yyjson',
  fileName: 'github_events.json',
  encodeBlock: (obj: ESObject) => stringify(obj),
  decodeBlock: (jsonString): ESObject => parse(jsonString)
};

export const largeUsingYyjson: MemoryTestCase<ESObject> = {
  name: 'large using yyjson',
  fileName: 'twitter.json',
  encodeBlock: (obj: ESObject) => stringify(obj),
  decodeBlock: (jsonString): ESObject => parse(jsonString)
};

export const hugeUsingYyjson: MemoryTestCase<ESObject> = {
  name: 'huge using yyjson',
  fileName: 'huge.json',
  encodeBlock: (obj: ESObject) => stringify(obj),
  decodeBlock: (jsonString): ESObject => parse(jsonString)
};

export const chinaUsingYyjson: MemoryTestCase<ESObject> = {
  name: 'china using yyjson',
  fileName: 'china.json',
  encodeBlock: (obj: ESObject) => stringify(obj),
  decodeBlock: (jsonString): ESObject => parse(jsonString)
};

export const russiaUsingYyjson: MemoryTestCase<ESObject> = {
  name: 'russia using yyjson',
  fileName: 'russia.json',
  encodeBlock: (obj: ESObject) => stringify(obj),
  decodeBlock: (jsonString): ESObject => parse(jsonString)
};