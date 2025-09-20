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

import { serializersModule, UnionTypeKey } from '@hadss/hmserialization-core';
import { IHMJSON, json } from '@hadss/hmserialization-json';
import { Person } from 'sampleentry/ets/model/Person';
import { Child } from 'sampleentry/ets/model/polymorphic/Child';
import { ChildWithAdditionalGenericParameter } from 'sampleentry/ets/model/polymorphic/ChildWithAdditionalGenericParameter';
import { Grandchild } from 'sampleentry/ets/model/polymorphic/Grandchild';
import { GrandchildThatRemovedGenericParameter } from 'sampleentry/ets/model/polymorphic/GrandchildThatRemovedGenericParameter';
import { Root } from 'sampleentry/ets/model/polymorphic/Root';
import { jsonStringifyCompat } from '../util/JSONCompat';

/**
 * Hilog tag used in this page.
 */
const TAG = 'Union type Example';
type PurePrimitiveUnionType = undefined | null | boolean | number | string | bigint;
const purePrimitiveUnionTypeKey: UnionTypeKey<PurePrimitiveUnionType> =
  ['undefined', 'null', 'boolean', 'number', 'string', 'bigint'];
type PureClassUnionType = Person | Root;
const pureClassUnionTypeKey = [Person, Root];
type MixedUnionType = PurePrimitiveUnionType | PureClassUnionType;
const mixedUnionTypeKey = [...purePrimitiveUnionTypeKey, ...pureClassUnionTypeKey];

@Entry
@ComponentV2
struct UnionTypeExample {
  @Local encoded1: string | undefined;
  @Local encoded2: string | undefined;
  @Local encoded3: string | undefined;
  @Local encoded4: string | undefined;
  @Local encoded5: string | undefined;
  @Local encoded6: string | undefined;
  @Local encoded7: string | undefined;
  @Local encoded8: string | undefined;
  @Local encoded9: string | undefined;
  @Local encoded10: string | undefined;
  @Local encoded11: string | undefined;
  @Local encoded12: string | undefined;
  @Local encoded13: string | undefined;
  @Local encoded14: string | undefined;
  @Local encoded15: string | undefined;
  @Local encoded16: string | undefined;
  @Local encoded17: string | undefined;
  @Local encoded18: string | undefined;
  @Local decoded1: PurePrimitiveUnionType | undefined;
  @Local decoded2: PurePrimitiveUnionType | undefined;
  @Local decoded3: PurePrimitiveUnionType | undefined;
  @Local decoded4: PurePrimitiveUnionType | undefined;
  @Local decoded5: PurePrimitiveUnionType | undefined;
  @Local decoded6: PurePrimitiveUnionType | undefined;
  @Local decoded7: PureClassUnionType | undefined;
  @Local decoded8: PureClassUnionType | undefined;
  @Local decoded9: PureClassUnionType | undefined;
  @Local decoded10: MixedUnionType | undefined;
  @Local decoded11: MixedUnionType | undefined;
  @Local decoded12: MixedUnionType | undefined;
  @Local decoded13: MixedUnionType | undefined;
  @Local decoded14: MixedUnionType | undefined;
  @Local decoded15: MixedUnionType | undefined;
  @Local decoded16: MixedUnionType | undefined;
  @Local decoded17: MixedUnionType | undefined;
  @Local decoded18: MixedUnionType | undefined;
  private readonly hmjson = this.buildHmjson();
  private readonly toEncode1: PurePrimitiveUnionType = undefined;
  private readonly toEncode2: PurePrimitiveUnionType = null;
  private readonly toEncode3: PurePrimitiveUnionType = true;
  private readonly toEncode4: PurePrimitiveUnionType = 666;
  private readonly toEncode5: PurePrimitiveUnionType = 'Hello World';
  private readonly toEncode6: PurePrimitiveUnionType = 888n;
  private readonly toEncode7: PureClassUnionType = new Person(true, 16, 'Hu Tao', 1_000_000n);
  private readonly toEncode8: PureClassUnionType = new Root(true);
  private readonly toEncode9: PureClassUnionType = new Child(true, 16);
  private readonly toEncode10: MixedUnionType = undefined;
  private readonly toEncode11: MixedUnionType = null;
  private readonly toEncode12: MixedUnionType = true;
  private readonly toEncode13: MixedUnionType = 666;
  private readonly toEncode14: MixedUnionType = 'Hello World';
  private readonly toEncode15: MixedUnionType = 888n;
  private readonly toEncode16: MixedUnionType = new Person(true, 16, 'Hu Tao', 1_000_000n);
  private readonly toEncode17: MixedUnionType = new Root(true);
  private readonly toEncode18: MixedUnionType = new Child(true, 16);
  private toDecode1: string = '';
  private toDecode2: string = '';
  private toDecode3: string = '';
  private toDecode4: string = '';
  private toDecode5: string = '';
  private toDecode6: string = '';
  private toDecode7: string = '';
  private toDecode8: string = '';
  private toDecode9: string = '';
  private toDecode10: string = '';
  private toDecode11: string = '';
  private toDecode12: string = '';
  private toDecode13: string = '';
  private toDecode14: string = '';
  private toDecode15: string = '';
  private toDecode16: string = '';
  private toDecode17: string = '';
  private toDecode18: string = '';

  private buildHmjson(): IHMJSON {
    return json({
      serializersModule: serializersModule(builder => {
        builder.polymorphic<Root, Child>(Root, Child);
        builder.polymorphic<Root, ChildWithAdditionalGenericParameter<ESObject>>(
          Root, ChildWithAdditionalGenericParameter);
        builder.polymorphic<Child, Grandchild>(Child, Grandchild);
        builder.polymorphic<ChildWithAdditionalGenericParameter<ESObject>, GrandchildThatRemovedGenericParameter>(
          ChildWithAdditionalGenericParameter, GrandchildThatRemovedGenericParameter);
      })
    });
  }

  build() {
    Scroll() {
      Column({ space: 10 }) {
        Text(`Case 1 result: ${this.encoded1}`);

        Button() {
          Text('Case 1: serialize undefined via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded1 = this.hmjson.encodeToString(this.toEncode1, purePrimitiveUnionTypeKey);
          this.toDecode1 = this.encoded1;
        });

        Text(`Case 2 result: ${this.encoded2}`);

        Button() {
          Text('Case 2: serialize null via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded2 = this.hmjson.encodeToString(this.toEncode2, purePrimitiveUnionTypeKey);
          this.toDecode2 = this.encoded2;
        });

        Text(`Case 3 result: ${this.encoded3}`);

        Button() {
          Text('Case 3: serialize boolean via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded3 = this.hmjson.encodeToString(this.toEncode3, purePrimitiveUnionTypeKey);
          this.toDecode3 = this.encoded3;
        });

        Text(`Case 4 result: ${this.encoded4}`);

        Button() {
          Text('Case 4: serialize number via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded4 = this.hmjson.encodeToString(this.toEncode4, purePrimitiveUnionTypeKey);
          this.toDecode4 = this.encoded4;
        });

        Text(`Case 5 result: ${this.encoded5}`);

        Button() {
          Text('Case 5: serialize string via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded5 = this.hmjson.encodeToString(this.toEncode5, purePrimitiveUnionTypeKey);
          this.toDecode5 = this.encoded5;
        });

        Text(`Case 6 result: ${this.encoded6}`);

        Button() {
          Text('Case 6: serialize bigint via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded6 = this.hmjson.encodeToString(this.toEncode6, purePrimitiveUnionTypeKey);
          this.toDecode6 = this.encoded6;
        });

        Text(`Case 7 result: ${this.encoded7}`);

        Button() {
          Text('Case 7: serialize Person via PureClassUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded7 = this.hmjson.encodeToString(this.toEncode7, pureClassUnionTypeKey);
          this.toDecode7 = this.encoded7;
        });

        Text(`Case 8 result: ${this.encoded8}`);

        Button() {
          Text('Case 8: serialize Root via PureClassUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded8 = this.hmjson.encodeToString(this.toEncode8, pureClassUnionTypeKey);
          this.toDecode8 = this.encoded8;
        });

        Text(`Case 9 result: ${this.encoded9}`);

        Button() {
          Text('Case 9: serialize Child via PureClassUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded9 = this.hmjson.encodeToString(this.toEncode9, pureClassUnionTypeKey);
          this.toDecode9 = this.encoded9;
        });

        Text(`Case 10 result: ${this.encoded10}`);

        Button() {
          Text('Case 10: serialize undefined via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded10 = this.hmjson.encodeToString(this.toEncode10, mixedUnionTypeKey);
          this.toDecode10 = this.encoded10;
        });

        Text(`Case 11 result: ${this.encoded11}`);

        Button() {
          Text('Case 11: serialize null via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded11 = this.hmjson.encodeToString(this.toEncode11, mixedUnionTypeKey);
          this.toDecode11 = this.encoded11;
        });

        Text(`Case 12 result: ${this.encoded12}`);

        Button() {
          Text('Case 12: serialize boolean via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded12 = this.hmjson.encodeToString(this.toEncode12, mixedUnionTypeKey);
          this.toDecode12 = this.encoded12;
        });

        Text(`Case 13 result: ${this.encoded13}`);

        Button() {
          Text('Case 13: serialize number via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded13 = this.hmjson.encodeToString(this.toEncode13, mixedUnionTypeKey);
          this.toDecode13 = this.encoded13;
        });

        Text(`Case 14 result: ${this.encoded14}`);

        Button() {
          Text('Case 14: serialize string via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded14 = this.hmjson.encodeToString(this.toEncode14, mixedUnionTypeKey);
          this.toDecode14 = this.encoded14;
        });

        Text(`Case 15 result: ${this.encoded15}`);

        Button() {
          Text('Case 15: serialize bigint via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded15 = this.hmjson.encodeToString(this.toEncode15, mixedUnionTypeKey);
          this.toDecode15 = this.encoded15;
        });

        Text(`Case 16 result: ${this.encoded16}`);

        Button() {
          Text('Case 16: serialize Person via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded16 = this.hmjson.encodeToString(this.toEncode16, mixedUnionTypeKey);
          this.toDecode16 = this.encoded16;
        });

        Text(`Case 17 result: ${this.encoded17}`);

        Button() {
          Text('Case 17: serialize Root via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded17 = this.hmjson.encodeToString(this.toEncode17, mixedUnionTypeKey);
          this.toDecode17 = this.encoded17;
        });

        Text(`Case 18 result: ${this.encoded18}`);

        Button() {
          Text('Case 18: serialize Child via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded18 = this.hmjson.encodeToString(this.toEncode18, mixedUnionTypeKey);
          this.toDecode18 = this.encoded18;
        });

        Text(`Case 101 result: ${jsonStringifyCompat(this.decoded1)}`);

        Button() {
          Text('Case 101: deserialize undefined via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded1 = this.hmjson.decodeFromString(this.toDecode1, purePrimitiveUnionTypeKey);
        });

        Text(`Case 102 result: ${jsonStringifyCompat(this.decoded2)}`);

        Button() {
          Text('Case 102: deserialize null via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded2 = this.hmjson.decodeFromString(this.toDecode2, purePrimitiveUnionTypeKey);
        });

        Text(`Case 103 result: ${jsonStringifyCompat(this.decoded3)}`);

        Button() {
          Text('Case 103: deserialize boolean via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded3 = this.hmjson.decodeFromString(this.toDecode3, purePrimitiveUnionTypeKey);
        });

        Text(`Case 104 result: ${jsonStringifyCompat(this.decoded4)}`);

        Button() {
          Text('Case 104: deserialize number via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded4 = this.hmjson.decodeFromString(this.toDecode4, purePrimitiveUnionTypeKey);
        });

        Text(`Case 105 result: ${jsonStringifyCompat(this.decoded5)}`);

        Button() {
          Text('Case 105: deserialize string via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded5 = this.hmjson.decodeFromString(this.toDecode5, purePrimitiveUnionTypeKey);
        });

        Text(`Case 106 result: ${jsonStringifyCompat(this.decoded6)}`);

        Button() {
          Text('Case 106: deserialize bigint via PurePrimitiveUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded6 = this.hmjson.decodeFromString(this.toDecode6, purePrimitiveUnionTypeKey);
        });

        Text(`Case 107 result: ${jsonStringifyCompat(this.decoded7)}`);

        Button() {
          Text('Case 107: deserialize Person via PureClassUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded7 = this.hmjson.decodeFromString(this.toDecode7, pureClassUnionTypeKey);
        });

        Text(`Case 108 result: ${jsonStringifyCompat(this.decoded8)}`);

        Button() {
          Text('Case 108: deserialize Root via PureClassUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded8 = this.hmjson.decodeFromString(this.toDecode8, pureClassUnionTypeKey);
        });

        Text(`Case 109 result: ${jsonStringifyCompat(this.decoded9)}`);

        Button() {
          Text('Case 109: deserialize Child via PureClassUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded9 = this.hmjson.decodeFromString(this.toDecode9, pureClassUnionTypeKey);
        });

        Text(`Case 110 result: ${jsonStringifyCompat(this.decoded10)}`);

        Button() {
          Text('Case 110: deserialize undefined via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded10 = this.hmjson.decodeFromString(this.toDecode10, mixedUnionTypeKey);
        });

        Text(`Case 111 result: ${jsonStringifyCompat(this.decoded11)}`);

        Button() {
          Text('Case 111: deserialize null via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded11 = this.hmjson.decodeFromString(this.toDecode11, mixedUnionTypeKey);
        });

        Text(`Case 112 result: ${jsonStringifyCompat(this.decoded12)}`);

        Button() {
          Text('Case 112: deserialize boolean via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded12 = this.hmjson.decodeFromString(this.toDecode12, mixedUnionTypeKey);
        });

        Text(`Case 113 result: ${jsonStringifyCompat(this.decoded13)}`);

        Button() {
          Text('Case 113: deserialize number via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded13 = this.hmjson.decodeFromString(this.toDecode13, mixedUnionTypeKey);
        });

        Text(`Case 114 result: ${jsonStringifyCompat(this.decoded14)}`);

        Button() {
          Text('Case 114: deserialize string via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded14 = this.hmjson.decodeFromString(this.toDecode14, mixedUnionTypeKey);
        });

        Text(`Case 115 result: ${jsonStringifyCompat(this.decoded15)}`);

        Button() {
          Text('Case 115: deserialize bigint via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded15 = this.hmjson.decodeFromString(this.toDecode15, mixedUnionTypeKey);
        });

        Text(`Case 116 result: ${jsonStringifyCompat(this.decoded16)}`);

        Button() {
          Text('Case 116: deserialize Person via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded16 = this.hmjson.decodeFromString(this.toDecode16, mixedUnionTypeKey);
        });

        Text(`Case 117 result: ${jsonStringifyCompat(this.decoded17)}`);

        Button() {
          Text('Case 117: deserialize Root via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded17 = this.hmjson.decodeFromString(this.toDecode17, mixedUnionTypeKey);
        });

        Text(`Case 118 result: ${jsonStringifyCompat(this.decoded18)}`);

        Button() {
          Text('Case 118: deserialize Child via MixedUnionType.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded18 = this.hmjson.decodeFromString(this.toDecode18, mixedUnionTypeKey);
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