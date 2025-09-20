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
import { SerializationError, SerializationErrorCodes } from '@hadss/hmserialization-core';
import { HMJSON, json } from '@hadss/hmserialization-json';
import { describe, expect, it } from '@ohos/hypium';
import { Model1 } from 'sampleentry/ets/model/JsonFileModel/demonstration/Model1';
import { Model2 } from 'sampleentry/ets/model/JsonFileModel/demonstration/Model2';
import { Person } from 'sampleentry/ets/model/Person';

export default function DemonstrationModel() {
  describe('DemonstrationModel', () => {
    it('encodeModel1_withDefaultSerializer_returnExpected', 0, () => {
      const hmjson = HMJSON;
      const model = new Model1(null, true, 88, 'good', 666n);
      const encoded = hmjson.encodeToString(model, Model1);
      expect(encoded).assertEqual('{"p0":null,"p1":true,"p2":88,"p3":"good","p4":666}');
    });
    it('decodeValidModel1_withDefaultSerializer_returnExpected', 0, () => {
      const hmjson = HMJSON;
      const encoded = '{"p0":null,"p1":true,"p2":88,"p3":"good","p4":666}';
      const decoded = hmjson.decodeFromString<Model1>(encoded, Model1);
      expect(decoded.p0).assertEqual(null);
      expect(decoded.p1).assertEqual(true);
      expect(decoded.p2).assertEqual(88);
      expect(decoded.p3).assertEqual('good');
      expect(decoded.p4).assertEqual(666n);
    });
    it('decodeInvalidModel1_withDefaultSerializer_returnUnexpected', 0, () => {
      const hmjson = HMJSON;
      const encoded = '{}';
      const decoded = hmjson.decodeFromString<Model1>(encoded, Model1);
      expect(decoded.p0).assertNull();
      expect(decoded.p1).assertUndefined();
      expect(decoded.p2).assertUndefined();
      expect(decoded.p3).assertUndefined();
      expect(decoded.p4).assertUndefined();
    });
    it('decodeInvalidModel1_withDefaultSerializerAndVerifyType_throwTypeMismatchError', 0, () => {
      const hmjson = json({ verifyType: true });
      const encoded = '{}';
      try {
        const decoded = hmjson.decodeFromString<Model1>(encoded, Model1);
        expect().assertFail();
      } catch (e) {
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.DECODE_TYPE_MISMATCH);
        // Note that the `p0` element's plain value is `undefined`, it can be decoded as `null` type value successfully.
        // The first type mismatch element will be `p1`, which type is `boolean`.
        expect(e.message).assertContain('Expect boolean');
        expect(e.message).assertContain('undefined');
      }
    });
    // it('decodeInvalidModel1_withPreciseSerializer_throwMissingFieldsError', 0, () => {
    //   const hmjson = json({
    //     serializersModule: serializersModule(builder => {
    //       builder.contextual(Model1, Model1PreciseSerializer.INSTANCE);
    //     })
    //   });
    //   const encoded = '{}';
    //   try {
    //     const decoded = hmjson.decodeFromString<Model1>(encoded, Model1);
    //     expect().assertFail();
    //   } catch (e) {
    //     expect(e).assertInstanceOf('Error');
    //     e = e as SerializationError;
    //     expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
    //     expect(e.message).assertContain('p0');
    //     expect(e.message).assertContain('p1');
    //     expect(e.message).assertContain('p2');
    //     expect(e.message).assertContain('p3');
    //     expect(e.message).assertContain('p4');
    //   }
    // });
    // it('decodeValidModel1_withPreciseSerializer_returnExpected', 0, () => {
    //   const hmjson = json({
    //     serializersModule: serializersModule(builder => {
    //       builder.contextual(Model1, Model1PreciseSerializer.INSTANCE);
    //     })
    //   });
    //   const encoded = '{"p0":null,"p1":true,"p2":88,"p3":"good","p4":666}';
    //   const decoded = hmjson.decodeFromString<Model1>(encoded, Model1);
    //   expect(decoded.p0).assertEqual(null);
    //   expect(decoded.p1).assertEqual(true);
    //   expect(decoded.p2).assertEqual(88);
    //   expect(decoded.p3).assertEqual('good');
    //   expect(decoded.p4).assertEqual(666n);
    // });

    it('encodeModel2_withDefaultSerializer_returnExpected', 0, () => {
      const hmjson = HMJSON;
      const p16 = new Set<Person>();
      p16.add(new Person(true, 5, 'Spark', 0n));
      const p18 = new Map<string, Person>();
      p18.set('Li Jin', new Person(true, 20, 'Li Jin', 8_000_000n));
      const model = new Model2(
        null,
        true,
        66,
        'good',
        888n,
        new Person(true, 3, 'Tom', 2n),
        [new Person(true, 2, 'Jerry', 10n)],
        p16,
        p18,
        'beautiful',
        'wonderful'
      );
      const encoded = hmjson.encodeToString(model, Model2);
      expect(encoded).not().assertContain('"p0"');
      expect(encoded).not().assertContain('"p1"');
      expect(encoded).assertContain('"p2":null');
      expect(encoded).assertContain('"p3":null');
      expect(encoded).assertContain('"p4":true');
      expect(encoded).assertContain('"p5":true');
      expect(encoded).assertContain('"p6":66');
      expect(encoded).assertContain('"p7":666');
      expect(encoded).assertContain('"p8":"good"');
      expect(encoded).assertContain('"p9":"恭喜发财"');
      expect(encoded).assertContain('"p10":888');
      expect(encoded).assertContain('"p11":999');
      expect(encoded).assertContain('"p12":{"gender":true,"age":3,"name":"Tom","money":2}');
      expect(encoded).assertContain('"p13":{"gender":true,"age":18,"name":"good","money":1000}');
      expect(encoded).assertContain('"p14":[{"gender":true,"age":2,"name":"Jerry","money":10}]');
      expect(encoded).assertContain('"p15":[]');
      expect(encoded).assertContain('"p16":[{"gender":true,"age":5,"name":"Spark","money":0}]');
      expect(encoded).assertContain('"p17":[]');
      expect(encoded).assertContain('"p18":{"Li Jin":{"gender":true,"age":20,"name":"Li Jin","money":8000000}}');
      expect(encoded).assertContain('"p19":{}');
      expect(encoded).not().assertContain('"p20"');
      expect(encoded).assertContain('"p21":"ok"');
      expect(encoded).assertContain('"p22":"beautiful"');
      expect(encoded).assertContain('"p23":"amazing"');
      expect(encoded).not().assertContain('"p24"');
      expect(encoded).assertContain('"p25":null');
      expect(encoded).not().assertContain('"p26"');
      expect(encoded).assertContain('"p27":3000');
      expect(encoded).assertContain('"28":"wonderful"');
    });
    it('decodeValidModel2_withDefaultSerializer_returnExpected', 0, () => {
      const hmjson = HMJSON;
      const encoded = `{
        "p2": null,
        "p3": null,
        "p4": true,
        "p5": false,
        "p6": 66,
        "p7": 777,
        "p8": "good",
        "p9": "万事如意",
        "p10": 888,
        "p11": 1000,
        "p12": {"gender": true, "age": 3, "name": "Tom", "money": 2},
        "p13": {"gender": false, "age": 25, "name": "Lily", "money": 5000},
        "p14": [{"gender": true, "age": 2, "name": "Jerry", "money": 10}],
        "p15": [{"gender": false, "age": 10, "name": "Lucy", "money": 100}],
        "p16": [{"gender": true, "age": 5, "name": "Spark", "money": 0}],
        "p17": [{"gender": true, "age": 8, "name": "Mike", "money": 200}],
        "p18": {"Li Jin": {"gender": true, "age": 20, "name": "Li Jin", "money": 8000000}},
        "p19": {"Zhang San": {"gender": false, "age": 30, "name": "Zhang San", "money": 1000000}},
        "p20": "hello",
        "p21": "fine",
        "p22": "beautiful",
        "p23": "excellent",
        "p25": null,
        "p27": 4000,
        "28": "wonderful"
      }`;
      const decoded = hmjson.decodeFromString<Model2>(encoded, Model2);

      expect(decoded.p0).assertUndefined();
      expect(decoded.p1).assertUndefined();
      expect(decoded.p2).assertNull();
      expect(decoded.p3).assertNull();
      expect(decoded.p4).assertTrue();
      expect(decoded.p5).assertFalse();
      expect(decoded.p6).assertEqual(66);
      expect(decoded.p7).assertEqual(777);
      expect(decoded.p8).assertEqual("good");
      expect(decoded.p9).assertEqual("万事如意");
      expect(decoded.p10).assertEqual(888n);
      expect(decoded.p11).assertEqual(1000n);
      expect(decoded.p12.gender).assertEqual(true);
      expect(decoded.p12.age).assertEqual(3);
      expect(decoded.p12.name).assertEqual("Tom");
      expect(decoded.p12.money).assertEqual(2n);
      expect(decoded.p13.gender).assertEqual(false);
      expect(decoded.p13.age).assertEqual(25);
      expect(decoded.p13.name).assertEqual("Lily");
      expect(decoded.p13.money).assertEqual(5000n);
      expect(decoded.p14.length).assertEqual(1);
      expect(decoded.p14[0].gender).assertEqual(true);
      expect(decoded.p14[0].age).assertEqual(2);
      expect(decoded.p14[0].name).assertEqual("Jerry");
      expect(decoded.p14[0].money).assertEqual(10n);
      expect(decoded.p15.length).assertEqual(1);
      expect(decoded.p15[0].gender).assertEqual(false);
      expect(decoded.p15[0].age).assertEqual(10);
      expect(decoded.p15[0].name).assertEqual("Lucy");
      expect(decoded.p15[0].money).assertEqual(100n);
      expect(decoded.p16.size).assertEqual(1);
      expect(Array.from(decoded.p16)[0].gender).assertEqual(true);
      expect(Array.from(decoded.p16)[0].age).assertEqual(5);
      expect(Array.from(decoded.p16)[0].name).assertEqual("Spark");
      expect(Array.from(decoded.p16)[0].money).assertEqual(0n);
      expect(decoded.p17.size).assertEqual(1);
      expect(Array.from(decoded.p17)[0].gender).assertEqual(true);
      expect(Array.from(decoded.p17)[0].age).assertEqual(8);
      expect(Array.from(decoded.p17)[0].name).assertEqual("Mike");
      expect(Array.from(decoded.p17)[0].money).assertEqual(200n);
      expect(decoded.p18.size).assertEqual(1);
      expect(decoded.p18.has("Li Jin")).assertEqual(true);
      expect(decoded.p18.get("Li Jin")!.gender).assertEqual(true);
      expect(decoded.p18.get("Li Jin")!.age).assertEqual(20);
      expect(decoded.p18.get("Li Jin")!.name).assertEqual("Li Jin");
      expect(decoded.p18.get("Li Jin")!.money).assertEqual(8000000n);
      expect(decoded.p19.size).assertEqual(1);
      expect(decoded.p19.has("Zhang San")).assertEqual(true);
      expect(decoded.p19.get("Zhang San")!.gender).assertEqual(false);
      expect(decoded.p19.get("Zhang San")!.age).assertEqual(30);
      expect(decoded.p19.get("Zhang San")!.name).assertEqual("Zhang San");
      expect(decoded.p19.get("Zhang San")!.money).assertEqual(1000000n);
      expect(decoded.p20).assertEqual("hello");
      expect(decoded.p21).assertEqual("fine");
      expect(decoded.p22).assertEqual("beautiful");
      expect(decoded.p23).assertEqual("excellent");
      expect(decoded.p24).assertUndefined();
      expect(decoded.p25).assertNull();
      expect(decoded.p26).assertUndefined();
      expect(decoded.p27).assertEqual(4000n);
      expect(decoded.p28).assertEqual("wonderful");
    });
    it('decodeInvalidModel2_withDefaultSerializer_throwCannotLoadPropertyOfNullOrUndefinedError', 0, () => {
      const hmjson = HMJSON;
      const encoded = '{}';
      try {
        const decoded = hmjson.decodeFromString<Model2>(encoded, Model2);
        expect().assertFail();
      } catch (e) {
        // When decoding `p12` element, `p12` element type is `Person`, but value is undefined.
        // So it will throw an error when decoding `Person` type.
        expect((e as Error).message).assertContain('Cannot load property of null or undefined');
      }
    });
    it('decodeInvalidModel2_withDefaultSerializerAndVerifyType_throwTypeMismatchError', 0, () => {
      const hmjson = json({ verifyType: true });
      const encoded = '{}';
      try {
        const decoded = hmjson.decodeFromString<Model2>(encoded, Model2);
        expect().assertFail();
      } catch (e) {
        // Thrown when decoding `p4` element.
        expect(e).assertInstanceOf('Error');
        e = e as SerializationError;
        expect(e.code).assertEqual(SerializationErrorCodes.DECODE_TYPE_MISMATCH);
        expect((e as Error).message).assertContain('Expect boolean');
        expect((e as Error).message).assertContain('undefined');
      }
    });
    // it('decodeInvalidModel2_withPreciseSerializer_throwMissingFieldsError', 0, () => {
    //   const hmjson = json({
    //     serializersModule: serializersModule(builder => {
    //       builder.contextual(Model2, Model2PreciseSerializer.INSTANCE);
    //     })
    //   });
    //   const encoded = '{}';
    //   try {
    //     const decoded = hmjson.decodeFromString<Model2>(encoded, Model2);
    //     expect().assertFail();
    //   } catch (e) {
    //     expect(e).assertInstanceOf('Error');
    //     e = e as SerializationError;
    //     expect(e.code).assertEqual(SerializationErrorCodes.MISSING_REQUIRED_PROPERTY);
    //     expect(e.message).assertContain('p2');
    //     expect(e.message).assertContain('p4');
    //     expect(e.message).assertContain('p6');
    //     expect(e.message).assertContain('p8');
    //     expect(e.message).assertContain('p10');
    //     expect(e.message).assertContain('p12');
    //     expect(e.message).assertContain('p14');
    //     expect(e.message).assertContain('p16');
    //     expect(e.message).assertContain('p18');
    //     expect(e.message).assertContain('p22');
    //     expect(e.message).assertContain('28');
    //   }
    // });
    // it('decodeValidModel2_withPreciseSerializer_returnExpected', 0, () => {
    //   const hmjson = json({
    //     serializersModule: serializersModule(builder => {
    //       builder.contextual(Model2, Model2PreciseSerializer.INSTANCE);
    //     })
    //   });
    //   const encoded = `{
    //     "p2": null,
    //     "p3": null,
    //     "p4": true,
    //     "p5": false,
    //     "p6": 66,
    //     "p7": 777,
    //     "p8": "good",
    //     "p9": "万事如意",
    //     "p10": 888,
    //     "p11": 1000,
    //     "p12": {"gender": true, "age": 3, "name": "Tom", "money": 2},
    //     "p13": {"gender": false, "age": 25, "name": "Lily", "money": 5000},
    //     "p14": [{"gender": true, "age": 2, "name": "Jerry", "money": 10}],
    //     "p15": [{"gender": false, "age": 10, "name": "Lucy", "money": 100}],
    //     "p16": [{"gender": true, "age": 5, "name": "Spark", "money": 0}],
    //     "p17": [{"gender": true, "age": 8, "name": "Mike", "money": 200}],
    //     "p18": {"Li Jin": {"gender": true, "age": 20, "name": "Li Jin", "money": 8000000}},
    //     "p19": {"Zhang San": {"gender": false, "age": 30, "name": "Zhang San", "money": 1000000}},
    //     "p20": "hello",
    //     "p21": "fine",
    //     "p22": "beautiful",
    //     "p23": "excellent",
    //     "p25": null,
    //     "p27": 4000,
    //     "28": "wonderful"
    //   }`;
    //   const decoded = hmjson.decodeFromString<Model2>(encoded, Model2);
    //
    //   expect(decoded.p0).assertUndefined();
    //   expect(decoded.p1).assertUndefined();
    //   expect(decoded.p2).assertNull();
    //   expect(decoded.p3).assertNull();
    //   expect(decoded.p4).assertTrue();
    //   expect(decoded.p5).assertFalse();
    //   expect(decoded.p6).assertEqual(66);
    //   expect(decoded.p7).assertEqual(777);
    //   expect(decoded.p8).assertEqual("good");
    //   expect(decoded.p9).assertEqual("万事如意");
    //   expect(decoded.p10).assertEqual(888n);
    //   expect(decoded.p11).assertEqual(1000n);
    //   expect(decoded.p12.gender).assertEqual(true);
    //   expect(decoded.p12.age).assertEqual(3);
    //   expect(decoded.p12.name).assertEqual("Tom");
    //   expect(decoded.p12.money).assertEqual(2n);
    //   expect(decoded.p13.gender).assertEqual(false);
    //   expect(decoded.p13.age).assertEqual(25);
    //   expect(decoded.p13.name).assertEqual("Lily");
    //   expect(decoded.p13.money).assertEqual(5000n);
    //   expect(decoded.p14.length).assertEqual(1);
    //   expect(decoded.p14[0].gender).assertEqual(true);
    //   expect(decoded.p14[0].age).assertEqual(2);
    //   expect(decoded.p14[0].name).assertEqual("Jerry");
    //   expect(decoded.p14[0].money).assertEqual(10n);
    //   expect(decoded.p15.length).assertEqual(1);
    //   expect(decoded.p15[0].gender).assertEqual(false);
    //   expect(decoded.p15[0].age).assertEqual(10);
    //   expect(decoded.p15[0].name).assertEqual("Lucy");
    //   expect(decoded.p15[0].money).assertEqual(100n);
    //   expect(decoded.p16.size).assertEqual(1);
    //   expect(Array.from(decoded.p16)[0].gender).assertEqual(true);
    //   expect(Array.from(decoded.p16)[0].age).assertEqual(5);
    //   expect(Array.from(decoded.p16)[0].name).assertEqual("Spark");
    //   expect(Array.from(decoded.p16)[0].money).assertEqual(0n);
    //   expect(decoded.p17.size).assertEqual(1);
    //   expect(Array.from(decoded.p17)[0].gender).assertEqual(true);
    //   expect(Array.from(decoded.p17)[0].age).assertEqual(8);
    //   expect(Array.from(decoded.p17)[0].name).assertEqual("Mike");
    //   expect(Array.from(decoded.p17)[0].money).assertEqual(200n);
    //   expect(decoded.p18.size).assertEqual(1);
    //   expect(decoded.p18.has("Li Jin")).assertEqual(true);
    //   expect(decoded.p18.get("Li Jin")!.gender).assertEqual(true);
    //   expect(decoded.p18.get("Li Jin")!.age).assertEqual(20);
    //   expect(decoded.p18.get("Li Jin")!.name).assertEqual("Li Jin");
    //   expect(decoded.p18.get("Li Jin")!.money).assertEqual(8000000n);
    //   expect(decoded.p19.size).assertEqual(1);
    //   expect(decoded.p19.has("Zhang San")).assertEqual(true);
    //   expect(decoded.p19.get("Zhang San")!.gender).assertEqual(false);
    //   expect(decoded.p19.get("Zhang San")!.age).assertEqual(30);
    //   expect(decoded.p19.get("Zhang San")!.name).assertEqual("Zhang San");
    //   expect(decoded.p19.get("Zhang San")!.money).assertEqual(1000000n);
    //   expect(decoded.p20).assertEqual("hello");
    //   expect(decoded.p21).assertEqual("fine");
    //   expect(decoded.p22).assertEqual("beautiful");
    //   expect(decoded.p23).assertEqual("excellent");
    //   expect(decoded.p24).assertUndefined();
    //   expect(decoded.p25).assertNull();
    //   expect(decoded.p26).assertUndefined();
    //   expect(decoded.p27).assertEqual(4000n);
    //   expect(decoded.p28).assertEqual("wonderful");
    // });
  });
}