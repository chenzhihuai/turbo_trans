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
import { SerializationError, SerializationErrorCodes } from '@hadss/hmserialization-core';
import { UndefinedPropertyOwner } from 'turbotransjsontest/ets/model/primitiveproperty/UndefinedPropertyOwner';
import { NullPropertyOwner } from 'turbotransjsontest/ets/model/primitiveproperty/NullPropertyOwner';
import { StrictModeNullPropertyOwner } from 'turbotransjsontest/ets/model/primitiveproperty/StrictModeNullPropertyOwner';

export default function PrimitiveTest() {
  describe('PrimitiveTest', () => {
    it('decodeUndefined_viaUndefined_throwError', 0, () => {
      const jsonString = 'undefined';
      try {
        const decoded = HMJSON.decodeFromString<undefined>(jsonString, 'undefined');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('decodeUndefined_viaNull_throwError', 0, () => {
      const jsonString = 'undefined';
      try {
        const decoded = HMJSON.decodeFromString<null>(jsonString, 'null');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('decodeNull_viaUndefined_returnUndefined', 0, () => {
      const encoded = 'null';
      const decoded = HMJSON.decodeFromString<undefined>(encoded, 'undefined');
      expect(decoded).assertEqual(undefined);
    });

    it('decodeNull_viaNull_returnNull', 0, () => {
      const encoded = 'null';
      const decoded = HMJSON.decodeFromString<null>(encoded, 'null');
      expect(decoded).assertEqual(null);
    });

    it('encodeUndefinedProperty_willBeAbsent', 0, () => {
      const model = new UndefinedPropertyOwner(undefined);
      const encoded = HMJSON.encodeToString<UndefinedPropertyOwner>(model);
      expect(encoded).not().assertContain('"p0":');
    });

    it('decodeAbsentElement_viaUndefined_returnUndefined', 0, () => {
      const encoded = '{}';
      const decoded = HMJSON.decodeFromString<UndefinedPropertyOwner>(encoded, UndefinedPropertyOwner);
      expect(decoded.p0).assertEqual(undefined);
    });

    it('decodeUndefinedElement_viaUndefined_throwError', 0, () => {
      const jsonString = '{"p0":undefined}';
      try {
        const decoded = HMJSON.decodeFromString<UndefinedPropertyOwner>(jsonString, UndefinedPropertyOwner);
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('decodeNullElement_viaUndefined_ReturnUndefined', 0, () => {
      const jsonString = '{"p0":null}';
      const decoded = HMJSON.decodeFromString<UndefinedPropertyOwner>(jsonString, UndefinedPropertyOwner);
      expect(decoded.p0).assertEqual(undefined);
    });

    it('decodeAbsentElement_viaNull_returnUndefined', 0, () => {
      const encoded = '{}';
      const decoded = HMJSON.decodeFromString<NullPropertyOwner>(encoded, NullPropertyOwner);
      expect(decoded.p0).assertEqual(null);
    });

    it('decodeAbsentElement_viaNullInStrictMode_throwMissingRequiredPropertiesError', 0, () => {
      const encoded = '{}';
      try {
        const decoded = HMJSON.decodeFromString<StrictModeNullPropertyOwner>(encoded, StrictModeNullPropertyOwner);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
        expect(e.message).assertContain('p0');
      }
    });

    it('decodeUndefinedElement_viaNull_throwError', 0, () => {
      const jsonString = '{"p0":undefined}';
      try {
        const decoded = HMJSON.decodeFromString<NullPropertyOwner>(jsonString, NullPropertyOwner);
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('decodeNullElement_viaNull_ReturnNull', 0, () => {
      const jsonString = '{"p0":null}';
      const decoded = HMJSON.decodeFromString<NullPropertyOwner>(jsonString, NullPropertyOwner);
      expect(decoded.p0).assertEqual(null);
    });
    // todo by 叶宁 补充
  });
}
