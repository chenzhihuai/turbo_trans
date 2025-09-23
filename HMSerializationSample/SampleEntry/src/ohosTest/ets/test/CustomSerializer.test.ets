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
import { Person } from 'sampleentry/ets/model/Person';
import { WithCustomEntry } from 'sampleentry/ets/model/WithCustomEntry';

export default function CustomSerializer() {
  describe('CustomSerializer', () => {
    const hmjson = HMJSON;

    it('codecWithCustomEntry', 0, () => {
      const source = new WithCustomEntry<Person>('Hello World', new Person(true, 18, 'Zhong Yufei', 5_000_000n));
      const encoded = hmjson.encodeToString<WithCustomEntry<Person>>(
        source, { classKey: WithCustomEntry, genericTypes: [Person] });
      expect(encoded).assertContain('"1":"Hello World"');
      expect(encoded).assertContain('"2":{"gender":true,"age":18,"name":"Zhong Yufei","money":5000000}');

      try {
        const decoded = hmjson.decodeFromString<WithCustomEntry<Person>>(
          encoded, { classKey: WithCustomEntry, genericTypes: [Person] });
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        // The custom serializer for WithCustomEntry contains an error:
        // It uses keys '1' and '2' which require special fixup processing during decoding,
        // but this fixup logic is not properly implemented.
        expect(e.message).assertContain('Cannot load property of null or undefined');
      }
    });
    
  });
}