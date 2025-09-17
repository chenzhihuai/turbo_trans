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
import { HMJSON } from '@hadss/hmserialization-json';
import { describe, expect, it } from '@ohos/hypium';
import { EnumOwner, Habit, Sport } from '../../../main/ets/model/EnumOwner';

export default function EnumTestSuite() {
  describe('EnumTestSuite', () => {
    it('alwaysSuccess', 0, () => {
      expect(true).assertTrue();
    });
    it('encodeEnumOwner_withDefaultConfig_returnExpected', 0, () => {
      const hmjson = HMJSON;

      const enumOwner1 = new EnumOwner(Habit.HAVE_FUN, Sport.FOOTBALL);
      const encoded1 = hmjson.encodeToString(enumOwner1);
      expect(encoded1).assertEqual('{"habit":"HAVE_FUN","sport":"FOOTBALL"}');

      const enumOwner2 = new EnumOwner(Habit.READING, Sport.BASKETBALL);
      const encoded2 = hmjson.encodeToString(enumOwner2);
      expect(encoded2).assertEqual('{"habit":"READING","sport":"BASKETBALL"}');

      const enumOwner3 = new EnumOwner(Habit.SPORT, Sport.TENNIS);
      const encoded3 = hmjson.encodeToString(enumOwner3);
      expect(encoded3).assertEqual('{"habit":"SPORT","sport":"TENNIS"}');
    });
    it('decodeValidEnumOwner_withDefaultConfig_returnExpected', 0, () => {
      const hmjson = HMJSON;

      const decoded1 = '{"habit":"HAVE_FUN","sport":"FOOTBALL"}';
      const enumOwner1 = hmjson.decodeFromString<EnumOwner>(decoded1, EnumOwner);
      expect(enumOwner1.habit).assertEqual(Habit.HAVE_FUN);
      expect(enumOwner1.sport).assertEqual(Sport.FOOTBALL);

      const decoded2 = '{"habit":"READING","sport":"BASKETBALL"}';
      const enumOwner2 = hmjson.decodeFromString<EnumOwner>(decoded2, EnumOwner);
      expect(enumOwner2.habit).assertEqual(Habit.READING);
      expect(enumOwner2.sport).assertEqual(Sport.BASKETBALL);

      const decoded3 = '{"habit":"SPORT","sport":"TENNIS"}';
      const enumOwner3 = hmjson.decodeFromString<EnumOwner>(decoded3, EnumOwner);
      expect(enumOwner3.habit).assertEqual(Habit.SPORT);
      expect(enumOwner3.sport).assertEqual(Sport.TENNIS);
    });
  });
}
