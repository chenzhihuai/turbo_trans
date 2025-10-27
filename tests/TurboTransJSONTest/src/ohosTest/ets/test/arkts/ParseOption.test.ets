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

export default function ParseOptionTest() {
  describe('ParseOptionTest', () => {
    const tjson = TJSON;

    it('singleQuotedKey', 0, () => {
      const jsonString1 = '{\'name\':\'Trophy Name\'}';
      const deserialized1 = tjson.decodeFromString<Trophy>(jsonString1, Trophy);
      expect(deserialized1.name).assertEqual('Trophy Name');

      const jsonString2 = "{'name':'Trophy Name'}";
      const deserialized2 = tjson.decodeFromString<Trophy>(jsonString2, Trophy);
      expect(deserialized2.name).assertEqual('Trophy Name');
    });

  });
}