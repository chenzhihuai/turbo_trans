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
import {
  NotReferencedByTurboTransNonTurboTransClassModel
} from '../../../../main/ets/model/interactwithnonturbotransclass/NotReferencedByTurboTransNonTurboTransClassModel';
import { SerializationError, SerializationErrorCodes } from '@hadss/turbo-trans-core';
import {
  NonTurboTransClassModel
} from '../../../../main/ets/model/interactwithnonturbotransclass/NonTurboTransClassModel';
import {
  InteractWithNonTurboTransClassModel1,
  InteractWithNonTurboTransClassModel2,
  InteractWithNonTurboTransClassModel3,
  InteractWithNonTurboTransClassModel4,
  InteractWithNonTurboTransClassModel5
} from 'turbotransjsontest/ets/model/interactwithnonturbotransclass/InteractWithNonTurboTransClassModel';
import { Person } from 'turbotransjsontest/ets/model/Person';
import {
  NonTurboTransGenericClassModel
} from '../../../../main/ets/model/interactwithnonturbotransclass/NonTurboTransGenericClassModel';
import { GenericParameterHolder } from 'turbotransjsontest/ets/model/customserializer/GenericParameterHolder';

export default function InteractWithNonTurboTransClassModelTest() {
  describe('InteractWithNonTurboTransClassModelTest', () => {
    const tjson = json({ verifyEncodingType: true, verifyDecodingType: true });

    const person = createPerson();
    const nonTurboTransClassModel = createNonTurboTransClassModel();

    it('transNotReferencedByTurboTransNonTurboTransClassModel_throwSerializerEntryNotRegisteredError', 0, () => {
      const toEncode = new NotReferencedByTurboTransNonTurboTransClassModel(false, 11, 'My Name', 20n);
      try {
        const encoded = tjson.toString<NotReferencedByTurboTransNonTurboTransClassModel>(toEncode);
        expect().assertFail();
      } catch (e) {
        expect(e instanceof SerializationError).assertEqual(true);
        expect(e.code).assertEqual(SerializationErrorCodes.SERIALIZER_ENTRY_NOT_REGISTERED);
        expect(e.message)
          .assertEqual('Serializer entry for `NotReferencedByTurboTransNonTurboTransClassModel` is not found.');
      }
    });

    it('transNonTurboTransClassModel_success', 0, () => {
      const encoded = tjson.toString<NonTurboTransClassModel>(nonTurboTransClassModel);
      const decoded = tjson.fromString<NonTurboTransClassModel>(encoded, NonTurboTransClassModel);
      assertNonTurboTransClassModel(decoded);
    });

    it('transInteractWithNonTurboTransClassModel1_success', 0, () => {
      const toEncode = new InteractWithNonTurboTransClassModel1(
        true,
        66,
        'Some Name',
        888n,
        nonTurboTransClassModel,
        createNonTurboTransGenericClassModel<Person>(person),
        createNonTurboTransGenericClassModel<NonTurboTransClassModel>(nonTurboTransClassModel),
        new GenericParameterHolder<NonTurboTransClassModel>(nonTurboTransClassModel)
      );
      const encoded = tjson.toString<InteractWithNonTurboTransClassModel1>(toEncode);
      const decoded =
        tjson.fromString<InteractWithNonTurboTransClassModel1>(encoded, InteractWithNonTurboTransClassModel1);

      expect(decoded.gender).assertEqual(true);
      expect(decoded.age).assertEqual(66);
      expect(decoded.name).assertEqual('Some Name');
      expect(decoded.money).assertEqual(888n);

      assertNonTurboTransClassModel(decoded.extensionProp1);

      assertNonTurboTransGenericClassModel(decoded.extensionProp2);
      assertPerson(decoded.extensionProp2.genericProp);

      assertNonTurboTransGenericClassModel(decoded.extensionProp3);
      assertNonTurboTransClassModel(decoded.extensionProp3.genericProp);

      assertNonTurboTransClassModel(decoded.extensionProp4.prop);
    });

    it('transInteractWithNonTurboTransClassModel2_success', 0, () => {
      const toEncode = new InteractWithNonTurboTransClassModel2(
        true,
        66,
        'Some Name',
        888n,
        person,
        nonTurboTransClassModel,
        createNonTurboTransGenericClassModel<Person>(person),
        createNonTurboTransGenericClassModel<NonTurboTransClassModel>(nonTurboTransClassModel),
        new GenericParameterHolder<NonTurboTransClassModel>(nonTurboTransClassModel)
      );
      const encoded = tjson.toString<InteractWithNonTurboTransClassModel2>(toEncode);
      const decoded =
        tjson.fromString<InteractWithNonTurboTransClassModel2>(encoded, InteractWithNonTurboTransClassModel2);

      expect(decoded.gender).assertEqual(true);
      expect(decoded.age).assertEqual(66);
      expect(decoded.name).assertEqual('Some Name');
      expect(decoded.money).assertEqual(888n);
      assertPerson(decoded.genericProp);

      assertNonTurboTransClassModel(decoded.extensionProp1);

      assertNonTurboTransGenericClassModel(decoded.extensionProp2);
      assertPerson(decoded.extensionProp2.genericProp);

      assertNonTurboTransGenericClassModel(decoded.extensionProp3);
      assertNonTurboTransClassModel(decoded.extensionProp3.genericProp);

      assertNonTurboTransClassModel(decoded.extensionProp4.prop);
    });

    it('transInteractWithNonTurboTransClassModel3_success', 0, () => {
      const toEncode = new InteractWithNonTurboTransClassModel3(
        true,
        66,
        'Some Name',
        888n,
        nonTurboTransClassModel,
        nonTurboTransClassModel,
        createNonTurboTransGenericClassModel<Person>(person),
        createNonTurboTransGenericClassModel<NonTurboTransClassModel>(nonTurboTransClassModel),
        new GenericParameterHolder<NonTurboTransClassModel>(nonTurboTransClassModel)
      );
      const encoded = tjson.toString<InteractWithNonTurboTransClassModel3>(toEncode);
      const decoded =
        tjson.fromString<InteractWithNonTurboTransClassModel3>(encoded, InteractWithNonTurboTransClassModel3);

      expect(decoded.gender).assertEqual(true);
      expect(decoded.age).assertEqual(66);
      expect(decoded.name).assertEqual('Some Name');
      expect(decoded.money).assertEqual(888n);
      assertNonTurboTransClassModel(decoded.genericProp);

      assertNonTurboTransClassModel(decoded.extensionProp1);

      assertNonTurboTransGenericClassModel(decoded.extensionProp2);
      assertPerson(decoded.extensionProp2.genericProp);

      assertNonTurboTransGenericClassModel(decoded.extensionProp3);
      assertNonTurboTransClassModel(decoded.extensionProp3.genericProp);

      assertNonTurboTransClassModel(decoded.extensionProp4.prop);
    });

    it('transInteractWithNonTurboTransClassModel4_success', 0, () => {
      const toEncode = new InteractWithNonTurboTransClassModel4<NonTurboTransClassModel>(
        true,
        66,
        'Some Name',
        888n,
        nonTurboTransClassModel,
        nonTurboTransClassModel,
        createNonTurboTransGenericClassModel<Person>(person),
        createNonTurboTransGenericClassModel<NonTurboTransClassModel>(nonTurboTransClassModel),
        new GenericParameterHolder<NonTurboTransClassModel>(nonTurboTransClassModel),
        createNonTurboTransGenericClassModel<NonTurboTransClassModel>(nonTurboTransClassModel)
      );
      const encoded = tjson.toString<InteractWithNonTurboTransClassModel4<NonTurboTransClassModel>>(
        toEncode, { classKey: InteractWithNonTurboTransClassModel4, genericTypes: [NonTurboTransClassModel] });
      const decoded = tjson.fromString<InteractWithNonTurboTransClassModel4<NonTurboTransClassModel>>(
        encoded, { classKey: InteractWithNonTurboTransClassModel4, genericTypes: [NonTurboTransClassModel] });

      expect(decoded.gender).assertEqual(true);
      expect(decoded.age).assertEqual(66);
      expect(decoded.name).assertEqual('Some Name');
      expect(decoded.money).assertEqual(888n);
      assertNonTurboTransClassModel(decoded.genericProp);

      assertNonTurboTransClassModel(decoded.extensionProp1);

      assertNonTurboTransGenericClassModel(decoded.extensionProp2);
      assertPerson(decoded.extensionProp2.genericProp);

      assertNonTurboTransGenericClassModel(decoded.extensionProp3);
      assertNonTurboTransClassModel(decoded.extensionProp3.genericProp);

      assertNonTurboTransClassModel(decoded.extensionProp4.prop);

      assertNonTurboTransGenericClassModel(decoded.extensionProp5);
      assertNonTurboTransClassModel(decoded.extensionProp5.genericProp);
    });

    it('transInteractWithNonTurboTransClassModel5_success', 0, () => {
      const toEncode = new InteractWithNonTurboTransClassModel5<NonTurboTransClassModel>(
        true,
        66,
        'Some Name',
        888n,
        nonTurboTransClassModel,
        createNonTurboTransGenericClassModel<Person>(person),
        createNonTurboTransGenericClassModel<NonTurboTransClassModel>(nonTurboTransClassModel),
        new GenericParameterHolder<NonTurboTransClassModel>(nonTurboTransClassModel),
        createNonTurboTransGenericClassModel<NonTurboTransClassModel>(nonTurboTransClassModel),
        new GenericParameterHolder<NonTurboTransClassModel>(nonTurboTransClassModel)
      );
      const encoded = tjson.toString<InteractWithNonTurboTransClassModel5<NonTurboTransClassModel>>(
        toEncode, { classKey: InteractWithNonTurboTransClassModel5, genericTypes: [NonTurboTransClassModel] });
      const decoded = tjson.fromString<InteractWithNonTurboTransClassModel5<NonTurboTransClassModel>>(
        encoded, { classKey: InteractWithNonTurboTransClassModel5, genericTypes: [NonTurboTransClassModel] });

      expect(decoded.gender).assertEqual(true);
      expect(decoded.age).assertEqual(66);
      expect(decoded.name).assertEqual('Some Name');
      expect(decoded.money).assertEqual(888n);

      assertNonTurboTransClassModel(decoded.extensionProp1);

      assertNonTurboTransGenericClassModel(decoded.extensionProp2);
      assertPerson(decoded.extensionProp2.genericProp);

      assertNonTurboTransGenericClassModel(decoded.extensionProp3);
      assertNonTurboTransClassModel(decoded.extensionProp3.genericProp);

      assertNonTurboTransClassModel(decoded.extensionProp4.prop);

      assertNonTurboTransGenericClassModel(decoded.extensionProp5);
      assertNonTurboTransClassModel(decoded.extensionProp5.genericProp);

      assertNonTurboTransClassModel(decoded.extensionProp6.prop);
    });

  });
}

function createPerson(): Person {
  return new Person(false, 11, 'My Name', 20n);
}

function assertPerson(model: Person): void {
  expect(model.gender).assertEqual(false);
  expect(model.age).assertEqual(11);
  expect(model.name).assertEqual('My Name');
  expect(model.money).assertEqual(20n);
}

function createNonTurboTransClassModel(): NonTurboTransClassModel {
  return new NonTurboTransClassModel(true, 22, 'His Name', 5_000n);
}

function assertNonTurboTransClassModel(model: NonTurboTransClassModel): void {
  expect(model.gender).assertEqual(true);
  expect(model.age).assertEqual(22);
  expect(model.name).assertEqual('His Name');
  expect(model.money).assertEqual(5_000n);
}

function createNonTurboTransGenericClassModel<T>(t: T): NonTurboTransGenericClassModel<T> {
  return new NonTurboTransGenericClassModel<T>(false, 33, 'Her Name', 10_000n, t);
}

function assertNonTurboTransGenericClassModel<T>(model: NonTurboTransGenericClassModel<T>): void {
  expect(model.gender).assertEqual(false);
  expect(model.age).assertEqual(33);
  expect(model.name).assertEqual('Her Name');
  expect(model.money).assertEqual(10_000n);
}