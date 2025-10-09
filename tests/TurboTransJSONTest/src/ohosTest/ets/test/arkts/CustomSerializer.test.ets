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
  CoerceInputValuesPreciseModel
} from 'turbotransjsontest/ets/model/coerceinputvalues/CoerceInputValuesPreciseModel';
import {
  CustomClassSerializerFactoryDemoModel
} from 'turbotransjsontest/ets/model/CustomClassSerializerFactoryDemoModel';
import { Habit } from '../../../../main/ets/model/EnumOwner';

export default function CustomSerializerTest() {
  describe('CustomSerializerTest', () => {
    const hmjson = TJSON;

    it('transCustomClassSerializerFactoryDemoModel', 0, () => {
      const origin = new CustomClassSerializerFactoryDemoModel<CoerceInputValuesPreciseModel>(
        'Hello World',
        new CoerceInputValuesPreciseModel(18)
      );
      const encoded = hmjson.encodeToString<CustomClassSerializerFactoryDemoModel<CoerceInputValuesPreciseModel>>(
        origin, { classKey: CustomClassSerializerFactoryDemoModel, genericTypes: [CoerceInputValuesPreciseModel] });
      expect(encoded).assertContain('"1st":"Hello World"');
      expect(encoded).assertContain('"2":{"name":"default value","age":18,"habit":"HAVE_FUN","cool":true}');

      const decoded = hmjson.decodeFromString<CustomClassSerializerFactoryDemoModel<CoerceInputValuesPreciseModel>>(
        encoded, { classKey: CustomClassSerializerFactoryDemoModel, genericTypes: [CoerceInputValuesPreciseModel] });
      expect(decoded.concreteTypeProperty).assertEqual('Hello World');
      expect(decoded.genericTypeProperty.name).assertEqual('default value');
      expect(decoded.genericTypeProperty.age).assertEqual(18);
      expect(decoded.genericTypeProperty.habit).assertEqual(Habit.HAVE_FUN);
      expect(decoded.genericTypeProperty.cool).assertEqual(true);
    });

    // it('codecWithCustomEntry', 0, () => {
    //   const source = new WithClassCustomFactory<CoerceInputValuesPreciseModel>(
    //     'Hello World',
    //     new CoerceInputValuesPreciseModel(18)
    //   );
    //   const encoded = hmjson.encodeToString<WithClassCustomFactory<CoerceInputValuesPreciseModel>>(
    //     source, { classKey: WithClassCustomFactory, genericTypes: [CoerceInputValuesPreciseModel] });
    //   expect(encoded).assertContain('"1":"Hello World"');
    //   expect(encoded).assertContain('"2":{"name":"default value","age":18,"habit":"HAVE_FUN","cool":true}');
    //
    //   try {
    //     const decoded = hmjson.decodeFromString<WithClassCustomFactory<CoerceInputValuesPreciseModel>>(
    //       encoded, { classKey: WithClassCustomFactory, genericTypes: [CoerceInputValuesPreciseModel] });
    //     expect().assertFail();
    //   } catch (e) {
    //     expect(e instanceof Error).assertEqual(true);
    //     // The custom serializer for WithCustomEntry contains an error:
    //     // It uses keys '1' and '2' which require special fixup processing during decoding,
    //     // but this fixup logic is not properly implemented.
    //     expect(e.message)
    //       .assertContain('Cannot deserialize CoerceInputValuesPreciseModel from non-object serialized data in precise deserialization.');
    //   }
    // });

  });
}