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

export default function PrimitiveTestSuite() {
  describe('PrimitiveTestSuite', () => {
    it('alwaysSuccess', 0, () => {
      expect(true).assertTrue();
    });
    // todo by 叶宁 未来补充其余的
    it('decodeNullString_viaUndefined_returnUndefined', 0, () => {
      const hmjson = HMJSON;
      const encoded = 'null';
      const decoded: undefined = hmjson.decodeFromString(encoded, 'undefined');
      expect(decoded).assertEqual(undefined);
    });
    it('decodeNullString_viaNull_returnNull', 0, () => {
      const hmjson = HMJSON;
      const encoded = 'null';
      const decoded: null = hmjson.decodeFromString(encoded, 'null');
      expect(decoded).assertEqual(null);
    });
  });
}
