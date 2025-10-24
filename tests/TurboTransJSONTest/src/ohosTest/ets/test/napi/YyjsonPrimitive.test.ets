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
import { parse, stringify } from '@hadss/turbo-trans-json/src/main/ets/napi/Index';
import { describe, expect, it } from '@ohos/hypium';

export default function YyjsonPrimitiveTest() {
  describe('YyjsonPrimitiveTest', () => {
    it('stringifyUndefined_returnNullString', 0, () => {
      const stringified = stringify(undefined);
      expect(stringified).assertEqual('null');
    });

    it('parseUndefinedString_throwUnexpectedCharacterError', 0, () => {
      try {
        const parsed: ESObject = parse('undefined');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('unexpected character');
        expect(e.message).assertContain('undefined');
      }
    });

    it('stringifyNull_returnNullString', 0, () => {
      const stringified = stringify(null);
      expect(stringified).assertEqual('null');
    });

    it('parseNullString_returnNull', 0, () => {
      const parsed: ESObject = parse('null');
      expect(parsed).assertEqual(null);
    });

    it('stringifyBoolean_returnBooleanString', 0, () => {
      const stringified1 = stringify(true);
      expect(stringified1).assertEqual('true');

      const stringified2 = stringify(false);
      expect(stringified2).assertEqual('false');
    });

    it('parseBooleanString_returnBoolean', 0, () => {
      const parsed1: ESObject = parse('true');
      expect(parsed1).assertEqual(true);

      const parsed2: ESObject = parse('false');
      expect(parsed2).assertEqual(false);
    });

    it('stringifyFiniteNumber_returnFiniteNumberString', 0, () => {
      const stringified1 = stringify(-666);
      expect(stringified1).assertEqual('-666');

      const stringified2 = stringify(-666.0);
      expect(stringified2).assertEqual('-666');

      const stringified3 = stringify(-666.6);
      expect(stringified3).assertEqual('-666.6');

      // Note that -0666.6 is not a legal number

      const stringified100 = stringify(-0);
      expect(stringified100).assertEqual('0');

      const stringified101 = stringify(-0.0);
      expect(stringified101).assertEqual('0');

      const stringified102 = stringify(0);
      expect(stringified102).assertEqual('0');

      const stringified103 = stringify(0.0);
      expect(stringified103).assertEqual('0');

      const stringified104 = stringify(+0);
      expect(stringified104).assertEqual('0');

      const stringified105 = stringify(+0.0);
      expect(stringified105).assertEqual('0');

      const stringified200 = stringify(666);
      expect(stringified200).assertEqual('666');

      const stringified201 = stringify(666.0);
      expect(stringified201).assertEqual('666');

      const stringified202 = stringify(666.6);
      expect(stringified202).assertEqual('666.6');

      const stringified203 = stringify(+666);
      expect(stringified203).assertEqual('666');

      const stringified204 = stringify(+666.0);
      expect(stringified204).assertEqual('666');

      const stringified205 = stringify(+666.6);
      expect(stringified205).assertEqual('666.6');

      // Note that +0666.6 is not a legal number
    });

    it('parseFiniteNumberString_returnFiniteNumberOrBigint', 0, () => {
      const parsed1: ESObject = parse('-666');
      expect(parsed1).assertEqual(-666);

      const parsed2: ESObject = parse('-666.0');
      expect(parsed2).assertEqual(-666);

      const parsed3: ESObject = parse('-666.6');
      expect(parsed3).assertEqual(-666.6);

      try {
        const parsed4: ESObject = parse('-0666.6');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const parsed100: ESObject = parse('-0');
      expect(parsed100).assertEqual(0);

      const parsed101: ESObject = parse('-0.0');
      expect(parsed101).assertEqual(0);

      const parsed102: ESObject = parse('0');
      expect(parsed102).assertEqual(0);

      const parsed103: ESObject = parse('0.0');
      expect(parsed103).assertEqual(0);

      try {
        const parsed104: ESObject = parse('+0');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const parsed105: ESObject = parse('+0.0');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const parsed200: ESObject = parse('666');
      expect(parsed200).assertEqual(666);

      const parsed201: ESObject = parse('666.0');
      expect(parsed201).assertEqual(666);

      const parsed202: ESObject = parse('666.6');
      expect(parsed202).assertEqual(666.6);

      try {
        const parsed203: ESObject = parse('+666');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const parsed204: ESObject = parse('+666.0');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const parsed205: ESObject = parse('+666.6');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const parsed206: ESObject = parse('0666.6');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const parsed207: ESObject = parse('+0666.6');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      const parsed300: ESObject = parse('-1e6');
      expect(parsed300).assertEqual(-1_000_000); // Note that this is not bigint.

      const parsed301: ESObject = parse('-1.101e6');
      expect(parsed301).assertEqual(-1_101_000); // Note that this is not bigint.

      const parsed302: ESObject = parse('-1.101e-2');
      expect(parsed302).assertClose(-0.0101, 0.1);

      try {
        const parsed303: ESObject = parse('-01.101e-2');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      const parsed304: ESObject = parse('1e6');
      expect(parsed304).assertEqual(1_000_000); // Note that this is not bigint.

      const parsed305: ESObject = parse('1.101e6');
      expect(parsed305).assertEqual(1_101_000); // Note that this is not bigint.

      const parsed306: ESObject = parse('1.101e-2');
      expect(parsed306).assertClose(0.0101, 0.1);

      try {
        const parsed307: ESObject = parse('01.101e-2');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('number with leading zero is not allowed');
      }

      try {
        const parsed308: ESObject = parse('+1e6');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const parsed309: ESObject = parse('+1.101e6');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const parsed310: ESObject = parse('+1.101e-2');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }

      try {
        const parsed311: ESObject = parse('+01.101e-2');
        expect().assertFail();
      } catch (e) {
        expect(e.message).assertContain('no digit after sign');
      }
    });

    it('stringifyNonFiniteNumber_returnNonFiniteNumberString', 0, () => {
      const stringified1 = stringify(Number.NEGATIVE_INFINITY);
      expect(stringified1).assertEqual('-Infinity');

      const stringified2 = stringify(Number.POSITIVE_INFINITY);
      expect(stringified2).assertEqual('Infinity');

      const stringified3 = stringify(Number.NaN);
      expect(stringified3).assertEqual('NaN');
    });

    it('parseNonFiniteNumberString_returnNonFiniteNumber', 0, () => {
      const parsed1: ESObject = parse('-Infinity');
      expect(parsed1).assertEqual(Number.NEGATIVE_INFINITY);

      const parsed2: ESObject = parse('Infinity');
      expect(parsed2).assertEqual(Number.POSITIVE_INFINITY);

      const parsed3: ESObject = parse('NaN');
      expect(parsed3).assertNaN();
    });

    it('transNumber_exploreNumberBigintBorder', 0, () => {
      const encoded1 = stringify(9_000_000_000_000_000); // 15个0.
      expect(encoded1).assertEqual('9000000000000000');
      const decoded1: ESObject = parse(encoded1);
      expect(typeof decoded1).assertEqual('number');

      const encoded2 = stringify(10_000_000_000_000_000); // 16个0.
      expect(encoded2).assertEqual('10000000000000000');
      const decoded2: ESObject = parse(encoded2);
      expect(typeof decoded2).assertEqual('bigint');

      const encoded3 = stringify(1_000_000_000_000_000_000); // 18个0.
      expect(encoded3).assertEqual('1000000000000000000');
      const decoded3: ESObject = parse(encoded3);
      expect(typeof decoded3).assertEqual('bigint');

      const encoded4 = stringify(10_000_000_000_000_000_000); // 19个0.
      expect(encoded4).assertEqual('10000000000000000000.0');
      const decoded4: ESObject = parse(encoded4);
      expect(typeof decoded4).assertEqual('number');

      const encoded5 = stringify(100_000_000_000_000_000_000); // 20个0.
      expect(encoded5).assertEqual('100000000000000000000.0');
      const decoded5: ESObject = parse(encoded5);
      expect(typeof decoded5).assertEqual('number');

      const encoded6 = stringify(1_000_000_000_000_000_000_000); // 21个0.
      expect(encoded6).assertEqual('1e21');
      const decoded6: ESObject = parse(encoded6);
      expect(typeof decoded6).assertEqual('number');

      const encoded7 =
        stringify(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000); // 60个0.
      expect(encoded7).assertEqual('1e60');
      const decoded7: ESObject = parse(encoded7);
      expect(typeof decoded7).assertEqual('number');
    });

    it('transBigint_exploreNumberBigintBorder', 0, () => {
      const encoded1 = stringify(9_000_000_000_000_000n); // 15个0.
      expect(encoded1).assertEqual('9000000000000000');
      const decoded1: ESObject = parse(encoded1);
      expect(typeof decoded1).assertEqual('number');

      const encoded2 = stringify(10_000_000_000_000_000n); // 16个0.
      expect(encoded2).assertEqual('10000000000000000');
      const decoded2: ESObject = parse(encoded2);
      expect(typeof decoded2).assertEqual('bigint');

      const encoded3 = stringify(1_000_000_000_000_000_000n); // 18个0.
      expect(encoded3).assertEqual('1000000000000000000');
      const decoded3: ESObject = parse(encoded3);
      expect(typeof decoded3).assertEqual('bigint');

      const encoded4 = stringify(10_000_000_000_000_000_000n); // 19个0.
      expect(encoded4).assertEqual('"10000000000000000000"');
      const decoded4: ESObject = parse(encoded4);
      expect(typeof decoded4).assertEqual('string');

      const encoded5 = stringify(100_000_000_000_000_000_000n); // 20个0.
      expect(encoded5).assertEqual('"100000000000000000000"');
      const decoded5: ESObject = parse(encoded5);
      expect(typeof decoded5).assertEqual('string');

      const encoded6 = stringify(1_000_000_000_000_000_000_000n); // 21个0.
      expect(encoded6).assertEqual('"1000000000000000000000"');
      const decoded6: ESObject = parse(encoded6);
      expect(typeof decoded6).assertEqual('string');

      const encoded7 =
        stringify(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000n); // 60个0.
      expect(encoded7).assertEqual('"1000000000000000000000000000000000000000000000000000000000000"');
      const decoded7: ESObject = parse(encoded7);
      expect(typeof decoded7).assertEqual('string');
    });

    it('stringifyString_returnStringString', 0, () => {
      const stringified = stringify('abc');
      expect(stringified).assertEqual('"abc"');
    });

    it('parseStringString_returnString', 0, () => {
      const parsed: ESObject = parse('"abc"');
      expect(parsed).assertEqual('abc');
    });

    it('stringifyBigint_returnBigintString', 0, () => {
      const stringified1 = stringify(-666n);
      expect(stringified1).assertEqual('-666');

      // Note that -0666n is not a legal bigint.

      const stringified100 = stringify(-0n);
      expect(stringified100).assertEqual('0');

      const stringified102 = stringify(0n);
      expect(stringified102).assertEqual('0');

      // Note that +0n is not a legal bigint.

      const stringified200 = stringify(666n);
      expect(stringified200).assertEqual('666');

      // Note that 0666n is not a legal bigint.
      // Note that +666n is not a legal bigint.
    });

    it('parseBigintString_Omitted', 0, () => {
      // This test case is intentionally omitted as all relevant scenarios are already covered
      // by the 'parseFiniteNumberString_returnNumberOrBigint' test case, avoiding redundant testing.
      expect().not().assertFail();
    });

  });
}