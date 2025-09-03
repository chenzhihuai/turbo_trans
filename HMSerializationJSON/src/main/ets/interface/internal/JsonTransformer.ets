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
 * @brief Defines the transformation stage in a two-step json serialization/deserialization pipeline:
 *
 * 1. **Serialization Flow**:
 *    `Encoder → Transformer`
 *    Encodes typed object to plain json object, then transforms it to json string.
 *
 * 2. **Deserialization Flow**:
 *    `Transformer → Decoder`
 *    Transforms serialized json string to plain json object, then decodes to typed object.
 *
 * @note This interface is internal to the serialization library.
 */
export interface JsonTransformer {

  /**
   * todo by 叶宁 补充该文件的注释
   * @param plainJsonObject
   * @returns
   */
  plainJsonObjectToString(plainJsonObject: ESObject): string;

  stringToPlainJsonObject(jsonString: string): ESObject;

  bufferToPlainJsonObject(buffer: ArrayBuffer): ESObject;

  bufferToPlainJsonObjectAsync(buffer: ArrayBuffer): Promise<ESObject>;

}