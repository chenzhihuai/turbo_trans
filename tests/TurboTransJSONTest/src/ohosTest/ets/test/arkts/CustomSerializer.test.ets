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

import { TJSON } from '@hadss/turbo-trans-json';
import { describe, expect, it } from '@ohos/hypium';
import {
  CustomClassSerializerDemoModel
} from 'turbotransjsontest/ets/model/customserializer/CustomClassSerializerDemoModel';
import {
  CustomClassSerializerFactoryDemoModel
} from 'turbotransjsontest/ets/model/customserializer/CustomClassSerializerFactoryDemoModel';
import {
  CoerceInputValuesStrictModel
} from 'turbotransjsontest/ets/model/coerceinputvalues/CoerceInputValuesStrictModel';
import { Habit } from '../../../../main/ets/model/EnumOwner';

export default function CustomSerializerTest() {
  describe('CustomSerializerTest', () => {
    const hmjson = TJSON;

    it('transCustomClassSerializerDemoModel', 0, () => {
      const origin = new CustomClassSerializerDemoModel('Ye Ning', 715, true);
      const encoded = hmjson.encodeToString<CustomClassSerializerDemoModel>(
        origin, CustomClassSerializerDemoModel);
      expect(encoded).not().assertContain('"name":');
      expect(encoded).not().assertContain('"age":');
      expect(encoded).not().assertContain('"gender":');
      expect(encoded).assertContain('"reserved1":"Ye Ning"');
      expect(encoded).assertContain('"reserved2":715');
      expect(encoded).assertContain('"reserved3":true');

      const decoded = hmjson.decodeFromString<CustomClassSerializerDemoModel>(
        encoded, CustomClassSerializerDemoModel);
      expect(decoded.name).assertEqual('Ye Ning');
      expect(decoded.age).assertEqual(715);
      expect(decoded.gender).assertEqual(true);
    });

    it('transCustomClassSerializerFactoryDemoModel', 0, () => {
      const origin = new CustomClassSerializerFactoryDemoModel<CoerceInputValuesStrictModel>(
        'Hello World',
        new CoerceInputValuesStrictModel(18)
      );
      const encoded = hmjson.encodeToString<CustomClassSerializerFactoryDemoModel<CoerceInputValuesStrictModel>>(
        origin, { classKey: CustomClassSerializerFactoryDemoModel, genericTypes: [CoerceInputValuesStrictModel] });
      expect(encoded).assertContain('"1st":"Hello World"');
      expect(encoded).assertContain('"2":{"name":"default value","age":18,"habit":"HAVE_FUN","cool":true}');

      const decoded = hmjson.decodeFromString<CustomClassSerializerFactoryDemoModel<CoerceInputValuesStrictModel>>(
        encoded, { classKey: CustomClassSerializerFactoryDemoModel, genericTypes: [CoerceInputValuesStrictModel] });
      expect(decoded.concreteTypeProperty).assertEqual('Hello World');
      expect(decoded.genericTypeProperty.name).assertEqual('default value');
      expect(decoded.genericTypeProperty.age).assertEqual(18);
      expect(decoded.genericTypeProperty.habit).assertEqual(Habit.HAVE_FUN);
      expect(decoded.genericTypeProperty.cool).assertEqual(true);
    });

  });
}