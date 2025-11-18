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
import { describe, expect, it } from '@ohos/hypium';
import { TJSON } from '@hadss/turbo-trans-json';
import { Trophy } from 'turbotransjsontest/ets/model/Trophy';
import { loadDataToString } from '../../utils/DataLoaderUtil';
import { Json5Example } from 'turbotransjsontest/ets/model/parseoption/Json5Example';

export default function ParseOptionTest() {
  describe('ParseOptionTest', () => {
    const tjson = TJSON;

    it('singleQuotedKey', 0, () => {
      const jsonString1 = '{\'name\':\'Trophy Name\'}';
      const deserialized1 = tjson.fromString<Trophy>(jsonString1, Trophy);
      expect(deserialized1.name).assertEqual('Trophy Name');

      const jsonString2 = "{'name':'Trophy Name'}";
      const deserialized2 = tjson.fromString<Trophy>(jsonString2, Trophy);
      expect(deserialized2.name).assertEqual('Trophy Name');
    });

    it('readJson5', 0, () => {
      const jsonString = loadDataToString('example.json5');
      const decoded = tjson.fromString<Json5Example>(jsonString, Json5Example);
      expect(decoded.id).assertEqual(123);
      expect(decoded.name).assertEqual('My Name');
      expect(decoded.color).assertEqual(0x66CCFF);
      expect(decoded.min).assertEqual(0.001);
      expect(decoded.max).assertEqual(888.8);
      // Note: The assertion expects '\xAA' for `data`
      // due to a critical parsing behavior in C-based JSON parsers like YYJSON:
      // - The original value '\xAA\x00\xFF' includes \x00 (ASCII null character),
      // which acts as a string terminator in C-style string handling.
      // - Even with YYJSON_READ_ALLOW_EXT_ESCAPE enabled (to support \x hex escapes),
      // \x00 is parsed as a null terminator.
      // - This causes the parser to stop processing immediately after \x00, truncating the string.
      // Only the content before \x00 (\xAA in this case) is retained.
      expect(decoded.data).assertEqual('\xAA');
    });

  });
}