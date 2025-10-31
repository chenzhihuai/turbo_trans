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
import { UndefinedPropertyOwner } from 'turbotransjsontest/ets/model/primitiveproperty/UndefinedPropertyOwner';
import { NullPropertyOwner } from 'turbotransjsontest/ets/model/primitiveproperty/NullPropertyOwner';
import {
  StrictModeNullPropertyOwner
} from 'turbotransjsontest/ets/model/primitiveproperty/StrictModeNullPropertyOwner';
import { json, TJSON } from '@hadss/turbo-trans-json';
import { SerializationError, SerializationErrorCodes } from '@hadss/turbo-trans-core';

export default function PrimitiveTest() {
  describe('PrimitiveTest', () => {

    it('encodeUndefined_viaUndefined_returnNullString', 0, () => {
      const encoded = TJSON.encodeToString<undefined>(undefined, 'undefined');
      expect(encoded).assertEqual('null');
    });

    it('decodeUndefinedString_viaUndefined_throwError', 0, () => {
      try {
        const decoded = TJSON.decodeFromString<undefined>('undefined', 'undefined');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('decodeNullString_viaUndefined_returnUndefined', 0, () => {
      const decoded = TJSON.decodeFromString<undefined>('null', 'undefined');
      expect(decoded).assertEqual(undefined);
    });

    it('encodeNull_viaNull_returnNullString', 0, () => {
      const encoded = TJSON.encodeToString<null>(null, 'null');
      expect(encoded).assertEqual('null');
    });

    it('decodeUndefinedString_viaNull_throwError', 0, () => {
      try {
        const decoded = TJSON.decodeFromString<null>('undefined', 'null');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('decodeNullString_viaNull_returnNull', 0, () => {
      const decoded = TJSON.decodeFromString<null>('null', 'null');
      expect(decoded).assertEqual(null);
    });

    it('encodeBoolean_viaBoolean_returnBooleanString', 0, () => {
      const encoded1 = TJSON.encodeToString<boolean>(true, 'boolean');
      expect(encoded1).assertEqual('true');

      const encoded2 = TJSON.encodeToString<boolean>(false, 'boolean');
      expect(encoded2).assertEqual('false');
    });

    it('decodeBooleanString_viaBoolean_returnBoolean', 0, () => {
      const decoded1 = TJSON.decodeFromString<boolean>('true', 'boolean');
      expect(decoded1).assertEqual(true);

      const decoded2 = TJSON.decodeFromString<boolean>('false', 'boolean');
      expect(decoded2).assertEqual(false);
    });

    it('encodeFiniteNumber_viaNumber_returnFiniteNumberString', 0, () => {
      const encoded1 = TJSON.encodeToString<number>(-666, 'number');
      expect(encoded1).assertEqual('-666');

      const encoded2 = TJSON.encodeToString<number>(-666.0, 'number');
      expect(encoded2).assertEqual('-666');

      const encoded3 = TJSON.encodeToString<number>(-666.6, 'number');
      expect(encoded3).assertEqual('-666.6');

      // Note that -0666.6 is not a legal number

      const encoded100 = TJSON.encodeToString<number>(-0, 'number');
      expect(encoded100).assertEqual('0');

      const encoded101 = TJSON.encodeToString<number>(-0.0, 'number');
      expect(encoded101).assertEqual('0');

      const encoded102 = TJSON.encodeToString<number>(0, 'number');
      expect(encoded102).assertEqual('0');

      const encoded103 = TJSON.encodeToString<number>(0.0, 'number');
      expect(encoded103).assertEqual('0');

      const encoded104 = TJSON.encodeToString<number>(+0, 'number');
      expect(encoded104).assertEqual('0');

      const encoded105 = TJSON.encodeToString<number>(+0.0, 'number');
      expect(encoded105).assertEqual('0');

      const encoded200 = TJSON.encodeToString<number>(666, 'number');
      expect(encoded200).assertEqual('666');

      const encoded201 = TJSON.encodeToString<number>(666.0, 'number');
      expect(encoded201).assertEqual('666');

      const encoded202 = TJSON.encodeToString<number>(666.6, 'number');
      expect(encoded202).assertEqual('666.6');

      const encoded203 = TJSON.encodeToString<number>(+666, 'number');
      expect(encoded203).assertEqual('666');

      const encoded204 = TJSON.encodeToString<number>(+666.0, 'number');
      expect(encoded204).assertEqual('666');

      const encoded205 = TJSON.encodeToString<number>(+666.6, 'number');
      expect(encoded205).assertEqual('666.6');

      // Note that +0666.6 is not a legal number
    });

    it('decodeFiniteNumberString_viaNumber_returnFiniteNumberOrThrowError', 0, () => {
      const decoded1 = TJSON.decodeFromString<number>('-666', 'number');
      expect(decoded1).assertEqual(-666);

      const decoded2 = TJSON.decodeFromString<number>('-666.0', 'number');
      expect(decoded2).assertEqual(-666);

      const decoded3 = TJSON.decodeFromString<number>('-666.6', 'number');
      expect(decoded3).assertEqual(-666.6);

      try {
        const decoded4 = TJSON.decodeFromString<number>('-0666.6', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const decoded100 = TJSON.decodeFromString<number>('-0', 'number');
      expect(decoded100).assertEqual(0);

      const decoded101 = TJSON.decodeFromString<number>('-0.0', 'number');
      expect(decoded101).assertEqual(0);

      const decoded102 = TJSON.decodeFromString<number>('0', 'number');
      expect(decoded102).assertEqual(0);

      const decoded103 = TJSON.decodeFromString<number>('0.0', 'number');
      expect(decoded103).assertEqual(0);

      try {
        const decoded104 = TJSON.decodeFromString<number>('+0', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded105 = TJSON.decodeFromString<number>('+0.0', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const decoded200 = TJSON.decodeFromString<number>('666', 'number');
      expect(decoded200).assertEqual(666);

      const decoded201 = TJSON.decodeFromString<number>('666.0', 'number');
      expect(decoded201).assertEqual(666);

      const decoded202 = TJSON.decodeFromString<number>('666.6', 'number');
      expect(decoded202).assertEqual(666.6);

      try {
        const decoded203 = TJSON.decodeFromString<number>('+666', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded204 = TJSON.decodeFromString<number>('+666.0', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded205 = TJSON.decodeFromString<number>('+666.6', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded206 = TJSON.decodeFromString<number>('0666.6', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const decoded207 = TJSON.decodeFromString<number>('+0666.6', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const decoded300 = TJSON.decodeFromString<number>('-1e6', 'number');
      expect(decoded300).assertEqual(-1_000_000);

      const decoded301 = TJSON.decodeFromString<number>('-1.101e6', 'number');
      expect(decoded301).assertEqual(-1_101_000);

      const decoded302 = TJSON.decodeFromString<number>('-1.101e-2', 'number');
      expect(decoded302).assertClose(-0.0101, 0.1);

      try {
        const decoded303 = TJSON.decodeFromString<number>('-01.101e-2', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const decoded304 = TJSON.decodeFromString<number>('1e6', 'number');
      expect(decoded304).assertEqual(1_000_000);

      const decoded305 = TJSON.decodeFromString<number>('1.101e6', 'number');
      expect(decoded305).assertEqual(1_101_000);

      const decoded306 = TJSON.decodeFromString<number>('1.101e-2', 'number');
      expect(decoded306).assertClose(0.0101, 0.1);

      try {
        const decoded307 = TJSON.decodeFromString<number>('01.101e-2', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const decoded308 = TJSON.decodeFromString<number>('+1e6', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded309 = TJSON.decodeFromString<number>('+1.101e6', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded310 = TJSON.decodeFromString<number>('+1.101e-2', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded311 = TJSON.decodeFromString<number>('+01.101e-2', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }
    });

    it('encodeNonFiniteNumber_returnNonFiniteNumberString', 0, () => {
      const encoded1 = TJSON.encodeToString<number>(Number.NEGATIVE_INFINITY, 'number');
      expect(encoded1).assertEqual('-Infinity');

      const encoded2 = TJSON.encodeToString<number>(Number.POSITIVE_INFINITY, 'number');
      expect(encoded2).assertEqual('Infinity');

      const encoded3 = TJSON.encodeToString<number>(Number.NaN, 'number');
      expect(encoded3).assertEqual('NaN');
    });

    it('decodeNonFiniteNumberString_returnNonFiniteNumber', 0, () => {
      const decoded1 = TJSON.decodeFromString<number>('-Infinity', 'number');
      expect(decoded1).assertEqual(Number.NEGATIVE_INFINITY);

      const decoded2 = TJSON.decodeFromString<number>('Infinity', 'number');
      expect(decoded2).assertEqual(Number.POSITIVE_INFINITY);

      const decoded3 = TJSON.decodeFromString<number>('NaN', 'number');
      expect(decoded3).assertNaN();
    });

    it('encodeString_returnStringString', 0, () => {
      const encoded = TJSON.encodeToString<string>('abc', 'string');
      expect(encoded).assertEqual('"abc"');
    });

    it('decodeStringString_returnString', 0, () => {
      const decoded = TJSON.decodeFromString<string>('"abc"', 'string');
      expect(decoded).assertEqual('abc');
    });

    it('decodeNumberString_withoutVerifyDecodingType_returnNumber', 0, () => {
      // 15个0, napi层会返回number.
      // 正确性可以参考YyjsonPrimitive.test.ets中的transBigint_exploreNumberBigintBorder用例.
      const decoded = TJSON.decodeFromString<string>('9000000000000000', 'string');
      expect(decoded).assertEqual(9000000000000000);
    });

    it('decodeNumberString_withVerifyDecodingType_returnString', 0, () => {
      // 15个0, napi层会返回number.
      // 正确性可以参考YyjsonPrimitive.test.ets中的transBigint_exploreNumberBigintBorder用例.
      const verifyDecodingTypeTjson = json({ verifyDecodingType: true });
      const decoded = verifyDecodingTypeTjson.decodeFromString<string>('9000000000000000', 'string');
      expect(decoded).assertEqual('9000000000000000');
    });

    it('decodeBigintString_withoutVerifyDecodingType_returnBigint', 0, () => {
      // 16个0, napi层会返回bigint.
      // 正确性可以参考YyjsonPrimitive.test.ets中的transBigint_exploreNumberBigintBorder用例.
      const decoded = TJSON.decodeFromString<string>('10000000000000000', 'string');
      expect(decoded).assertEqual(10000000000000000n);
    });

    it('decodeBigintString_withVerifyDecodingType_returnString', 0, () => {
      // 16个0, napi层会返回bigint.
      // 正确性可以参考YyjsonPrimitive.test.ets中的transBigint_exploreNumberBigintBorder用例.
      const verifyDecodingTypeTjson = json({ verifyDecodingType: true });
      const decoded = verifyDecodingTypeTjson.decodeFromString<string>('10000000000000000', 'string');
      expect(decoded).assertEqual('10000000000000000');
    });

    it('encodeBigint_returnBigintString', 0, () => {
      const encoded1 = TJSON.encodeToString<bigint>(-666n, 'bigint');
      expect(encoded1).assertEqual('-666');

      // Note that -0666n is not a legal bigint.

      const encoded100 = TJSON.encodeToString<bigint>(-0n, 'bigint');
      expect(encoded100).assertEqual('0');

      const encoded102 = TJSON.encodeToString<bigint>(0n, 'bigint');
      expect(encoded102).assertEqual('0');

      // Note that +0n is not a legal bigint.

      const encoded200 = TJSON.encodeToString<bigint>(666n, 'bigint');
      expect(encoded200).assertEqual('666');

      // Note that 0666n is not a legal bigint.
      // Note that +666n is not a legal bigint.
    });

    it('decodeBigintString_returnBigintOrThrowError', 0, () => {
      const tjson = json({ verifyDecodingType: true });
      const decoded1 = tjson.decodeFromString<bigint>('-666', 'bigint');
      expect(decoded1).assertEqual(-666n);

      const decoded2 = tjson.decodeFromString<bigint>('-666.0', 'bigint');
      expect(decoded2).assertEqual(-666n);

      try {
        const decoded3 = tjson.decodeFromString<bigint>('-666.6', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message)
          .assertEqual(`Failed to convert to \`bigint\` when decoding \`bigint\`: expect a valid integer \`number\` or \`string\`, but got \`-666.6\` (type: \`number\`).`);
      }

      try {
        const decoded4 = tjson.decodeFromString<bigint>('-0666.6', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const decoded100 = tjson.decodeFromString<bigint>('-0', 'bigint');
      expect(decoded100).assertEqual(0n);

      const decoded101 = tjson.decodeFromString<bigint>('-0.0', 'bigint');
      expect(decoded101).assertEqual(0n);

      const decoded102 = tjson.decodeFromString<bigint>('0', 'bigint');
      expect(decoded102).assertEqual(0n);

      const decoded103 = tjson.decodeFromString<bigint>('0.0', 'bigint');
      expect(decoded103).assertEqual(0n);

      try {
        const decoded104 = tjson.decodeFromString<bigint>('+0', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded105 = tjson.decodeFromString<bigint>('+0.0', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const decoded200 = tjson.decodeFromString<bigint>('666', 'bigint');
      expect(decoded200).assertEqual(666n);

      const decoded201 = tjson.decodeFromString<bigint>('666.0', 'bigint');
      expect(decoded201).assertEqual(666n);

      try {
        const decoded202 = tjson.decodeFromString<bigint>('666.6', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message)
          .assertEqual(`Failed to convert to \`bigint\` when decoding \`bigint\`: expect a valid integer \`number\` or \`string\`, but got \`666.6\` (type: \`number\`).`);
      }

      try {
        const decoded203 = tjson.decodeFromString<bigint>('+666', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded204 = tjson.decodeFromString<bigint>('+666.0', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded205 = tjson.decodeFromString<bigint>('+666.6', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded206 = tjson.decodeFromString<bigint>('0666.6', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const decoded207 = tjson.decodeFromString<bigint>('+0666.6', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const decoded300 = tjson.decodeFromString<bigint>('-1e6', 'bigint');
      expect(decoded300).assertEqual(-1_000_000n);

      const decoded301 = tjson.decodeFromString<bigint>('-1.101e6', 'bigint');
      expect(decoded301).assertEqual(-1_101_000n);

      try {
        const decoded302 = tjson.decodeFromString<bigint>('-1.101e-2', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message)
          .assertEqual(`Failed to convert to \`bigint\` when decoding \`bigint\`: expect a valid integer \`number\` or \`string\`, but got \`-0.01101\` (type: \`number\`).`);
      }

      try {
        const decoded303 = tjson.decodeFromString<bigint>('-01.101e-2', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const decoded304 = tjson.decodeFromString<bigint>('1e6', 'bigint');
      expect(decoded304).assertEqual(1_000_000n);

      const decoded305 = tjson.decodeFromString<bigint>('1.101e6', 'bigint');
      expect(decoded305).assertEqual(1_101_000n);

      try {
        const decoded306 = tjson.decodeFromString<bigint>('1.101e-2', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message)
          .assertEqual(`Failed to convert to \`bigint\` when decoding \`bigint\`: expect a valid integer \`number\` or \`string\`, but got \`0.01101\` (type: \`number\`).`);
      }

      try {
        const decoded307 = tjson.decodeFromString<bigint>('01.101e-2', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const decoded308 = tjson.decodeFromString<bigint>('+1e6', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded309 = tjson.decodeFromString<bigint>('+1.101e6', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded310 = tjson.decodeFromString<bigint>('+1.101e-2', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const decoded311 = tjson.decodeFromString<bigint>('+01.101e-2', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }
    });

    it('encodeUndefinedProperty_willBeAbsent', 0, () => {
      const model = new UndefinedPropertyOwner(undefined);
      const encoded = TJSON.encodeToString<UndefinedPropertyOwner>(model);
      expect(encoded).not().assertContain('"p0":');
    });

    it('decodeAbsentElement_viaUndefined_returnUndefined', 0, () => {
      const encoded = '{}';
      const decoded = TJSON.decodeFromString<UndefinedPropertyOwner>(encoded, UndefinedPropertyOwner);
      expect(decoded.p0).assertEqual(undefined);
    });

    it('decodeUndefinedElement_viaUndefined_throwError', 0, () => {
      const jsonString = '{"p0":undefined}';
      try {
        const decoded = TJSON.decodeFromString<UndefinedPropertyOwner>(jsonString, UndefinedPropertyOwner);
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('decodeNullElement_viaUndefined_ReturnUndefined', 0, () => {
      const jsonString = '{"p0":null}';
      const decoded = TJSON.decodeFromString<UndefinedPropertyOwner>(jsonString, UndefinedPropertyOwner);
      expect(decoded.p0).assertEqual(undefined);
    });

    it('decodeAbsentElement_viaNull_returnUndefined', 0, () => {
      const encoded = '{}';
      const decoded = TJSON.decodeFromString<NullPropertyOwner>(encoded, NullPropertyOwner);
      expect(decoded.p0).assertEqual(null);
    });

    it('decodeAbsentElement_viaNullInStrictMode_throwMissingRequiredPropertiesError', 0, () => {
      const encoded = '{}';
      try {
        const decoded = TJSON.decodeFromString<StrictModeNullPropertyOwner>(encoded, StrictModeNullPropertyOwner);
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
        const decoded = TJSON.decodeFromString<NullPropertyOwner>(jsonString, NullPropertyOwner);
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('decodeNullElement_viaNull_ReturnNull', 0, () => {
      const jsonString = '{"p0":null}';
      const decoded = TJSON.decodeFromString<NullPropertyOwner>(jsonString, NullPropertyOwner);
      expect(decoded.p0).assertEqual(null);
    });
  });
}
