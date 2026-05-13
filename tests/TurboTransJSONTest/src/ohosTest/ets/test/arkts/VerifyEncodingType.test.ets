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
import { json } from '@hadss/turbo-trans-json';
import { SerializationError, SerializationErrorCodes, TypeKey } from '@hadss/turbo-trans-core';
import { NumberPropertyOwner } from 'turbotransjsontest/ets/model/primitiveproperty/NumberPropertyOwner';
import { UndefinedPropertyOwner } from 'turbotransjsontest/ets/model/primitiveproperty/UndefinedPropertyOwner';
import { NullPropertyOwner } from 'turbotransjsontest/ets/model/primitiveproperty/NullPropertyOwner';
import { StringPropertyOwner } from 'turbotransjsontest/ets/model/primitiveproperty/StringPropertyOwner';

export default function VerifyEncodingTypeTest() {
  describe('VerifyEncodingTypeTest', () => {
    const verifyOff = json({ verifyEncodingType: false, explicitNulls: false });
    const verifyOn = json({ verifyEncodingType: true, explicitNulls: false });
    const verifyOffAndExplictNulls = json({ verifyEncodingType: false, explicitNulls: true });
    const verifyOnAndExplictNulls = json({ verifyEncodingType: true, explicitNulls: true });
    const objectValue = new Object();
    const functionValue = justAFunction;
    const numberPropertyOwner = new NumberPropertyOwner(666.6);

    it('encodingViaUndefined', 0, () => {
      const encodedOff1 = verifyOff.toString(undefined, 'undefined');
      expect(encodedOff1).assertEqual('null');
      const encodedOn1 = verifyOn.toString(undefined, 'undefined');
      expect(encodedOn1).assertEqual('null');

      const encodedOff2 = verifyOff.toString(null, 'undefined');
      expect(encodedOff2).assertEqual('null');
      try {
        const encodedOn2 = verifyOn.toString(null, 'undefined');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `undefined`, but got `null` instead during serialization.');
      }

      const encodedOff3 = verifyOff.toString(true, 'undefined');
      expect(encodedOff3).assertEqual('true');
      try {
        const encodedOn3 = verifyOn.toString(true, 'undefined');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `undefined`, but got `boolean` instead during serialization.');
      }

      const encodedOff4 = verifyOff.toString(666.6, 'undefined');
      expect(encodedOff4).assertEqual('666.6');
      try {
        const encodedOn4 = verifyOn.toString(666.6, 'undefined');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `undefined`, but got `number` instead during serialization.');
      }

      const encodedOff5 = verifyOff.toString('666.6', 'undefined');
      expect(encodedOff5).assertEqual('"666.6"');
      try {
        const encodedOn5 = verifyOn.toString('666.6', 'undefined');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `undefined`, but got `string` instead during serialization.');
      }

      const encodedOff6 = verifyOff.toString(888n, 'undefined');
      expect(encodedOff6).assertEqual('888');
      try {
        const encodedOn6 = verifyOn.toString(888n, 'undefined');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `undefined`, but got `bigint` instead during serialization.');
      }

      const encodedOff7 = verifyOff.toString(objectValue, 'undefined');
      expect(encodedOff7).assertEqual('{}');
      try {
        const encodedOn7 = verifyOn.toString(objectValue, 'undefined');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `undefined`, but got `object` instead during serialization.');
      }

      const encodedOff8 = verifyOff.toString(functionValue, 'undefined');
      expect(encodedOff8).assertEqual('null'); // This is confusing, a `function` type value will turn into `'null'`.
      try {
        const encodedOn8 = verifyOn.toString(functionValue, 'undefined');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `undefined`, but got `function` instead during serialization.');
      }

      // Property defined as `undefined` here is omitted.
      const encodedOff100 = verifyOff.toString(numberPropertyOwner, UndefinedPropertyOwner);
      expect(encodedOff100).assertEqual('{}');
      try {
        const encodedOn100 = verifyOn.toString(numberPropertyOwner, UndefinedPropertyOwner);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `undefined`, but got `number` instead during serialization.');
      }

    });

    it('encodingViaNull', 0, () => {
      const encodedOff1 = verifyOff.toString(undefined, 'null');
      expect(encodedOff1).assertEqual('null');
      try {
        const encodedOn1 = verifyOn.toString(undefined, 'null');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `null`, but got `undefined` instead during serialization.');
      }

      const encodedOff2 = verifyOff.toString(null, 'null');
      expect(encodedOff2).assertEqual('null');
      const encodedOn2 = verifyOn.toString(null, 'null');
      expect(encodedOn2).assertEqual('null');

      const encodedOff3 = verifyOff.toString(true, 'null');
      expect(encodedOff3).assertEqual('true');
      try {
        const encodedOn3 = verifyOn.toString(true, 'null');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `null`, but got `boolean` instead during serialization.');
      }

      const encodedOff4 = verifyOff.toString(666.6, 'null');
      expect(encodedOff4).assertEqual('666.6');
      try {
        const encodedOn4 = verifyOn.toString(666.6, 'null');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `null`, but got `number` instead during serialization.');
      }

      const encodedOff5 = verifyOff.toString('666.6', 'null');
      expect(encodedOff5).assertEqual('"666.6"');
      try {
        const encodedOn5 = verifyOn.toString('666.6', 'null');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `null`, but got `string` instead during serialization.');
      }

      const encodedOff6 = verifyOff.toString(888n, 'null');
      expect(encodedOff6).assertEqual('888');
      try {
        const encodedOn6 = verifyOn.toString(888n, 'null');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `null`, but got `bigint` instead during serialization.');
      }

      const encodedOff7 = verifyOff.toString(objectValue, 'null');
      expect(encodedOff7).assertEqual('{}');
      try {
        const encodedOn7 = verifyOn.toString(objectValue, 'null');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `null`, but got `object` instead during serialization.');
      }

      const encodedOff8 = verifyOff.toString(functionValue, 'null');
      expect(encodedOff8).assertEqual('null'); // This is confusing, a `function` type value will turn into `'null'`.
      try {
        const encodedOn8 = verifyOn.toString(functionValue, 'null');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `null`, but got `function` instead during serialization.');
      }

      const encodedOff100 = verifyOff.toString(numberPropertyOwner, NullPropertyOwner);
      expect(encodedOff100).assertEqual('{}');
      try {
        const encodedOn100 = verifyOn.toString(numberPropertyOwner, NullPropertyOwner);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `null`, but got `number` instead during serialization.');
      }

      const encodedOff101 = verifyOffAndExplictNulls.toString(numberPropertyOwner, NullPropertyOwner);
      expect(encodedOff101).assertEqual('{"p0":666.6}');
      try {
        const encodedOn101 = verifyOnAndExplictNulls.toString(numberPropertyOwner, NullPropertyOwner);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `null`, but got `number` instead during serialization.');
      }

    });

    it('encodingViaBoolean', 0, () => {
      const encodedOff1 = verifyOff.toString(undefined, 'boolean');
      expect(encodedOff1).assertEqual('null');
      try {
        const encodedOn1 = verifyOn.toString(undefined, 'boolean');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `boolean`, but got `undefined` instead during serialization.');
      }

      const encodedOff2 = verifyOff.toString(null, 'boolean');
      expect(encodedOff2).assertEqual('null');
      try {
        const encodedOn2 = verifyOn.toString(null, 'boolean');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `boolean`, but got `null` instead during serialization.');
      }

      const encodedOff3 = verifyOff.toString(true, 'boolean');
      expect(encodedOff3).assertEqual('true');
      const encodedOn3 = verifyOn.toString(true, 'boolean');
      expect(encodedOn3).assertEqual('true');

      const encodedOff4 = verifyOff.toString(666.6, 'boolean');
      expect(encodedOff4).assertEqual('666.6');
      try {
        const encodedOn4 = verifyOn.toString(666.6, 'boolean');
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `boolean`, but got `number` instead during serialization.');
      }

      const encodedOff5 = verifyOff.toString('666.6', 'boolean');
      expect(encodedOff5).assertEqual('"666.6"');
      try {
        const encodedOn5 = verifyOn.toString('666.6', 'boolean');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `boolean`, but got `string` instead during serialization.');
      }

      const encodedOff6 = verifyOff.toString(888n, 'boolean');
      expect(encodedOff6).assertEqual('888');
      try {
        const encodedOn6 = verifyOn.toString(888n, 'boolean');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `boolean`, but got `bigint` instead during serialization.');
      }

      const encodedOff7 = verifyOff.toString(objectValue, 'boolean');
      expect(encodedOff7).assertEqual('{}');
      try {
        const encodedOn7 = verifyOn.toString(objectValue, 'boolean');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `boolean`, but got `object` instead during serialization.');
      }

      const encodedOff8 = verifyOff.toString(functionValue, 'boolean');
      expect(encodedOff8).assertEqual('null'); // This is confusing, a `function` type value will turn into `'null'`.
      try {
        const encodedOn8 = verifyOn.toString(functionValue, 'boolean');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `boolean`, but got `function` instead during serialization.');
      }
    });

    it('encodingViaNumber', 0, () => {
      const encodedOff1 = verifyOff.toString(undefined, 'number');
      expect(encodedOff1).assertEqual('null');
      try {
        const encodedOn1 = verifyOn.toString(undefined, 'number');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `number`, but got `undefined` instead during serialization.');
      }

      const encodedOff2 = verifyOff.toString(null, 'number');
      expect(encodedOff2).assertEqual('null');
      try {
        const encodedOn2 = verifyOn.toString(null, 'number');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `number`, but got `null` instead during serialization.');
      }

      const encodedOff3 = verifyOff.toString(true, 'number');
      expect(encodedOff3).assertEqual('true');
      try {
        const encodedOn3 = verifyOn.toString(true, 'number');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `number`, but got `boolean` instead during serialization.');
      }

      const encodedOff4 = verifyOff.toString(666.6, 'number');
      expect(encodedOff4).assertEqual('666.6');
      const encodedOn4 = verifyOn.toString(666.6, 'number');
      expect(encodedOn4).assertEqual('666.6');

      const encodedOff5 = verifyOff.toString('666.6', 'number');
      expect(encodedOff5).assertEqual('"666.6"');
      try {
        const encodedOn5 = verifyOn.toString('666.6', 'number');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `number`, but got `string` instead during serialization.');
      }

      const encodedOff6 = verifyOff.toString(888n, 'number');
      expect(encodedOff6).assertEqual('888');
      try {
        const encodedOn6 = verifyOn.toString(888n, 'number');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `number`, but got `bigint` instead during serialization.');
      }

      const encodedOff7 = verifyOff.toString(objectValue, 'number');
      expect(encodedOff7).assertEqual('{}');
      try {
        const encodedOn7 = verifyOn.toString(objectValue, 'number');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `number`, but got `object` instead during serialization.');
      }

      const encodedOff8 = verifyOff.toString(functionValue, 'number');
      expect(encodedOff8).assertEqual('null'); // This is confusing, a `function` type value will turn into `'null'`.
      try {
        const encodedOn8 = verifyOn.toString(functionValue, 'number');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `number`, but got `function` instead during serialization.');
      }
    });

    it('encodingViaString', 0, () => {
      const encodedOff1 = verifyOff.toString(undefined, 'string');
      expect(encodedOff1).assertEqual('null');
      try {
        const encodedOn1 = verifyOn.toString(undefined, 'string');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `string`, but got `undefined` instead during serialization.');
      }

      const encodedOff2 = verifyOff.toString(null, 'string');
      expect(encodedOff2).assertEqual('null');
      try {
        const encodedOn2 = verifyOn.toString(null, 'string');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `string`, but got `null` instead during serialization.');
      }

      const encodedOff3 = verifyOff.toString(true, 'string');
      expect(encodedOff3).assertEqual('true');
      try {
        const encodedOn3 = verifyOn.toString(true, 'string');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `string`, but got `boolean` instead during serialization.');
      }

      const encodedOff4 = verifyOff.toString(666.6, 'string');
      expect(encodedOff4).assertEqual('666.6');
      try {
        const encodedOn4 = verifyOn.toString(666.6, 'string');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `string`, but got `number` instead during serialization.');
      }

      const encodedOff5 = verifyOff.toString('666.6', 'string');
      expect(encodedOff5).assertEqual('"666.6"');
      const encodedOn5 = verifyOn.toString('666.6', 'string');
      expect(encodedOn5).assertEqual('"666.6"');

      const encodedOff6 = verifyOff.toString(888n, 'string');
      expect(encodedOff6).assertEqual('888');
      try {
        const encodedOn6 = verifyOn.toString(888n, 'string');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `string`, but got `bigint` instead during serialization.');
      }

      const encodedOff7 = verifyOff.toString(objectValue, 'string');
      expect(encodedOff7).assertEqual('{}');
      try {
        const encodedOn7 = verifyOn.toString(objectValue, 'string');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `string`, but got `object` instead during serialization.');
      }

      const encodedOff8 = verifyOff.toString(functionValue, 'string');
      expect(encodedOff8).assertEqual('null'); // This is confusing, a `function` type value will turn into `'null'`.
      try {
        const encodedOn8 = verifyOn.toString(functionValue, 'string');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `string`, but got `function` instead during serialization.');
      }
    });

    it('encodingViaBigint', 0, () => {
      const encodedOff1 = verifyOff.toString(undefined, 'bigint');
      expect(encodedOff1).assertEqual('null');
      try {
        const encodedOn1 = verifyOn.toString(undefined, 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `bigint`, but got `undefined` instead during serialization.');
      }

      const encodedOff2 = verifyOff.toString(null, 'bigint');
      expect(encodedOff2).assertEqual('null');
      try {
        const encodedOn2 = verifyOn.toString(null, 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `bigint`, but got `null` instead during serialization.');
      }

      const encodedOff3 = verifyOff.toString(true, 'bigint');
      expect(encodedOff3).assertEqual('true');
      try {
        const encodedOn3 = verifyOn.toString(true, 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `bigint`, but got `boolean` instead during serialization.');
      }

      const encodedOff4 = verifyOff.toString(666.6, 'bigint');
      expect(encodedOff4).assertEqual('666.6');
      try {
        const encodedOn4 = verifyOn.toString(666.6, 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `bigint`, but got `number` instead during serialization.');
      }

      const encodedOff5 = verifyOff.toString('666.6', 'bigint');
      expect(encodedOff5).assertEqual('"666.6"');
      try {
        const encodedOn5 = verifyOn.toString('666.6', 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `bigint`, but got `string` instead during serialization.');
      }

      const encodedOff6 = verifyOff.toString(888n, 'bigint');
      expect(encodedOff6).assertEqual('888');
      const encodedOn6 = verifyOn.toString(888n, 'bigint');
      expect(encodedOn6).assertEqual('888');

      const encodedOff7 = verifyOff.toString(objectValue, 'bigint');
      expect(encodedOff7).assertEqual('{}');
      try {
        const encodedOn7 = verifyOn.toString(objectValue, 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `bigint`, but got `object` instead during serialization.');
      }

      const encodedOff8 = verifyOff.toString(functionValue, 'bigint');
      expect(encodedOff8).assertEqual('null'); // This is confusing, a `function` type value will turn into `'null'`.
      try {
        const encodedOn8 = verifyOn.toString(functionValue, 'bigint');
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `bigint`, but got `function` instead during serialization.');
      }
    });

    it('encodingViaArray', 0, () => {
      try {
        const encodedOff1 = verifyOff.toString(undefined, { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot read property length of undefined');
      }
      try {
        const encodedOn1 = verifyOn.toString(undefined, { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Array`, but got `undefined` instead during serialization.');
      }

      try {
        const encodedOff2 = verifyOff.toString(null, { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot read property length of null');
      }
      try {
        const encodedOn2 = verifyOn.toString(null, { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Array`, but got `null` instead during serialization.');
      }

      const encodedOff3 = verifyOff.toString(true, { classKey: 'Array', genericTypes: ['string'] });
      expect(encodedOff3).assertEqual('[null]');
      try {
        const encodedOn3 = verifyOn.toString(true, { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Array`, but got `boolean` instead during serialization.');
      }

      const encodedOff4 = verifyOff.toString(666.6, { classKey: 'Array', genericTypes: ['string'] });
      expect(encodedOff4).assertEqual('[null]');
      try {
        const encodedOn4 = verifyOn.toString(666.6, { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Array`, but got `number` instead during serialization.');
      }

      const encodedOff5 = verifyOff.toString('666.6', { classKey: 'Array', genericTypes: ['string'] });
      expect(encodedOff5).assertEqual('["6","6","6",".","6"]');
      try {
        const encodedOn5 = verifyOn.toString('666.6', { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Array`, but got `string` instead during serialization.');
      }

      const encodedOff6 = verifyOff.toString(888n, { classKey: 'Array', genericTypes: ['string'] });
      expect(encodedOff6).assertEqual('[null]');
      try {
        const encodedOn6 = verifyOn.toString(888n, { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Array`, but got `bigint` instead during serialization.');
      }

      const encodedOff7 = verifyOff.toString(objectValue, { classKey: 'Array', genericTypes: ['string'] });
      expect(encodedOff7).assertEqual('[null]');
      try {
        const encodedOn7 = verifyOn.toString(objectValue, { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Array`, but got `object` instead during serialization.');
      }

      const encodedOff8 = verifyOff.toString(functionValue, { classKey: 'Array', genericTypes: ['string'] });
      expect(encodedOff8).assertEqual('[]');
      try {
        const encodedOn8 = verifyOn.toString(functionValue, { classKey: 'Array', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Array`, but got `function` instead during serialization.');
      }

      const encodedOff100 = verifyOff.toString([], { classKey: 'Array', genericTypes: ['string'] });
      expect(encodedOff100).assertEqual('[]');
      const encodedOn100 = verifyOn.toString([], { classKey: 'Array', genericTypes: ['string'] });
      expect(encodedOn100).assertEqual('[]');
    });

    it('encodingViaTuple', 0, () => {
      try {
        const encodedOff1 = verifyOff.toString(undefined, { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot read property length of undefined');
      }
      try {
        const encodedOn1 = verifyOn.toString(undefined, { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Tuple`, but got `undefined` instead during serialization.');
      }

      try {
        const encodedOff2 = verifyOff.toString(null, { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot read property length of null');
      }
      try {
        const encodedOn2 = verifyOn.toString(null, { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Tuple`, but got `null` instead during serialization.');
      }

      const encodedOff3 = verifyOff.toString(true, { classKey: 'Tuple', genericTypes: ['string'] });
      expect(encodedOff3).assertEqual('[null]');
      try {
        const encodedOn3 = verifyOn.toString(true, { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Tuple`, but got `boolean` instead during serialization.');
      }

      const encodedOff4 = verifyOff.toString(666.6, { classKey: 'Tuple', genericTypes: ['string'] });
      expect(encodedOff4).assertEqual('[null]');
      try {
        const encodedOn4 = verifyOn.toString(666.6, { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Tuple`, but got `number` instead during serialization.');
      }

      try {
        const encodedOff5 = verifyOff.toString('666.6', { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH);
        expect(e.message)
          .assertEqual('Tuple data of type `[`string`]` to be serialized contains 5 elements, but its serializer only has 1 element serializers (insufficient for encoding).');
      }
      try {
        const encodedOn5 = verifyOn.toString('666.6', { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Tuple`, but got `string` instead during serialization.');
      }

      const encodedOff6 = verifyOff.toString(888n, { classKey: 'Tuple', genericTypes: ['string'] });
      expect(encodedOff6).assertEqual('[null]');
      try {
        const encodedOn6 = verifyOn.toString(888n, { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Tuple`, but got `bigint` instead during serialization.');
      }

      const encodedOff7 = verifyOff.toString(objectValue, { classKey: 'Tuple', genericTypes: ['string'] });
      expect(encodedOff7).assertEqual('[null]');
      try {
        const encodedOn7 = verifyOn.toString(objectValue, { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Tuple`, but got `object` instead during serialization.');
      }

      const encodedOff8 = verifyOff.toString(functionValue, { classKey: 'Tuple', genericTypes: ['string'] });
      expect(encodedOff8).assertEqual('[]');
      try {
        const encodedOn8 = verifyOn.toString(functionValue, { classKey: 'Tuple', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Tuple`, but got `function` instead during serialization.');
      }

      const encodedOff100 = verifyOff.toString([], { classKey: 'Tuple', genericTypes: ['string'] });
      expect(encodedOff100).assertEqual('[]');
      const encodedOn100 = verifyOn.toString([], { classKey: 'Tuple', genericTypes: ['string'] });
      expect(encodedOn100).assertEqual('[]');
    });

    it('encodingViaSet', 0, () => {
      try {
        const encodedOff1 = verifyOff.toString(undefined, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot read property size of undefined');
      }
      try {
        const encodedOn1 = verifyOn.toString(undefined, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Set`, but got `undefined` instead during serialization.');
      }

      try {
        const encodedOff2 = verifyOff.toString(null, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot read property size of null');
      }
      try {
        const encodedOn2 = verifyOn.toString(null, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Set`, but got `null` instead during serialization.');
      }

      try {
        const encodedOff3 = verifyOff.toString(true, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn3 = verifyOn.toString(true, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Set`, but got `boolean` instead during serialization.');
      }

      try {
        const encodedOff4 = verifyOff.toString(666.6, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn4 = verifyOn.toString(666.6, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Set`, but got `number` instead during serialization.');
      }

      const encodedOff5 = verifyOff.toString('666.6', { classKey: 'Set', genericTypes: ['string'] });
      expect(encodedOff5).assertEqual('["6","6","6",".","6"]');
      try {
        const encodedOn5 = verifyOn.toString('666.6', { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Set`, but got `string` instead during serialization.');
      }

      try {
        const encodedOff6 = verifyOff.toString(888n, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn6 = verifyOn.toString(888n, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Set`, but got `bigint` instead during serialization.');
      }

      try {
        const encodedOff7 = verifyOff.toString(objectValue, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn7 = verifyOn.toString(objectValue, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Set`, but got `object` instead during serialization.');
      }

      try {
        const encodedOff8 = verifyOff.toString(functionValue, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn8 = verifyOn.toString(functionValue, { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Set`, but got `function` instead during serialization.');
      }

      const encodedOff100 = verifyOff.toString([], { classKey: 'Set', genericTypes: ['string'] });
      expect(encodedOff100).assertEqual('[null]');
      try {
        const encodedOn100 = verifyOn.toString([], { classKey: 'Set', genericTypes: ['string'] });
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Set`, but got `object` instead during serialization.');
      }
    });

    it('encodingViaMap', 0, () => {
      const mapTypeKey: TypeKey = { classKey: 'Map', genericTypes: ['string', 'string'] };
      try {
        const encodedOff1 = verifyOff.toString(undefined, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot read property Symbol(Symbol.iterator) of undefined');
      }
      try {
        const encodedOn1 = verifyOn.toString(undefined, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Map`, but got `undefined` instead during serialization.');
      }

      try {
        const encodedOff2 = verifyOff.toString(null, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot read property Symbol(Symbol.iterator) of null');
      }
      try {
        const encodedOn2 = verifyOn.toString(null, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Map`, but got `null` instead during serialization.');
      }

      try {
        const encodedOff3 = verifyOff.toString(true, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn3 = verifyOn.toString(true, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Map`, but got `boolean` instead during serialization.');
      }

      try {
        const encodedOff4 = verifyOff.toString(666.6, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn4 = verifyOn.toString(666.6, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Map`, but got `number` instead during serialization.');
      }

      const encodedOff5 = verifyOff.toString('666.6', mapTypeKey);
      expect(encodedOff5).assertEqual('{"6":null,".":null}');
      try {
        const encodedOn5 = verifyOn.toString('666.6', mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Map`, but got `string` instead during serialization.');
      }

      try {
        const encodedOff6 = verifyOff.toString(888n, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn6 = verifyOn.toString(888n, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Map`, but got `bigint` instead during serialization.');
      }

      try {
        const encodedOff7 = verifyOff.toString(objectValue, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn7 = verifyOn.toString(objectValue, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Map`, but got `object` instead during serialization.');
      }

      try {
        const encodedOff8 = verifyOff.toString(functionValue, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('obj is not Callable');
      }
      try {
        const encodedOn8 = verifyOn.toString(functionValue, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Map`, but got `function` instead during serialization.');
      }

      const encodedOff100 = verifyOff.toString([], mapTypeKey);
      expect(encodedOff100).assertEqual('{}');
      try {
        const encodedOn100 = verifyOn.toString([], mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Map`, but got `object` instead during serialization.');
      }
    });

    it('encodingViaRecord', 0, () => {
      const mapTypeKey: TypeKey = { classKey: 'Record', genericTypes: ['string', 'string'] };
      try {
        const encodedOff1 = verifyOff.toString(undefined, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot convert a UNDEFINED value to a JSObject');
      }
      try {
        const encodedOn1 = verifyOn.toString(undefined, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Record`, but got `undefined` instead during serialization.');
      }

      try {
        const encodedOff2 = verifyOff.toString(null, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof Error).assertEqual(true);
        expect(e.message).assertEqual('Cannot convert a NULL value to a JSObject');
      }
      try {
        const encodedOn2 = verifyOn.toString(null, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Record`, but got `null` instead during serialization.');
      }

      const encodedOff3 = verifyOff.toString(true, mapTypeKey);
      expect(encodedOff3).assertEqual('{}');
      try {
        const encodedOn3 = verifyOn.toString(true, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Record`, but got `boolean` instead during serialization.');
      }

      const encodedOff4 = verifyOff.toString(666.6, mapTypeKey);
      expect(encodedOff4).assertEqual('{}');
      try {
        const encodedOn4 = verifyOn.toString(666.6, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Record`, but got `number` instead during serialization.');
      }

      const encodedOff5 = verifyOff.toString('666.6', mapTypeKey);
      expect(encodedOff5).assertEqual('{"0":"6","1":"6","2":"6","3":".","4":"6"}');
      try {
        const encodedOn5 = verifyOn.toString('666.6', mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Record`, but got `string` instead during serialization.');
      }

      const encodedOff6 = verifyOff.toString(888n, mapTypeKey);
      expect(encodedOff6).assertEqual('{}');
      try {
        const encodedOn6 = verifyOn.toString(888n, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Record`, but got `bigint` instead during serialization.');
      }

      const encodedOff7 = verifyOff.toString(objectValue, mapTypeKey);
      expect(encodedOff7).assertEqual('{}');
      const encodedOn7 = verifyOn.toString(objectValue, mapTypeKey);
      expect(encodedOn7).assertEqual('{}');

      const encodedOff8 = verifyOff.toString(functionValue, mapTypeKey);
      expect(encodedOff8).assertEqual('{}');
      try {
        const encodedOn8 = verifyOn.toString(functionValue, mapTypeKey);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `Record`, but got `function` instead during serialization.');
      }

      const encodedOff100 = verifyOff.toString([], mapTypeKey);
      expect(encodedOff100).assertEqual('{}');
      const encodedOn100 = verifyOn.toString([], mapTypeKey);
      expect(encodedOn100).assertEqual('{}');
    });

    it('encodingViaIncorrectPropertyOwnerModel', 0, () => {
      const model = new UndefinedPropertyOwner(undefined);

      const encodedOff1 = verifyOff.toString(model, StringPropertyOwner);
      expect(encodedOff1).assertEqual('{"p0":null}');

      try {
        const encodedOn1 = verifyOn.toString(model, StringPropertyOwner);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.ENCODE_TYPE_MISMATCH);
        expect(e.message).assertEqual('Expect `string`, but got `undefined` instead during serialization.');
      }
    });

  });
}

function justAFunction(): void {
  // no-op.
}