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
import {
  CustomPropertySerializerDemoModel
} from 'turbotransjsontest/ets/model/customserializer/CustomPropertySerializerDemoModel';
import { Person } from 'turbotransjsontest/ets/model/Person';
import {
  CustomPropertySerializerFactoryDemoModel
} from 'turbotransjsontest/ets/model/customserializer/CustomPropertySerializerFactoryDemoModel';
import { GenericParameterHolder } from 'turbotransjsontest/ets/model/customserializer/GenericParameterHolder';
import { Trophy } from '../../../../generated/ets/model/Trophy';
import { Place } from 'turbotransjsontest/ets/model/Place';

export default function CustomSerializerTest() {
  describe('CustomSerializerTest', () => {
    const tjson = TJSON;

    it('trans_withClassSerializer', 0, () => {
      const origin = new CustomClassSerializerDemoModel('My Name', 715, true);
      const encoded = tjson.encodeToString<CustomClassSerializerDemoModel>(
        origin, CustomClassSerializerDemoModel);
      expect(encoded).not().assertContain('"name":');
      expect(encoded).not().assertContain('"age":');
      expect(encoded).not().assertContain('"gender":');
      expect(encoded).assertContain('"reserved1":"My Name"');
      expect(encoded).assertContain('"reserved2":715');
      expect(encoded).assertContain('"reserved3":true');

      const decoded = tjson.decodeFromString<CustomClassSerializerDemoModel>(
        encoded, CustomClassSerializerDemoModel);
      expect(decoded.name).assertEqual('My Name');
      expect(decoded.age).assertEqual(715);
      expect(decoded.gender).assertEqual(true);
    });

    it('trans_withClassSerializerFactory', 0, () => {
      const origin = new CustomClassSerializerFactoryDemoModel<CoerceInputValuesStrictModel>(
        'Hello World',
        new CoerceInputValuesStrictModel(18)
      );
      const encoded = tjson.encodeToString<CustomClassSerializerFactoryDemoModel<CoerceInputValuesStrictModel>>(
        origin, { classKey: CustomClassSerializerFactoryDemoModel, genericTypes: [CoerceInputValuesStrictModel] });
      expect(encoded).assertContain('"1st":"Hello World"');
      expect(encoded).assertContain('"2":{"name":"default value","age":18,"habit":"HAVE_FUN","cool":true}');

      const decoded = tjson.decodeFromString<CustomClassSerializerFactoryDemoModel<CoerceInputValuesStrictModel>>(
        encoded, { classKey: CustomClassSerializerFactoryDemoModel, genericTypes: [CoerceInputValuesStrictModel] });
      expect(decoded.concreteTypeProperty).assertEqual('Hello World');
      expect(decoded.genericTypeProperty.name).assertEqual('default value');
      expect(decoded.genericTypeProperty.age).assertEqual(18);
      expect(decoded.genericTypeProperty.habit).assertEqual(Habit.HAVE_FUN);
      expect(decoded.genericTypeProperty.cool).assertEqual(true);
    });

    it('trans_withPropertySerializer', 0, () => {
      const source = new CustomPropertySerializerDemoModel(
        'My Name', 715, true, new Person(false, 613, 'His Name', 5_000_000n));
      const encoded = tjson.encodeToString<CustomPropertySerializerDemoModel>(
        source, CustomPropertySerializerDemoModel);
      expect(encoded).assertContain('"name":"My Name"');
      expect(encoded).assertContain('"age":715');
      expect(encoded).assertContain('"gender":true');
      expect(encoded).assertContain('"mate":"false_613_His Name_5000000"');

      const decoded = tjson.decodeFromString<CustomPropertySerializerDemoModel>(
        encoded, CustomPropertySerializerDemoModel);
      expect(decoded.name).assertEqual('My Name');
      expect(decoded.age).assertEqual(715);
      expect(decoded.gender).assertEqual(true);
      // Note: The following assertion relies on the fact that the `mate` property is decoded by a custom serializer.
      // This custom serializer does not invoke any `decodeXxx` methods from the `Decoder`;
      // instead, it parses each property independently.
      // This key difference must be noted.
      expect(decoded.mate.gender).assertEqual(false);
      expect(decoded.mate.age).assertEqual(613);
      expect(decoded.mate.name).assertEqual('His Name');
      expect(decoded.mate.money).assertEqual(5_000_000n);
    });

    it('trans_withPropertySerializerFactory', 0, () => {
      const source = new CustomPropertySerializerFactoryDemoModel<Place>(
        new GenericParameterHolder<Trophy>(new Trophy('Trophy name')),
        new GenericParameterHolder<Place>(new Place('City name')),
      );
      const encoded = tjson.encodeToString<CustomPropertySerializerFactoryDemoModel<Place>>(
        source, { classKey: CustomPropertySerializerFactoryDemoModel, genericTypes: [Place] });
      expect(encoded)
        .assertContain('"myTrophy":{"content":"turbotransjsontest/ets/model/Trophy.ets/Trophy.class","prop":{"name":"Trophy name"}}');
      expect(encoded)
        .assertContain('"myAttachment":{"content":"turbotransjsontest/ets/model/Place.ets/Place.class","prop":{"country":"中国","province":"","city":"City name"}}');

      const decoded = tjson.decodeFromString<CustomPropertySerializerFactoryDemoModel<Place>>(
        encoded, { classKey: CustomPropertySerializerFactoryDemoModel, genericTypes: [Place] });
      expect(decoded.myTrophy.prop.name).assertEqual('Trophy name');
      expect(decoded.myAttachment.prop.country).assertEqual('中国');
      expect(decoded.myAttachment.prop.province).assertEqual('');
      expect(decoded.myAttachment.prop.city).assertEqual('City name');
    });

  });
}