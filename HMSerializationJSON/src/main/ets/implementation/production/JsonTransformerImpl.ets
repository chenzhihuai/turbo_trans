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
import { parse, stringify, parseInc, parseIncAsync } from 'libhmserializationjson.so';
import {
  JsonTransformer
} from '../../interface/internal/JsonTransformer';

/**
 * todo by 叶宁 补充注释
 */
export class JsonTransformerImpl implements JsonTransformer {
  // todo by 叶宁 构造方法补充选项入参

  plainJsonObjectToString(
    plainJsonObject: ESObject,
  ): string {
    return stringify(plainJsonObject);
  }

  stringToPlainJsonObject(
    jsonString: string,
  ): ESObject {
    return parse(jsonString);
  }

  bufferToPlainJsonObject(
    buffer: ArrayBuffer
  ): ESObject {
    return parseInc(buffer);
  }

  bufferToPlainJsonObjectAsync(
    buffer: ArrayBuffer
  ): Promise<ESObject> {
    return parseIncAsync(buffer);
  }
}