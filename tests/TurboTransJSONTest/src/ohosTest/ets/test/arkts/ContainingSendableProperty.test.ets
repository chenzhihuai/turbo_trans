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
import { Tier0 } from 'turbotransjsontest/ets/model/sendable/containingsendableproperty/Tier0';
import { Tier1 } from '../../../../main/ets/model/sendable/containingsendableproperty/Tier1';
import { Tier2 } from '../../../../main/ets/model/sendable/containingsendableproperty/Tier2';
import {
  WillBeSendableGenericPropertyHolder
} from 'turbotransjsontest/ets/model/sendable/containingsendableproperty/WillBeSendableGenericPropertyHolder';

export default function ContainingSendablePropertyTest() {
  describe('ContainingSendablePropertyTest', () => {

    const tjson = TJSON;

    it('trans_containingSendableProperty', 0, () => {
      const sourceTier2 = new Tier2('Tier2'); // This is a sendable object.
      const sourceTier1 = new Tier1('Tier1', sourceTier2); // This is a sendable object.
      const source = new Tier0('Tier0', sourceTier1); // This is generate-sendable object.
      const encoded = tjson.encodeToString(source);

      const decoded = tjson.decodeFromString<Tier0>(encoded, Tier0);
      expect(decoded.name).assertEqual('Tier0');
      expect(decoded.tier1.name).assertEqual('Tier1');
      expect(decoded.tier1.tier2.name).assertEqual('Tier2');
    });

    it('trans_containingSendablePropertyInGenericParameter', 0, () => {
      const sourceTier2 = new Tier2('Tier2'); // This is a sendable object.
      const sourceTier1 = new Tier1('Tier1', sourceTier2); // This is a sendable object.
      const source = new WillBeSendableGenericPropertyHolder<Tier1>(sourceTier1); // This is generate-sendable object.
      const encoded = tjson.encodeToString<WillBeSendableGenericPropertyHolder<Tier1>>(
        source, { classKey: WillBeSendableGenericPropertyHolder, genericTypes: [Tier1] });

      const decoded = tjson.decodeFromString<WillBeSendableGenericPropertyHolder<Tier1>>(
        encoded, { classKey: WillBeSendableGenericPropertyHolder, genericTypes: [Tier1] });
      expect(decoded.prop.name).assertEqual('Tier1');
      expect(decoded.prop.tier2.name).assertEqual('Tier2');
    });

  });
}