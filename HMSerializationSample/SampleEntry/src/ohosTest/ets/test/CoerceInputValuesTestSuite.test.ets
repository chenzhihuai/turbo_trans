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
import { SerializationError, SerializationErrorCodes } from '@hadss/hmserialization-core';
import { HMJSON, json } from '@hadss/hmserialization-json';
import { describe, expect, it } from '@ohos/hypium';
import { CoerceInputValuesModel } from 'sampleentry/ets/model/CoerceInputValuesModel';
import { Habit } from '../../../main/ets/model/EnumOwner';

export default function CoerceInputValuesTestSuite() {
  describe('CoerceInputValuesTestSuite', () => {
    it('decodeNullNameModel_withDefaultConfig_throwSerializationError', 0, () => {
      const hmjson = HMJSON;
      const decoded = '{"name":null,"age":18}';
      try {
        const enumOwner = hmjson.decodeFromString<CoerceInputValuesModel>(decoded, CoerceInputValuesModel);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.DECODE_TYPE_MISMATCH);
        expect(e.message).assertContain('string');
        expect(e.message).assertContain('null');
      }
    });
    it('decodeInvalidHabitEnumModel_withDefaultConfig_throwSerializationError', 0, () => {
      const hmjson = HMJSON;
      const decoded = '{"habit":"PING PONG","age":18}';
      try {
        const enumOwner = hmjson.decodeFromString<CoerceInputValuesModel>(decoded, CoerceInputValuesModel);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.INVALID_ENUM_MEMBER);
      }
    });
    it('decodeNullCoolModel_withDefaultConfig_throwSerializationError', 0, () => {
      const hmjson = HMJSON;
      const decoded = '{"age":18,"cool":null}';
      try {
        const enumOwner = hmjson.decodeFromString<CoerceInputValuesModel>(decoded, CoerceInputValuesModel);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER);
        expect(e.message).assertContain('boolean | bigint');
      }
    });
    it('decodeNullNameModel_withCoerceInputValuesIsTrue_returnExpected', 0, () => {
      const hmjson = json({ coerceInputValues: true });
      const decoded = '{"name":null,"age":18}';
      const enumOwner = hmjson.decodeFromString<CoerceInputValuesModel>(decoded, CoerceInputValuesModel);
      expect(enumOwner.name).assertEqual('default value');
      expect(enumOwner.age).assertEqual(18);
      expect(enumOwner.habit).assertEqual(Habit.HAVE_FUN);
      expect(enumOwner.cool).assertEqual(true);
    });
    it('decodeTrueNameModel_withCoerceInputValuesIsTrue_throwSerializationError', 0, () => {
      const hmjson = json({ coerceInputValues: true });
      const decoded = '{"name":true,"age":18}';
      try {
        const enumOwner = hmjson.decodeFromString<CoerceInputValuesModel>(decoded, CoerceInputValuesModel);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.DECODE_TYPE_MISMATCH);
        expect(e.message).assertContain('string');
        expect(e.message).assertContain('boolean');
      }
    });
    it('decodeIllegalHabitModel_withCoerceInputValuesIsTrue_returnExpected', 0, () => {
      const hmjson = json({ coerceInputValues: true });
      const decoded = '{"age":18,"habit":"PING PONG"}';
      const enumOwner = hmjson.decodeFromString<CoerceInputValuesModel>(decoded, CoerceInputValuesModel);
      expect(enumOwner.name).assertEqual('default value');
      expect(enumOwner.age).assertEqual(18);
      expect(enumOwner.habit).assertEqual(Habit.HAVE_FUN);
      expect(enumOwner.cool).assertEqual(true);
    });
    it('decodeTrueHabitModel_withCoerceInputValuesIsTrue_throwSerializationError', 0, () => {
      const hmjson = json({ coerceInputValues: true });
      const decoded = '{"age":18,"habit":true}';
      try {
        const enumOwner = hmjson.decodeFromString<CoerceInputValuesModel>(decoded, CoerceInputValuesModel);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.DECODE_TYPE_MISMATCH);
        expect(e.message).assertContain('enum');
        expect(e.message).assertContain('boolean');
      }
    });
    it('decodeNullCoolModel_withCoerceInputValuesIsTrue_returnExpected', 0, () => {
      const hmjson = json({ coerceInputValues: true });
      const decoded = '{"age":18,"cool":null}';
      const enumOwner = hmjson.decodeFromString<CoerceInputValuesModel>(decoded, CoerceInputValuesModel);
      expect(enumOwner.name).assertEqual('default value');
      expect(enumOwner.age).assertEqual(18);
      expect(enumOwner.habit).assertEqual(Habit.HAVE_FUN);
      expect(enumOwner.cool).assertEqual(true);
    });
    it('decodeFullToCoerceInputValuesModel_withCoerceInputValuesIsTrue_returnExpected', 0, () => {
      const hmjson = json({ coerceInputValues: true });
      const decoded = '{"name":null,"age":18,"habit":"PING PONG","cool":null}';
      const enumOwner = hmjson.decodeFromString<CoerceInputValuesModel>(decoded, CoerceInputValuesModel);
      expect(enumOwner.name).assertEqual('default value');
      expect(enumOwner.age).assertEqual(18);
      expect(enumOwner.habit).assertEqual(Habit.HAVE_FUN);
      expect(enumOwner.cool).assertEqual(true);
    });
  });
}
