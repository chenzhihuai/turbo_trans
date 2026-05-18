/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
import { TJSON } from '@hadss/turbo-trans-json';
import { describe, expect, it } from '@ohos/hypium';
import { MissingStringArray } from 'turbotransjsontest/ets/model/StringArrayNoKey';


export default function NoKeyTest() {
  describe('NoKeyTest', () => {
    it('decodeNoKeyClassType', 0, () => {
      const noStringText: string = '{"key": 1628, "users": ["no", "string"]}';
      const decoded1 = TJSON.fromString<MissingStringArray>(noStringText, MissingStringArray);
      expect(decoded1.key).assertEqual(1628);
      expect(decoded1.users[0]).assertEqual('no');
      expect(decoded1.users[1]).assertEqual('string');

      const noStringArrayText: string = '{"key": 1828, "user": "no string array"}';
      const decoded2 = TJSON.fromString<MissingStringArray>(noStringArrayText, MissingStringArray);
      expect(decoded2.key).assertEqual(1828);
      expect(decoded2.user).assertEqual('no string array');
    });
  });
}