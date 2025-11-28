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
import { defaultPatternAndNoSendable_default_test_pb2 } from '@hadss/turbotransprotobufcommon';
import { IsDoubleEqual, IsFloatEqual } from '../../utils/Compare';
import { Uint8ArrayToString } from '../../utils/convert';

const BLUE = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.Color.BLUE;
const MAGENTA = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.Color.MAGENTA;

export default function DefaultValueTest() {
  let object: defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample =
    new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
  describe('DefaultValueTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    });
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    });
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    });
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    });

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
    });

    it('FloatAndDoubleDefaultValueTest', 0, () => {
      expect(object.default_float).assertEqual(3.142558);
      expect(object.default_float_inf).assertEqual(Infinity);
      expect(object.default_float_neg_inf).assertEqual(-Infinity);
      expect(String(object.default_float_nan)).assertEqual('NaN');

      expect(object.default_double).assertEqual(-2.718281828459);
      expect(object.default_double_inf).assertEqual(Infinity);
      expect(object.default_double_neg_inf).assertEqual(-Infinity);
      expect(String(object.default_double_nan)).assertEqual('NaN');
    });

    it('BooleanDefaultValueTest', 0, () => {
      expect(object.default_bool_true).assertEqual(true);
      expect(object.default_bool_false).assertEqual(false);
    });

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
    });

    it('EnumDefaultValueTest', 0, () => {
      expect(object.default_enum_explicit).assertEqual(1);
      expect(object.default_enum_implicit).assertEqual(0);
    });

    it('NestedDefaultValueTest', 0, () => {
      expect(object.default_message).assertEqual(undefined);
    });

    it('EncodeAndDecodeDefaultValueTest', 0, () => {
      let defaultObject: defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample =
        new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample;

      buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
      res = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.decode(buffer)!;

      expect(res.default_int32).assertEqual(defaultObject.default_int32);
      expect(res.default_sint32).assertEqual(defaultObject.default_sint32);
      expect(res.default_sfixed32).assertEqual(defaultObject.default_sfixed32);
      expect(res.default_uint32).assertEqual(defaultObject.default_uint32);
      expect(res.default_fixed32).assertEqual(defaultObject.default_fixed32);
      expect(res.default_int64).assertEqual(defaultObject.default_int64);
      expect(res.default_sint64).assertEqual(defaultObject.default_sint64);
      expect(res.default_sfixed64).assertEqual(defaultObject.default_sfixed64);
      expect(res.default_uint64).assertEqual(defaultObject.default_uint64);
      expect(res.default_fixed64).assertEqual(defaultObject.default_fixed64);

      expect(res.default_float).assertEqual(defaultObject.default_float);
      expect(res.default_float_inf).assertEqual(defaultObject.default_float_inf);
      expect(res.default_float_neg_inf).assertEqual(defaultObject.default_float_neg_inf);
      expect(String(res.default_float_nan)).assertEqual(String(defaultObject.default_float_nan));
      expect(res.default_double).assertEqual(defaultObject.default_double);
      expect(res.default_double_inf).assertEqual(defaultObject.default_double_inf);
      expect(res.default_double_neg_inf).assertEqual(defaultObject.default_double_neg_inf);
      expect(String(res.default_double_nan)).assertEqual(String(defaultObject.default_double_nan));

      expect(res.default_bool_true).assertEqual(defaultObject.default_bool_true);
      expect(res.default_bool_false).assertEqual(defaultObject.default_bool_false);

      expect(res.default_string_empty).assertEqual(defaultObject.default_string_empty);
      expect(res.default_string_text).assertEqual(defaultObject.default_string_text);
      expect(res.default_string_escape).assertEqual(defaultObject.default_string_escape);
      expect(Uint8ArrayToString(res.default_bytes_empty!))
        .assertEqual(Uint8ArrayToString(defaultObject.default_bytes_empty!));
      expect(Uint8ArrayToString(res.default_bytes_ascii!))
        .assertEqual(Uint8ArrayToString(defaultObject.default_bytes_ascii!));
      expect(res.default_bytes_hex!.length).assertEqual(defaultObject.default_bytes_hex!.length);
      for (let i = 0; i < res.default_bytes_hex!.length; i++) {
        expect(res.default_bytes_hex![i]).assertEqual(defaultObject.default_bytes_hex![i]);
      }

      expect(res.default_enum_explicit).assertEqual(defaultObject.default_enum_explicit);
      expect(res.default_enum_implicit).assertEqual(defaultObject.default_enum_implicit);

      expect(res.default_message).assertEqual(defaultObject.default_message);
      expect(res.default_message).assertEqual(defaultObject.default_message);
    });

    it('EncodeAndDecodeChangeValueTest', 0, () => {
      let defaultObject: defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample =
        new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample;

      defaultObject.default_int32 = -2147483648;
      defaultObject.default_sint32 = -2147483648;
      defaultObject.default_sfixed32 = 2147483647;
      defaultObject.default_uint32 = 0;
      defaultObject.default_fixed32 = 4294967295;
      defaultObject.default_int64 = -9223372036854775808n;
      defaultObject.default_sint64 = -9223372036854775808n;
      defaultObject.default_sfixed64 = 9223372036854775807n;
      defaultObject.default_uint64 = 0;
      defaultObject.default_fixed64 = 18446744073709551615n;

      defaultObject.default_float = 3.14;
      defaultObject.default_float_inf = 3.14;
      defaultObject.default_float_neg_inf = -3.14;
      defaultObject.default_float_nan = 3.14;
      defaultObject.default_double = 3.1415926;
      defaultObject.default_double_inf = 3.1415926;
      defaultObject.default_double_neg_inf = -3.1415926;
      defaultObject.default_double_nan = 3.1415926;

      defaultObject.default_bool_true = false;
      defaultObject.default_bool_false = true;

      defaultObject.default_string_empty = 'abc';
      defaultObject.default_string_text = 'abc';
      defaultObject.default_string_escape = 'abc';
      defaultObject.default_bytes_empty = new Uint8Array([123, 201]);
      defaultObject.default_bytes_ascii = new Uint8Array([123, 201]);
      defaultObject.default_bytes_hex = new Uint8Array([123, 201]);

      defaultObject.default_enum_explicit = BLUE;
      defaultObject.default_enum_implicit = MAGENTA;

      let inner = new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.Inner();
      inner.note = 'note';
      inner.value = 123;
      defaultObject.default_message = inner;

      buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
      res = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.decode(buffer)!;

      expect(res.default_int32).assertEqual(defaultObject.default_int32);
      expect(res.default_sint32).assertEqual(defaultObject.default_sint32);
      expect(res.default_sfixed32).assertEqual(defaultObject.default_sfixed32);
      expect(res.default_uint32).assertEqual(defaultObject.default_uint32);
      expect(res.default_fixed32).assertEqual(defaultObject.default_fixed32);
      expect(res.default_int64).assertEqual(defaultObject.default_int64);
      expect(res.default_sint64).assertEqual(defaultObject.default_sint64);
      expect(res.default_sfixed64).assertEqual(defaultObject.default_sfixed64);
      expect(res.default_uint64).assertEqual(defaultObject.default_uint64);
      expect(res.default_fixed64).assertEqual(defaultObject.default_fixed64);

      expect(IsFloatEqual(res.default_float!, defaultObject.default_float)).assertEqual(true);
      expect(IsFloatEqual(res.default_float_inf!, defaultObject.default_float_inf)).assertEqual(true);
      expect(IsFloatEqual(res.default_float_neg_inf!, defaultObject.default_float_neg_inf)).assertEqual(true);
      expect(IsFloatEqual(res.default_float_nan!, defaultObject.default_float_nan)).assertEqual(true);
      expect(IsDoubleEqual(res.default_double!, defaultObject.default_double)).assertEqual(true);
      expect(IsDoubleEqual(res.default_double_inf!, defaultObject.default_double_inf)).assertEqual(true);
      expect(IsDoubleEqual(res.default_double_neg_inf!, defaultObject.default_double_neg_inf)).assertEqual(true);
      expect(IsDoubleEqual(res.default_double_nan!, defaultObject.default_double_nan)).assertEqual(true);

      expect(res.default_bool_true).assertEqual(defaultObject.default_bool_true);
      expect(res.default_bool_false).assertEqual(defaultObject.default_bool_false);

      expect(res.default_string_empty).assertEqual(defaultObject.default_string_empty);
      expect(res.default_string_text).assertEqual(defaultObject.default_string_text);
      expect(res.default_string_escape).assertEqual(defaultObject.default_string_escape);
      expect(Uint8ArrayToString(res.default_bytes_empty!))
        .assertEqual(Uint8ArrayToString(defaultObject.default_bytes_empty!));
      expect(Uint8ArrayToString(res.default_bytes_ascii!))
        .assertEqual(Uint8ArrayToString(defaultObject.default_bytes_ascii!));
      expect(res.default_bytes_hex!.length).assertEqual(defaultObject.default_bytes_hex!.length);
      for (let i = 0; i < res.default_bytes_hex!.length; i++) {
        expect(res.default_bytes_hex![i]).assertEqual(defaultObject.default_bytes_hex![i]);
      }

      expect(res.default_enum_explicit).assertEqual(defaultObject.default_enum_explicit);
      expect(res.default_enum_implicit).assertEqual(defaultObject.default_enum_implicit);

      expect(res.default_message!.note).assertEqual(defaultObject.default_message.note);
      expect(res.default_message!.value).assertEqual(defaultObject.default_message.value);
    });

    it('NumberOrBigintOutOfRangeTest', 0, () => {
      let defaultObject: defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample =
        new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample;

      defaultObject.default_int32 = 2147483647 + 1;
      try {
        buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
        expect(1).assertEqual(0);
      } catch (e) {
        // TODO：补充真正的错误码
      }

      defaultObject = new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      defaultObject.default_uint32 = -2147483648 - 1;
      try {
        buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
        expect(1).assertEqual(0);
      } catch (e) {
        // TODO：补充真正的错误码
      }

      defaultObject = new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      defaultObject.default_uint32 = 4294967295 + 1;
      try {
        buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
        expect(1).assertEqual(0);
      } catch (e) {
        // TODO：补充真正的错误码
      }

      defaultObject = new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      defaultObject.default_uint32 = 0 - 1;
      try {
        buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
        expect(1).assertEqual(0);
      } catch (e) {
        // TODO：补充真正的错误码
      }

      defaultObject = new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      defaultObject.default_int64 = 9223372036854775807n + 1n;
      try {
        buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
        expect(1).assertEqual(0);
      } catch (e) {
        // TODO：补充真正的错误码
      }

      defaultObject = new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      defaultObject.default_int64 = -9223372036854775808n - 1n;
      try {
        buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
        expect(1).assertEqual(0);
      } catch (e) {
        // TODO：补充真正的错误码
      }

      defaultObject = new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      defaultObject.default_uint64 = 18446744073709551615n + 1n;
      try {
        buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
        expect(1).assertEqual(0);
      } catch (e) {
        // TODO：补充真正的错误码
      }

      defaultObject = new defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample();
      defaultObject.default_uint64 = 0n - 1n;
      try {
        buffer = defaultPatternAndNoSendable_default_test_pb2.DefaultValuesExample.encode(defaultObject)!;
        expect(1).assertEqual(0);
      } catch (e) {
        // TODO：补充真正的错误码
      }
    });
  });
}