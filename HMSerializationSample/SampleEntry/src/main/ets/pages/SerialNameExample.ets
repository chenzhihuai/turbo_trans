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
import { Person } from 'sampleentry/ets/model/Person';
import { SerialNameModel } from 'sampleentry/ets/model/SerialNameModel';
import { jsonStringifyCompat } from '../util/JSONCompat';

/**
 * Hilog tag used in this page.
 */
const TAG = 'Serial Name Example';

@Entry
@ComponentV2
struct SerialNameExample {
  @Local encoded1: string | undefined;
  @Local encoded2: string | undefined;
  @Local encoded3: string | undefined;
  @Local encoded4: string | undefined;
  @Local decoded1: SerialNameModel | undefined;
  @Local decoded2: SerialNameModel | undefined;
  @Local decoded3: Person | undefined;
  @Local decoded4: Person | undefined;
  private readonly hmjson = this.buildHmjson();
  private readonly toEncode1 = this.createSerialNameModel();
  private toDecode1: string = '';
  private toDecode2: string = '';
  private toDecode3: string = '';
  private toDecode4: string = '';

  private buildHmjson(): IHMJSON {
    return json({
      serializersModule: serializersModule(builder => {
        builder.polymorphic<Person, SerialNameModel>(Person, SerialNameModel);
      })
    });
  }

  private createSerialNameModel(): SerialNameModel {
    return new SerialNameModel(
      true,
      16,
      'Hu Tao',
      1_000_000n,
      'Good Job!',
      'none'
    );
  }

  build() {
    Scroll() {
      Column({ space: 10 }) {
        Text(`Case 1 result: ${this.encoded1}`);

        Button() {
          Text('Case 1: serialize via SerialNameModel.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded1 = this.hmjson.encodeToString(this.toEncode1, SerialNameModel);
          this.toDecode1 = this.encoded1;
        });

        Text(`Case 2 result: ${this.encoded2}`);

        Button() {
          Text('Case 2: serialize via SerialNameModel | undefined.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded2 = this.hmjson.encodeToString(this.toEncode1, [SerialNameModel, 'undefined']);
          this.toDecode2 = this.encoded2;
        });

        Text(`Case 3 result: ${this.encoded3}`);

        Button() {
          Text('Case 3: serialize via Person.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded3 = this.hmjson.encodeToString(this.toEncode1, Person);
          this.toDecode3 = this.encoded3;
        });

        Text(`Case 4 result: ${this.encoded4}`);

        Button() {
          Text('Case 4: serialize via Person | undefined.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded4 = this.hmjson.encodeToString(this.toEncode1, [Person, 'undefined']);
          this.toDecode4 = this.encoded4;
        });

        Text(`Case 101 result: ${jsonStringifyCompat(this.decoded1)}`);

        Button() {
          Text('Case 101: deserialize via SerialNameModel.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded1 = this.hmjson.decodeFromString(this.toDecode1, SerialNameModel);
        });

        Text(`Case 102 result: ${jsonStringifyCompat(this.decoded2)}`);

        Button() {
          Text('Case 102: deserialize via SerialNameModel | undefined.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded2 = this.hmjson.decodeFromString(this.toDecode2, [SerialNameModel, 'undefined']);
        });

        Text(`Case 103 result: ${jsonStringifyCompat(this.decoded3)}`);

        Button() {
          Text('Case 103: deserialize via Person.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded3 = this.hmjson.decodeFromString(this.toDecode3, Person);
        });

        Text(`Case 104 result: ${jsonStringifyCompat(this.decoded4)}`);

        Button() {
          Text('Case 104: deserialize via Person | undefined.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded4 = this.hmjson.decodeFromString(this.toDecode4, [Person, 'undefined']);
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