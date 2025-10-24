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

import {
  SerializationError, SerializationErrorCodes, serializersModule
} from '@hadss/turbo-trans-core';
import { json } from '@hadss/turbo-trans-json';
import { describe, expect, it } from '@ohos/hypium';
import { Person } from 'turbotransjsontest/ets/model/Person';
import { Child } from 'turbotransjsontest/ets/model/polymorphic/Child';
import {
  ChildWithAdditionalGenericParameter
} from 'turbotransjsontest/ets/model/polymorphic/ChildWithAdditionalGenericParameter';
import { Grandchild } from 'turbotransjsontest/ets/model/polymorphic/Grandchild';
import {
  GrandchildThatRemovedGenericParameter
} from 'turbotransjsontest/ets/model/polymorphic/GrandchildThatRemovedGenericParameter';
import { Root } from 'turbotransjsontest/ets/model/polymorphic/Root';

export default function PolymorphicSerializationTest() {
  describe('PolymorphicSerializationTest', () => {
    const tjson = json({
      verifyDecodingType: true,
      serializersModule: serializersModule(builder => {
        builder.polymorphic<Root, Child>(Root, Child);
        builder.polymorphic<Root, ChildWithAdditionalGenericParameter<ESObject>>(
          Root, ChildWithAdditionalGenericParameter);
        builder.polymorphic<Child, Grandchild>(Child, Grandchild);
        builder.polymorphic<ChildWithAdditionalGenericParameter<ESObject>, GrandchildThatRemovedGenericParameter>(
          ChildWithAdditionalGenericParameter, GrandchildThatRemovedGenericParameter);
      })
    });
    const root = new Root(true);
    const child = new Child(true, 40);
    const person = new Person(true, 22, 'He Jiyuan', 1_000_000n);
    const childWithAdditionalGenericParameter = new ChildWithAdditionalGenericParameter<Person>(false, person);
    const grandchild = new Grandchild(true, 20, 'Wow!');
    const grandchildThatRemoveGenericParameter = new GrandchildThatRemovedGenericParameter(false, person, 3_000_000n);

    const personJson = '{"gender":true,"age":22,"name":"He Jiyuan","money":1000000}';

    it('codecRoot_viaRoot', 0, () => {
      const encoded = tjson.encodeToString<Root>(root, Root);
      expect(encoded).assertContain('"rootProperty":true');
      expect(encoded)
        .assertContain('"polymorphic_type":"turbotransjsontest/ets/model/polymorphic/Root.ets/Root.class"');

      const decoded = tjson.decodeFromString<Root>(encoded, Root);
      expect(decoded.constructor === Root).assertEqual(true);
      expect(decoded.rootProperty).assertEqual(true);
    });

    it('codecChild_viaRoot', 0, () => {
      const encoded = tjson.encodeToString<Root>(child, Root);
      expect(encoded).assertContain('"rootProperty":true');
      expect(encoded).assertContain('"childProperty":40');
      expect(encoded)
        .assertContain('"polymorphic_type":"turbotransjsontest/ets/model/polymorphic/Child.ets/Child.class"');

      const decoded = tjson.decodeFromString<Root>(encoded, Root);
      expect(decoded.constructor === Child).assertEqual(true);
      const c = decoded as Child;
      expect(c.rootProperty).assertEqual(true);
      expect(c.childProperty).assertEqual(40);
    });

    it('codecChildWithAdditionalGenericParameter_viaRoot_throwTypeInfoIncompleteError', 0, () => {
      try {
        const encoded = tjson.encodeToString<Root>(childWithAdditionalGenericParameter, Root);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT);
        expect(e.message).assertContain('requires 1 serializer parameter(s) but got 0');
      }
    });

    it('codecGrandchild_viaRoot', 0, () => {
      const encoded = tjson.encodeToString<Root>(grandchild, Root);
      expect(encoded).assertContain('"rootProperty":true');
      expect(encoded).assertContain('"childProperty":20');
      expect(encoded).assertContain('"grandchildProperty":"Wow!"');
      expect(encoded)
        .assertContain('"polymorphic_type":"turbotransjsontest/ets/model/polymorphic/Grandchild.ets/Grandchild.class"');

      const decoded = tjson.decodeFromString<Root>(encoded, Root);
      expect(decoded.constructor === Grandchild).assertEqual(true);
      const g = decoded as Grandchild;
      expect(g.rootProperty).assertEqual(true);
      expect(g.childProperty).assertEqual(20);
      expect(g.grandchildProperty).assertEqual('Wow!');
    });

    it('codecGrandchildThatRemovedGenericParameter_viaRoot', 0, () => {
      const encoded = tjson.encodeToString<Root>(grandchildThatRemoveGenericParameter, Root);
      expect(encoded).assertContain('"rootProperty":false');
      expect(encoded).assertContain(`"childWithAdditionalGenericParameterProperty":${personJson}`);
      expect(encoded).assertContain('"grandChildThatRemovedGenericParameterProperty":3000000');
      expect(encoded)
        .assertContain('"polymorphic_type":"turbotransjsontest/ets/model/polymorphic/GrandchildThatRemovedGenericParameter.ets/GrandchildThatRemovedGenericParameter.class"');

      const decoded = tjson.decodeFromString<Root>(encoded, Root);
      expect(decoded.constructor === GrandchildThatRemovedGenericParameter).assertEqual(true);
      const g = decoded as GrandchildThatRemovedGenericParameter;
      expect(g.rootProperty).assertEqual(false);
      expect(g.childWithAdditionalGenericParameterProperty.gender).assertEqual(true);
      expect(g.childWithAdditionalGenericParameterProperty.age).assertEqual(22);
      expect(g.childWithAdditionalGenericParameterProperty.name).assertEqual('He Jiyuan');
      expect(g.childWithAdditionalGenericParameterProperty.money).assertEqual(1_000_000n);
      expect(g.grandChildThatRemovedGenericParameterProperty).assertEqual(3_000_000n);
    });

    it('codecGrandchild_viaChild', 0, () => {
      const encoded = tjson.encodeToString<Child>(grandchild, Child);
      expect(encoded).assertContain('"rootProperty":true');
      expect(encoded).assertContain('"childProperty":20');
      expect(encoded).assertContain('"grandchildProperty":"Wow!"');
      expect(encoded)
        .assertContain('"polymorphic_type":"turbotransjsontest/ets/model/polymorphic/Grandchild.ets/Grandchild.class"');

      const decoded = tjson.decodeFromString<Child>(encoded, Child);
      expect(decoded.constructor === Grandchild).assertEqual(true);
      const g = decoded as Grandchild;
      expect(g.rootProperty).assertEqual(true);
      expect(g.childProperty).assertEqual(20);
      expect(g.grandchildProperty).assertEqual('Wow!');
    });

    it('codecGrandchild_viaGrandchild', 0, () => {
      const encoded = tjson.encodeToString<Grandchild>(grandchild, Grandchild);
      expect(encoded).assertContain('"rootProperty":true');
      expect(encoded).assertContain('"childProperty":20');
      expect(encoded).assertContain('"grandchildProperty":"Wow!"');
      expect(encoded).not().assertContain('"polymorphic_type":');

      const decoded = tjson.decodeFromString<Grandchild>(encoded, Grandchild);
      expect(decoded.constructor === Grandchild).assertEqual(true);
      expect(decoded.rootProperty).assertEqual(true);
      expect(decoded.childProperty).assertEqual(20);
      expect(decoded.grandchildProperty).assertEqual('Wow!');
    });

    it('decodeRoot_viaRootButMissingTypeMark_throwTypeMarkMissingError', 0, () => {
      try {
        const decoded = tjson.decodeFromString<Root>('{"rootProperty":true}', Root);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.POLYMORPHIC_TYPE_MARK_MISSING);
      }
    });

    it('decodeRoot_viaRootButHasInvalidTypeMark_throwInvalidTypeMarkError', 0, () => {
      try {
        const decoded =
          tjson.decodeFromString<Root>('{"polymorphic_type":"invalid type mark","rootProperty":true}', Root);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.INVALID_POLYMORPHIC_TYPE_MARK);
      }
    });

  });
}