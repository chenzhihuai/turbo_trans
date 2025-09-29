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
import { ComplexModel } from 'turbotransjsontest/ets/model/ComplexModel';
import { StrictModeComplexModel } from 'turbotransjsontest/ets/model/StrictModeComplexModel';

export default function ComplexModelTest() {
  describe('ComplexModelTest', () => {
    it('encode_withDefaultConfig_returnExpected', 0, () => {
      const hmjson = HMJSON;
      const model: ComplexModel = new ComplexModel('test', 1);
      const encoded = hmjson.encodeToString(model, ComplexModel);
      expect(encoded)
        .assertEqual('{"name":"test","age":1,"optionalProperty1":"default value","optionalProperty3":null,"requiredProperty1":"default value","requiredProperty3":null}');
    });

    it('encode_withExplicitNullsIsFalse_returnExpected', 0, () => {
      const hmjson = json({ explicitNulls: false });
      const model: ComplexModel = new ComplexModel('test', 1);
      const encoded = hmjson.encodeToString(model, ComplexModel);
      expect(encoded)
        .assertEqual('{"name":"test","age":1,"optionalProperty1":"default value","requiredProperty1":"default value"}');
    });

    it('decodeEmptyObject_withDefaultConfigInStrictMode_throwMissingRequiredPropertyError', 0, () => {
      const hmjson = HMJSON;
      const encoded = '{}';
      try {
        const decoded = hmjson.decodeFromString<StrictModeComplexModel>(encoded, StrictModeComplexModel);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
        expect(e.message).assertContain('name');
        expect(e.message).assertContain('age');
        expect(e.message).assertContain('requiredProperty1');
        expect(e.message).assertContain('requiredProperty2');
        expect(e.message).assertContain('requiredProperty3');
      }
    });

    it('decodeValidObject_withDefaultConfig_returnExpected', 0, () => {
      const hmjson = HMJSON;
      const encoded =
        '{"name":"名字","age":22,"requiredProperty1":"有个值","requiredProperty2":null,"requiredProperty3":null}';
      const decoded: ComplexModel = hmjson.decodeFromString(encoded, ComplexModel);
      expect(decoded.name).assertEqual('名字');
      expect(decoded.age).assertEqual(22);
      expect(decoded.requiredProperty1).assertEqual('有个值');
      expect(decoded.requiredProperty2).assertEqual(undefined);
      expect(decoded.requiredProperty3).assertEqual(null);
      expect(decoded.optionalProperty1).assertEqual('default value');
      expect(decoded.optionalProperty2).assertEqual(undefined);
      expect(decoded.optionalProperty3).assertEqual(null);
    });

    it('decodeHavingUnknownKeyObject_withDefaultConfigInStrictMode_throwEncounterUnknownError', 0, () => {
      const hmjson = HMJSON;
      const encoded = '{' +
        '"name":"名字",' +
        '"age":22,' +
        '"requiredProperty1":"有个值",' +
        '"requiredProperty2":"又有个值",' +
        '"requiredProperty3":"又又有个值",' +
        '"unknownKey": "unknownValue"' +
        '}';
      try {
        const decoded = hmjson.decodeFromString<StrictModeComplexModel>(encoded, StrictModeComplexModel);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCOUNTER_UNKNOWN_KEY);
      }
    });

    it('decodeHavingUnknownKeyObject_withIgnoreUnknownKeyIsTrue_returnExpected', 0, () => {
      const hmjson = json({ ignoreUnkownKeys: true });
      const encoded =
        '{"name":"名字","age":22,"requiredProperty1":"有个值","requiredProperty2":"又有个值","requiredProperty3":"又又有个值", "unknownKey": "unknownValue"}';
      const decoded: ComplexModel = hmjson.decodeFromString(encoded, ComplexModel);
      expect(decoded.name).assertEqual('名字');
      expect(decoded.age).assertEqual(22);
      expect(decoded.requiredProperty1).assertEqual('有个值');
      expect(decoded.requiredProperty2).assertEqual('又有个值');
      expect(decoded.requiredProperty3).assertEqual('又又有个值');
      expect(decoded.optionalProperty1).assertEqual('default value');
      expect(decoded.optionalProperty2).assertEqual(undefined);
      expect(decoded.optionalProperty3).assertEqual(null);
    });
  });
}
