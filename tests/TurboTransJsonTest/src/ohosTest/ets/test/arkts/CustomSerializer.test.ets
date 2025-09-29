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
import {
  CoerceInputValuesPreciseModel
} from 'turbotransjsontest/ets/model/coerceinputvalues/CoerceInputValuesPreciseModel';
import { WithCustomEntry } from 'turbotransjsontest/ets/model/WithCustomEntry';

export default function CustomSerializerTest() {
  describe('CustomSerializerTest', () => {
    const hmjson = HMJSON;

    it('codecWithCustomEntry', 0, () => {
      const source = new WithCustomEntry<CoerceInputValuesPreciseModel>(
        'Hello World',
        new CoerceInputValuesPreciseModel(18)
      );
      const encoded = hmjson.encodeToString<WithCustomEntry<CoerceInputValuesPreciseModel>>(
        source, { classKey: WithCustomEntry, genericTypes: [CoerceInputValuesPreciseModel] });
      expect(encoded).assertContain('"1":"Hello World"');
      expect(encoded).assertContain('"2":{"name":"default value","age":18,"habit":"HAVE_FUN","cool":true}');

      try {
        const decoded = hmjson.decodeFromString<WithCustomEntry<CoerceInputValuesPreciseModel>>(
          encoded, { classKey: WithCustomEntry, genericTypes: [CoerceInputValuesPreciseModel] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        // The custom serializer for WithCustomEntry contains an error:
        // It uses keys '1' and '2' which require special fixup processing during decoding,
        // but this fixup logic is not properly implemented.
        expect(e.message)
          .assertContain('Cannot deserialize CoerceInputValuesPreciseModel from non-object serialized data in precise deserialization.');
      }
    });

  });
}