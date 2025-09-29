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
import { parse } from '@hadss/hmserialization-json';
import { describe, expect, it } from '@ohos/hypium';

export default function YyjsonPrimitiveTest() {
  describe('YyjsonPrimitiveTest', () => {
    it('parseUndefined_throwError', 0, () => {
      const jsonString = 'undefined';
      try {
        const parsed: ESObject = parse(jsonString);
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('parseNull_returnNull', 0, () => {
      const jsonString = 'null';
      const parsed: ESObject = parse(jsonString);
      expect(parsed).assertEqual(null);
    });

    it('decodeAbsentElement_returnUndefined', 0, () => {
      const jsonString = '{}';
      const parsed: ESObject = parse(jsonString);
      expect(parsed.p0).assertEqual(undefined);
    });

    it('decodeUndefinedElement_throwError', 0, () => {
      const jsonString = '{"p0":undefined}';
      try {
        const parsed: ESObject = parse(jsonString);
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('decodeNullElement_ReturnNull', 0, () => {
      const jsonString = '{"p0":null}';
      const parsed: ESObject = parse(jsonString);
      expect(parsed.p0).assertEqual(null);
    });

    // todo by 叶宁 补充
  });
}