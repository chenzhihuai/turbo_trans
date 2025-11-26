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

/** Save map load modulue data. */
const g_mapLoadData: Map<string, () => Object> = new Map();

/**
 * Add map load modulue data.
 * @param [typeUrl] typeUrl to set
 * @param [createInstanceFunc] createInstanceFunc to set
 */
export function addMapData(typeUrl: string, createInstanceFunc: () => ESObject) {
  if (g_mapLoadData.has(typeUrl)) {
    return;
  }
  g_mapLoadData.set(typeUrl, createInstanceFunc);
}

/**
 * Create instance object by typeUrl.
 * @param [typeUrl] typeUrl data
 * @return instance object
 */
export function createInstance(typeUrl: string) {
  const func = g_mapLoadData.get(typeUrl);
  if (func) {
    return func();
  }
  return undefined;
}