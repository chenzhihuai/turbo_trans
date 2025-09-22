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
import { ModelWithUndefinedProperty } from 'sampleentry/ets/model/ModelWithUndefinedProperty';
import { ModelWithUndefinedUnionTypeProperty } from 'sampleentry/ets/model/ModelWithUndefinedUnionTypeProperty';
import { Person } from 'sampleentry/ets/model/Person';
import { SerialNameModel } from 'sampleentry/ets/model/SerialNameModel';
import { jsonStringifyCompat } from '../util/JSONCompat';

/**
 * Hilog tag used in this page.
 */
const TAG = 'Undefined Example';

@Entry
@ComponentV2
struct UndefinedExample {
  // todo by 叶宁 修改为测试用例
  @Local encoded1: string | undefined;
  @Local encoded2: string | undefined;
  @Local encoded3: string | undefined;
  @Local encoded4: string | undefined;
  @Local decoded1: SerialNameModel | undefined;
  @Local decoded2: SerialNameModel | undefined;
  @Local decoded3: Person | undefined;
  @Local decoded4: Person | undefined;
  @Local decoded5: Person | undefined;
  @Local decoded6: Person | undefined;
  @Local decoded7: Person | undefined;
  @Local decoded8: Person | undefined;
  private readonly hmjson = this.buildHmjson();
  private readonly toEncode1 = new ModelWithUndefinedProperty(undefined);
  private readonly toEncode2 = this.createToEncoder2();
  private toDecode1: string = 'null';
  private toDecode2: string = 'null';
  private toDecode3: string = '{}';
  private toDecode4: string = '{"property":null}';
  private toDecode5: string = '{"property":"null"}';
  private toDecode6: string = '{}';
  private toDecode7: string = '{"property":null}';
  private toDecode8: string = '{"property":"null"}';

  private createToEncoder2(): ModelWithUndefinedUnionTypeProperty {
    const result = new ModelWithUndefinedUnionTypeProperty();
    result.property = undefined;
    return result;
  }

  private buildHmjson(): IHMJSON {
    return HMJSON;
  }

  build() {
    Scroll() {
      Column({ space: 10 }) {
        Text(`Case 1 result: ${this.encoded1}`);

        Button() {
          Text('Case 1: serialize undefined via undefined, should be "null".')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded1 = this.hmjson.encodeToString(undefined, 'undefined');
        });

        Text(`Case 2 result: ${this.encoded2}`);

        Button() {
          Text('Case 2: serialize undefined via string | undefined, will be "null".')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded2 = this.hmjson.encodeToString(undefined, ['string', 'undefined']);
        });

        Text(`Case 3 result: ${this.encoded3}`);

        Button() {
          Text('Case 3: serialize ModelWithUndefinedProperty, will be "{}".')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded3 = this.hmjson.encodeToString(this.toEncode1, ModelWithUndefinedProperty);
        });

        Text(`Case 4 result: ${this.encoded4}`);

        Button() {
          Text('Case 4: serialize ModelWithUndefinedUnionTypeProperty, will be "{}".')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded4 = this.hmjson.encodeToString(this.toEncode2, ModelWithUndefinedUnionTypeProperty);
        });

        Text(`Case 101 result: ${jsonStringifyCompat(this.decoded1)}`);

        Button() {
          Text('Case 101: deserialize "null" via undefined, will be undefined.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded1 = this.hmjson.decodeFromString(this.toDecode1, 'undefined');
        });

        Text(`Case 102 result: ${jsonStringifyCompat(this.decoded2)}`);

        Button() {
          Text('Case 102: deserialize "null" via string | undefined.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded2 = this.hmjson.decodeFromString(this.toDecode2, ['string', 'undefined']);
        });

        Text(`Case 103 result: ${jsonStringifyCompat(this.decoded3)}`);

        Button() {
          Text('Case 103: deserialize "{}" via ModelWithUndefinedProperty, will be {property: undefined}.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded3 = this.hmjson.decodeFromString(this.toDecode3, ModelWithUndefinedProperty);
        });

        Text(`Case 104 result: ${jsonStringifyCompat(this.decoded4)}`);

        Button() {
          Text('Case 104: deserialize "{\"property\":null}" via ModelWithUndefinedProperty, will be {property: undefined}.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded4 = this.hmjson.decodeFromString(this.toDecode4, ModelWithUndefinedProperty);
        });

        Text(`Case 105 result: ${jsonStringifyCompat(this.decoded5)}`);

        Button() {
          Text('Case 105: deserialize "{\"property\":\"null\"}" via ModelWithUndefinedProperty, will crash.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded5 = this.hmjson.decodeFromString(this.toDecode5, ModelWithUndefinedProperty);
        });

        Text(`Case 106 result: ${jsonStringifyCompat(this.decoded6)}`);

        Button() {
          Text('Case 106: deserialize "{}" via ModelWithUndefinedUnionTypeProperty, will be {property: "Hello world"}.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded6 = this.hmjson.decodeFromString(this.toDecode6, ModelWithUndefinedUnionTypeProperty);
        });

        Text(`Case 107 result: ${jsonStringifyCompat(this.decoded7)}`);

        Button() {
          Text('Case 107: deserialize "{\"property\":null}" via ModelWithUndefinedUnionTypeProperty, will be {property: undefined}.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded7 = this.hmjson.decodeFromString(this.toDecode7, ModelWithUndefinedUnionTypeProperty);
        });

        Text(`Case 108 result: ${jsonStringifyCompat(this.decoded8)}`);

        Button() {
          Text('Case 108: deserialize "{\"property\":\"null\"}" via ModelWithUndefinedUnionTypeProperty, will be {property: "null"}.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded8 = this.hmjson.decodeFromString(this.toDecode8, ModelWithUndefinedUnionTypeProperty);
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