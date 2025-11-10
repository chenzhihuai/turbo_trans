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
import { SourceReusableModel } from 'turbotransjsontest/ets/model/disablesourcereuse/SourceReusableModel';
import {
  CannotObjectReuse1,
  CannotObjectReuse2,
  CannotObjectReuse3,
  CannotObjectReuse4,
  CannotObjectReuse5,
  CannotObjectReuse6,
  CannotObjectReuse7,
  CanObjectReuse1,
  CanObjectReuse2
} from 'turbotransjsontest/ets/model/objectreuse/ObjectReuseModel';
import { Person } from 'turbotransjsontest/ets/model/Person';
import { SerializationError, SerializationErrorCodes } from '@hadss/turbo-trans-core';

export default function ObjectReuseTest() {
  describe('ObjectReuseTest', () => {
    const myTjson = json({ verifyEncodingType: false, disableObjectReuse: false });
    const person = createPerson();

    it('encodePerson_viaCanObjectReuse1_reused', 0, () => {
      const encoded = myTjson.toString(person, CanObjectReuse1);
      assertObjectReused(encoded);
    });

    it('encodePerson_viaCanObjectReuse2_reused', 0, () => {
      const encoded = myTjson.toString(person, CanObjectReuse2);
      assertObjectReused(encoded);
    });

    it('encodePerson_viaCannotObjectReuse1_notReused', 0, () => {
      const encoded = myTjson.toString(person, CannotObjectReuse1);
      assertNotObjectReused(encoded);
      expect(encoded).not().assertContain('"p0":'); // `p0` property is `undefined` type, thus omitted.
    });

    it('encodePerson_viaCannotObjectReuse2_notReused', 0, () => {
      const encoded = myTjson.toString(person, CannotObjectReuse2);
      assertNotObjectReused(encoded);
      expect(encoded).assertContain('"p0":null');
    });

    it('encodePerson_viaCannotObjectReuse3_notReused', 0, () => {
      try {
        const encoded = myTjson.toString(person, CannotObjectReuse3);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER);
        expect(e.message)
          .assertEqual('Cannot serialize `undefined` type value via any member of union type `(boolean | string)`.');
      }
    });

    it('encodePerson_viaCannotObjectReuse4_notReused', 0, () => {
      const encoded = myTjson.toString(person, CannotObjectReuse4);
      assertNotObjectReused(encoded);
      expect(encoded).not().assertContain('"p0":'); // `p0` property is @Transient decorated, thus omitted.
    });

    it('encodePerson_viaCannotObjectReuse5_notReused', 0, () => {
      const encoded = myTjson.toString(person, CannotObjectReuse5);
      assertNotObjectReused(encoded);
      expect(encoded).not().assertContain('"p0":'); // `p0` property is renamed to `alias`.
      // Although the `p0` property has an `undefined` value, it is encoded via `boolean` type and thus retained.
      expect(encoded).assertContain('"alias":null');
    });

    it('encodePerson_viaCannotObjectReuse6_notReused', 0, () => {
      const encoded = myTjson.toString(person, CannotObjectReuse6);
      assertNotObjectReused(encoded);
      // The `p0` property has an `undefined` value and is encoded via `BooleanSerializer`.
      // Since `Encoder.encodeSerializableElement` includes logic to ignore `undefined` types,
      // this property is finally omitted.
      expect(encoded).not().assertContain('"p0":');
    });

    it('encodePerson_viaCannotObjectReuse7_notReused', 0, () => {
      const encoded = myTjson.toString(person, CannotObjectReuse7);
      assertNotObjectReused(encoded);
      expect(encoded).assertContain('"p0":null');
    });

  });
}

function createPerson(): Person {
  return new Person(false, 25, 'My Name', 1_000_000n);
}

function assertObjectReused(encoded: string): void {
  expect(encoded).assertContain('"gender":false');
  expect(encoded).assertContain('"age":25');
  expect(encoded).assertContain('"name":"My Name"');
  expect(encoded).assertContain('"money":1000000');
}

function assertNotObjectReused(encoded: string): void {
  expect(encoded).not().assertContain('"gender":false');
  expect(encoded).not().assertContain('"age":25');
  expect(encoded).not().assertContain('"name":"My Name"');
  expect(encoded).not().assertContain('"money":1000000');
}