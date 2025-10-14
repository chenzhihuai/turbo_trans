// /*
//  * Copyright (c) 2025 Huawei Device Co., Ltd.
//  * Licensed under the Apache License, Version 2.0 (the "License");
//  * you may not use this file except in compliance with the License.
//  * You may obtain a copy of the License at
//  *
//  *     http://www.apache.org/licenses/LICENSE-2.0
//  *
//  * Unless required by applicable law or agreed to in writing, software
//  * distributed under the License is distributed on an "AS IS" BASIS,
//  * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  * See the License for the specific language governing permissions and
//  * limitations under the License.
//  */
// import {
//   Decoder,
//   Encoder,
//   PrimitiveKind,
//   PrimitiveSerialDescriptor,
//   SerialDescriptor,
//   Serializable,
//   Serializer
// } from '@hadss/turbo-trans-core';
// import { Person } from '../Person';
//
// // Note here we don't auto-generate serializer entry any longer,
// // we just register the developer specified entry.
//
// /**
//  * `Person` class as `string` serial name.
//  */
// const SERIAL_NAME = 'person as string';
//
// /**
//  * @brief `Person` class as `string` serializer.
//  */
// class PersonAsStringSerializer extends Serializer<Person> {
//   static INSTANCE = new PersonAsStringSerializer();
//   readonly serialName: string;
//   readonly serialDescriptor: SerialDescriptor;
//
//   constructor() {
//     super();
//     this.serialName = SERIAL_NAME;
//     this.serialDescriptor = new PrimitiveSerialDescriptor(SERIAL_NAME, PrimitiveKind.STRING);
//   }
//
//   serialize(encoder: Encoder, value: Person): ESObject {
//     const str = `${value.gender}_${value.age}_${value.name}_${value.money}`;
//     return encoder.encodeString(str);
//   }
//
//   deserialize(decoder: Decoder, plain: ESObject): Person {
//     const str = decoder.decodeString(plain);
//     const splits = str.split('_');
//     const gender = Boolean(splits[0]);
//     const age = Number(splits[1]);
//     const name = splits[2];
//     const money = BigInt(splits[3]);
//     return new Person(gender, age, name, money);
//   }
// }
//
// /**
//  * @brief Demo model for custom serializer on property.
//  */
// @Serializable({ deserializationMode: 'coarse' })
// export class CustomPropertySerializerDemoModel {
//   name: string;
//   age: number;
//   gender: boolean;
//   /**
//    * Demonstration property showing serializer replacement behavior.
//    *
//    * This property illustrates how a custom serializer can be applied to a specific property
//    * while leaving the original serialization/deserialization logic of the `Person` type itself
//    * completely unaffected. The `Person` type's own serialization behavior remains intact.
//    */
//   @Serializable({ with: PersonAsStringSerializer.INSTANCE })
//   mate: Person;
//
//   constructor(name: string, age: number, gender: boolean, mate: Person) {
//     this.name = name;
//     this.age = age;
//     this.gender = gender;
//     this.mate = mate;
//   }
// }