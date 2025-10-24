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
import { collections, HashMap } from '@kit.ArkTS';

export default function MapClassDifferencesTest() {
  describe('MapClassDifferencesTest', () => {
    it('demonstrateMinus0Equals0Difference', 0, async () => {
      const map = new Map<number, string>();
      map.set(-0, '1');
      map.set(-0.0, '2');
      map.set(0, '3');
      map.set(0.0, '4');
      map.set(+0, '5');
      map.set(+0.0, '6');
      expect(map.get(-0)).assertEqual('6');
      expect(map.get(-0.0)).assertEqual('6');
      expect(map.get(0)).assertEqual('6');
      expect(map.get(0.0)).assertEqual('6');
      expect(map.get(+0)).assertEqual('6');
      expect(map.get(+0.0)).assertEqual('6');

      const collectionsMap = new collections.Map<number, string>();
      collectionsMap.set(-0, '1');
      collectionsMap.set(-0.0, '2');
      collectionsMap.set(0, '3');
      collectionsMap.set(0.0, '4');
      collectionsMap.set(+0, '5');
      collectionsMap.set(+0.0, '6');
      expect(collectionsMap.get(-0)).assertEqual('6');
      expect(collectionsMap.get(-0.0)).assertEqual('6');
      expect(collectionsMap.get(0)).assertEqual('6');
      expect(collectionsMap.get(0.0)).assertEqual('6');
      expect(collectionsMap.get(+0)).assertEqual('6');
      expect(collectionsMap.get(+0.0)).assertEqual('6');

      const hashMap = new HashMap<number, string>();
      hashMap.set(-0, '1');
      hashMap.set(-0.0, '2');
      hashMap.set(0, '3');
      hashMap.set(0.0, '4');
      hashMap.set(+0, '5');
      hashMap.set(+0.0, '6');
      expect(hashMap.get(-0)).assertEqual('2');
      expect(hashMap.get(-0.0)).assertEqual('2');
      expect(hashMap.get(0)).assertEqual('6');
      expect(hashMap.get(0.0)).assertEqual('6');
      expect(hashMap.get(+0)).assertEqual('6');
      expect(hashMap.get(+0.0)).assertEqual('6');

    });
  });
}

