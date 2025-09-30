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
import { Tier0 } from 'turbotransjsontest/ets/model/sendable/containingsendableproperty/Tier0';
import { Tier1 } from '../../../../main/ets/model/sendable/containingsendableproperty/Tier1';
import { Tier2 } from '../../../../main/ets/model/sendable/containingsendableproperty/Tier2';

export default function ContainingSendablePropertyTest() {
  describe('ContainingSendablePropertyTest', () => {
    const hmjson = HMJSON;

    it('codecTier0', 0, () => {
      const source = new Tier0('Tier0', new Tier1('Tier1', new Tier2('Tier2')));
      const encoded = hmjson.encodeToString(source);
      expect(encoded).assertEqual('{"name":"Tier0","tier1":{"name":"tier1","tier2":{"name":"tier2"}}}');
    });

    // todo by 叶宁 补充用例

  });
}