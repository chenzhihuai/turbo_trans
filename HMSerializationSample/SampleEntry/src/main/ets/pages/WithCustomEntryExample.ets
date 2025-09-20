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

import { HMJSON, IHMJSON } from '@hadss/hmserialization-json';
import { Person } from 'sampleentry/ets/model/Person';
import { WithCustomEntry } from 'sampleentry/ets/model/WithCustomEntry';
import { jsonStringifyCompat } from '../util/JSONCompat';

/**
 * Hilog tag used in this page.
 */
const TAG = 'With custom entry example';

@Entry
@ComponentV2
struct WithCustomEntryExample {
  @Local encoded1: string | undefined;
  @Local decoded1: WithCustomEntry<Person> | undefined;
  private readonly hmjson = this.buildHmjson();
  private readonly toEncode1 =
    new WithCustomEntry<Person>('Hello World', new Person(true, 22, 'Zhong Yufei', 5_000_000n));
  private toDecode1: string =
    '{"concreteTypeProperty":"Hahaha","genericTypeProperty":{"gender":false,"age":19,"name":"Amy","money":10000}}';

  private buildHmjson(): IHMJSON {
    return HMJSON;
  }

  build() {
    Scroll() {
      Column({ space: 10 }) {
        Text(`Case 1 result: ${this.encoded1}`);

        Button() {
          Text('Case 1: serialize WithCustomEntry.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded1 =
            this.hmjson.encodeToString<WithCustomEntry<Person>>(
              this.toEncode1,
              { classKey: WithCustomEntry, genericTypes: [Person] }
            );
        });

        Text(`Case 101 result: ${jsonStringifyCompat(this.decoded1)}`);

        Button() {
          Text('Case 101: deserialize WithCustomEntry.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded1 = this.hmjson.decodeFromString<WithCustomEntry<Person>>(
            this.toDecode1,
            { classKey: WithCustomEntry, genericTypes: [Person] }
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

@Extend(Text)
function myTextStyle() {
  .maxLines(5)
  .fontColor(Color.White);
}

@Extend(Button)
function myButtonStyle() {
  .padding(16)
  .borderRadius('50%');
}