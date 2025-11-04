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

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium';
import { DefaultValuesExample, IDefaultValuesExample } from '../../../../generated/ets/model/default_test_pb2';
import { Uint8ArrayToString } from '../../utils/convert';

export default function DefaultValueTest() {
  let object: IDefaultValuesExample = new DefaultValuesExample();
  describe('DefaultValueTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    })
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    })
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    })
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    })

    it('IntAndFixedDefaultValueTest', 0, () => {
      expect(object.default_int32).assertEqual(-2147483648);
      expect(object.default_sint32).assertEqual(2147483647);
      expect(object.default_sfixed32).assertEqual(0);

      expect(object.default_uint32).assertEqual(4294967295);
      expect(object.default_fixed32).assertEqual(123456789);

      expect(object.default_int64).assertEqual(-9223372036854775808n);
      expect(object.default_sint64).assertEqual(9223372036854775807n);
      expect(object.default_sfixed64).assertEqual(-1);

      expect(object.default_uint64).assertEqual(18446744073709551615n);
      expect(object.default_fixed64).assertEqual(42);
    })

    it('FloatAndDoubleDefaultValueTest', 0, () => {
      expect(object.default_float).assertEqual(3.142558);
      expect(object.default_float_inf).assertEqual(Infinity);
      expect(object.default_float_neg_inf).assertEqual(-Infinity);
      expect(String(object.default_float_nan)).assertEqual('NaN');

      expect(object.default_double).assertEqual(-2.718281828459);
      expect(object.default_double_inf).assertEqual(Infinity);
      expect(object.default_double_neg_inf).assertEqual(-Infinity);
      expect(String(object.default_double_nan)).assertEqual('NaN');
    })

    it('BooleanDefaultValueTest', 0, () => {
      expect(object.default_bool_true).assertEqual(true);
      expect(object.default_bool_false).assertEqual(false);
    })

    it('StringAndBytesDefaultValueTest', 0, () => {
      expect(object.default_string_empty).assertEqual('');
      expect(object.default_string_text).assertEqual('Hello, 世界 🌍');
      expect(object.default_string_escape).assertEqual('Line1\nLine2\tTabbed01A\nB中');

      expect(Uint8ArrayToString(object.default_bytes_empty!)).assertEqual('');
      expect(Uint8ArrayToString(object.default_bytes_ascii!)).assertEqual('abc');
      let uint8Array = new Uint8Array([222, 173, 190, 239]);
      expect(object.default_bytes_hex!.length).assertEqual(uint8Array.length);
      for (let i = 0; i < object.default_bytes_hex!.length; i++) {
        expect(object.default_bytes_hex![i]).assertEqual(uint8Array[i]);
      }
    })

    it('EnumDefaultValueTest', 0, () => {
      expect(object.default_enum_explicit).assertEqual(1);
      expect(object.default_enum_implicit).assertEqual(0);
    })

    it('NestedDefaultValueTest', 0, () => {
      expect(object.default_message?.note).assertEqual('inner default text');
      expect(object.default_message?.value).assertEqual(42);
    })
  })
}