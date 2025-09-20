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
import { IHMJSON, json } from '@hadss/hmserialization-json';
import { GroupOwner, GroupOwnerSerializerFactory } from 'sampleentry/ets/model/GroupOwner';
import { Person, PersonSerializer } from 'sampleentry/ets/model/Person';
import { PersonWithDefaults, PersonWithDefaultsSerializer } from 'sampleentry/ets/model/PersonWithDefaults';
import { Place } from 'sampleentry/ets/model/Place';
import { jsonStringifyCompat } from '../util/JSONCompat';

/**
 * Hilog tag used in this page.
 */
const TAG = 'Generic serialization example';

@Entry
@ComponentV2
struct GenericSerializationExample {
  @Local encoded1: string | undefined;
  @Local encoded2: string | undefined;
  @Local encoded3: string | undefined;
  @Local encoded4: string | undefined;
  @Local decoded1: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded2: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded3: GroupOwner<PersonWithDefaults, Person> | undefined;
  private readonly hmjson = this.buildHmjson();
  private readonly toEncode: GroupOwner<PersonWithDefaults, Person> = this.createToEncode();
  private readonly toDecode: string = this.getToDecode();

  private buildHmjson(): IHMJSON {
    return json({
      serializersModule: serializersModule(builder => {
        builder.contextual<GroupOwner<ESObject, ESObject>>(GroupOwner, new GroupOwnerSerializerFactory());
        builder.contextual<Person>(Person, PersonSerializer.INSTANCE);
        builder.contextual<PersonWithDefaults>(PersonWithDefaults, PersonWithDefaultsSerializer.INSTANCE);
      })
    });
  }

  private createToEncode(): GroupOwner<PersonWithDefaults, Person> {
    const owner = new PersonWithDefaults();
    owner.name = 'Team Leader';
    owner.age = 32;
    owner.money = 888_888_888n;
    owner.gender = true;
    const group = [
      new Person(true, 28, 'Member 1', 100_000n),
      new Person(false, 48, 'EliteMember 4', 1_000_000_000n),
    ];
    const bar = this.createToEncodeBar();
    const foo = this.createToEncodeFoo();
    return new GroupOwner(owner, group, group, bar, foo);
  }

  private createToEncodeBar(): Set<Person> {
    const bar = new Set<Person>();
    bar.add(new Person(true, 8, 'Friend 1', 5n));
    bar.add(new Person(true, 8, 'Friend 1', 5n));
    return bar;
  }

  private createToEncodeFoo(): Map<string, Place> {
    const foo = new Map<string, Place>();
    foo.set('chongqing', new Place('重庆'));

    const wuhan = new Place('武汉');
    wuhan.province = '湖北';
    foo.set('wuhan', wuhan);

    const nyc = new Place('New York City');
    nyc.country = 'USA';
    nyc.province = 'State of New York';

    foo.set('nyc', nyc);
    return foo;
  }

  private getToDecode(): string {
    return '{"owner":{"gender":true,"age":5,"name":"Boss","money":50},"group":[{"gender":true,"age":1,"name":"Minion 1","money":"5"}],"group2":[{"gender":false,"age":2,"name":"Stronger minion 2","money":10}],"bar":[{"gender":true,"age":45,"name":"Father","money":500000},{"gender":true,"age":45,"name":"Father","money":500000}],"foo":{"dungeon":{"city":"dungeon","country":""},"castle":{"city":"magic castle","province":"magic land","country":"magic world"}}}';
  }

  build() {
    Scroll() {
      Column({ space: 10 }) {
        Text(`Case 1 result: ${this.encoded1}`);

        Button('Case 1: serialize without type info, will crash.')
          .onClick(() => {
            this.encoded1 = this.hmjson.encodeToString(this.toEncode);
          });

        Text(`Case 2 result: ${this.encoded2}`);

        Button('Case 2: serialize without generic type info, will crash.')
          .onClick(() => {
            this.encoded2 = this.hmjson.encodeToString(this.toEncode, GroupOwner);
          });

        Text(`Case 3 result: ${this.encoded3}`);

        Button('Case 3: serialize with 1 generic type info, will crash.')
          .onClick(() => {
            this.encoded3 = this.hmjson.encodeToString(this.toEncode, {
              classKey: GroupOwner,
              genericTypes: [PersonWithDefaults]
            });
          });

        Text(`Case 4 result: ${this.encoded4}`);

        Button('Case 4: serialize with 2 generic type info, will success.')
          .onClick(() => {
            this.encoded4 = this.hmjson.encodeToString(this.toEncode, {
              classKey: GroupOwner,
              genericTypes: [PersonWithDefaults, Person]
            });
          });

        Text(`Case 5 result: ${jsonStringifyCompat(this.decoded1)}`);

        Button('Case 5: deserialize without generic type info, will crash.')
          .onClick(() => {
            this.decoded1 = this.hmjson.decodeFromString<GroupOwner<PersonWithDefaults, Person>>(
              this.toDecode,
              GroupOwner
            );
          });

        Text(`Case 6 result: ${jsonStringifyCompat(this.decoded2)}`);

        Button('Case 6: deserialize with 1 generic type info, will crash.')
          .onClick(() => {
            this.decoded2 = this.hmjson.decodeFromString<GroupOwner<PersonWithDefaults, Person>>(
              this.toDecode,
              { classKey: GroupOwner, genericTypes: [PersonWithDefaults] }
            );
          });

        Text(`Case 7 result: ${jsonStringifyCompat(this.decoded3)}`);

        Button('Case 7: deserialize with 2 generic type info, will success.')
          .onClick(() => {
            this.decoded3 = this.hmjson.decodeFromString<GroupOwner<PersonWithDefaults, Person>>(
              this.toDecode,
              { classKey: GroupOwner, genericTypes: [PersonWithDefaults, Person] }
            );
          });

      }
      .width('100%');
    }
    .align(Alignment.Top)
    .width('100%')
    .height('100%');
  }
}