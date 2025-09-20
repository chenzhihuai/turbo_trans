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
import { Person, PersonSerializer } from 'sampleentry/ets/model/Person';
import { PersonWithDefaults, PersonWithDefaultsSerializer } from 'sampleentry/ets/model/PersonWithDefaults';
import { jsonStringifyCompat } from '../util/JSONCompat';

/**
 * Hilog tag used in this page.
 */
const TAG = 'manual register example';

@Entry
@ComponentV2
struct ManualRegisterExample {
  @Local personJsonString: string | undefined = undefined;
  @Local personObject: Person | undefined = undefined;
  @Local personWithDefaultObject: PersonWithDefaults | undefined = undefined;
  private readonly hmjson = this.buildHmjson();

  private buildHmjson(): IHMJSON {
    return json({
      serializersModule: serializersModule(builder => {
        builder.contextual<Person>(Person, PersonSerializer.INSTANCE);
        builder.contextual<Person>(PersonWithDefaults, PersonWithDefaultsSerializer.INSTANCE);
      })
    });
  }

  build() {
    Column({ space: 10 }) {
      Text(`Serialized Person: ${this.personJsonString}`);

      Button('Serialize Person')
        .onClick(() => {
          this.personJsonString = this.hmjson.encodeToString(new Person(true, 18, 'Tom', 1_000_000n));
        });

      Text(`Deserialized Person: ${jsonStringifyCompat(this.personObject)}`);

      Button('Deserialize Person')
        .onClick(() => {
          this.personObject = this.hmjson.decodeFromString<Person>(
            '{"gender":true,"age":32,"name":"An instance of Person","money":88888888}',
            Person
          );
        });

      Text(`Deserialized PersonWithDefaults: ${jsonStringifyCompat(this.personWithDefaultObject)}`);

      Button('Deserialize PersonWithDefaults')
        .onClick(() => {
          this.personWithDefaultObject = this.hmjson.decodeFromString<PersonWithDefaults>(
            '{"gender":false,"age":64,"name":"An instance of PersonWithDefaults, and is rich enough to break JSON number precision.","money":999999999999999999999999999}',
            PersonWithDefaults
          );
        });
    }
    .height('100%')
    .width('100%');
  }
}