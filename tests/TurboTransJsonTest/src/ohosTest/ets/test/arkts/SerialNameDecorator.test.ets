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

import { serializersModule } from '@hadss/hmserialization-core';
import { json } from '@hadss/hmserialization-json';
import { describe, expect, it } from '@ohos/hypium';
import { Person } from 'turbotransjsontest/ets/model/Person';
import { SerialNameModel } from 'turbotransjsontest/ets/model/SerialNameModel';

export default function SerialNameDecoratorTest() {
  describe('SerialNameDecoratorTest', () => {
    const hmjson = json({
      serializersModule: serializersModule(builder => {
        builder.polymorphic<Person, SerialNameModel>(Person, SerialNameModel);
      })
    });
    const toEncode1 = new SerialNameModel(true, 16, 'Hu Tao', 1_000_000n, 'Good Job!', 'none');

    it('codec_viaSerialNameModel', 0, () => {
      const encoded1 = hmjson.encodeToString<SerialNameModel>(toEncode1, SerialNameModel);
      expect(encoded1).assertContain('"gender":true');
      expect(encoded1).assertContain('"age":16');
      expect(encoded1).assertContain('"name":"Hu Tao"');
      expect(encoded1).assertContain('"money":1000000');
      expect(encoded1).not().assertContain('"award":');
      expect(encoded1).assertContain('"reserved_prop_1":"Good Job!"');
      expect(encoded1).not().assertContain('"punish":');
      expect(encoded1).assertContain('"reserved_prop_2":"none"');

      const decoded1 = hmjson.decodeFromString<SerialNameModel>(encoded1, SerialNameModel);
      expect(decoded1.gender).assertEqual(true);
      expect(decoded1.age).assertEqual(16);
      expect(decoded1.name).assertEqual('Hu Tao');
      expect(decoded1.money).assertEqual(1_000_000n);
      expect(decoded1.award).assertEqual('Good Job!');
      expect(decoded1.punish).assertEqual('none');
    });

    it('codec_viaSerialNameModel|undefined', 0, () => {
      const encoded1 = hmjson.encodeToString<SerialNameModel | undefined>(toEncode1, [SerialNameModel, 'undefined']);
      expect(encoded1).assertContain('"gender":true');
      expect(encoded1).assertContain('"age":16');
      expect(encoded1).assertContain('"name":"Hu Tao"');
      expect(encoded1).assertContain('"money":1000000');
      expect(encoded1).not().assertContain('"award":');
      expect(encoded1).assertContain('"reserved_prop_1":"Good Job!"');
      expect(encoded1).not().assertContain('"punish":');
      expect(encoded1).assertContain('"reserved_prop_2":"none"');
      // expect(encoded1).assertContain('"union_type":"SerialNameModel"'); // todo by 叶宁 @钟宇飞, 类上的@SerialName尚未处理

      let decoded1 = hmjson.decodeFromString<SerialNameModel | undefined>(encoded1, [SerialNameModel, 'undefined']);
      expect(decoded1).not().assertEqual(undefined);
      decoded1 = decoded1 as SerialNameModel;
      expect(decoded1.gender).assertEqual(true);
      expect(decoded1.age).assertEqual(16);
      expect(decoded1.name).assertEqual('Hu Tao');
      expect(decoded1.money).assertEqual(1_000_000n);
      expect(decoded1.award).assertEqual('Good Job!');
      expect(decoded1.punish).assertEqual('none');
    });

    it('codec_viaSerialPerson', 0, () => {
      const encoded1 = hmjson.encodeToString<Person>(toEncode1, Person);
      expect(encoded1).assertContain('"gender":true');
      expect(encoded1).assertContain('"age":16');
      expect(encoded1).assertContain('"name":"Hu Tao"');
      expect(encoded1).assertContain('"money":1000000');
      expect(encoded1).not().assertContain('"award":');
      expect(encoded1).assertContain('"reserved_prop_1":"Good Job!"');
      expect(encoded1).not().assertContain('"punish":');
      expect(encoded1).assertContain('"reserved_prop_2":"none"');
      // expect(encoded1).assertContain('"polymorphic_type":"SerialNameModel"'); // todo by 叶宁 @钟宇飞, 类上的@SerialName尚未处理

      let decoded1 = hmjson.decodeFromString<Person>(encoded1, Person);
      expect(decoded1 instanceof SerialNameModel).assertEqual(true);
      const snm = decoded1 as SerialNameModel;
      expect(snm.gender).assertEqual(true);
      expect(snm.age).assertEqual(16);
      expect(snm.name).assertEqual('Hu Tao');
      expect(snm.money).assertEqual(1_000_000n);
      expect(snm.award).assertEqual('Good Job!');
      expect(snm.punish).assertEqual('none');
    });

    it('codec_viaPerson|undefined', 0, () => {
      const encoded1 = hmjson.encodeToString<Person | undefined>(toEncode1, [Person, 'undefined']);
      expect(encoded1).assertContain('"gender":true');
      expect(encoded1).assertContain('"age":16');
      expect(encoded1).assertContain('"name":"Hu Tao"');
      expect(encoded1).assertContain('"money":1000000');
      expect(encoded1).not().assertContain('"award":');
      expect(encoded1).assertContain('"reserved_prop_1":"Good Job!"');
      expect(encoded1).not().assertContain('"punish":');
      expect(encoded1).assertContain('"reserved_prop_2":"none"');
      expect(encoded1).assertContain('"union_type":"turbotransjsontest/ets/model/Person.ets/Person.class"');
      // expect(encoded1).assertContain('"polymorphic_type":"SerialNameModel"'); // todo by 叶宁 @钟宇飞, 类上的@SerialName尚未处理

      let decoded1 = hmjson.decodeFromString<Person | undefined>(encoded1, [Person, 'undefined']);
      expect(decoded1).not().assertEqual(undefined);
      expect(decoded1 instanceof SerialNameModel).assertEqual(true);
      const snm = decoded1 as SerialNameModel;
      expect(snm.gender).assertEqual(true);
      expect(snm.age).assertEqual(16);
      expect(snm.name).assertEqual('Hu Tao');
      expect(snm.money).assertEqual(1_000_000n);
      expect(snm.award).assertEqual('Good Job!');
      expect(snm.punish).assertEqual('none');
    });
  });
}