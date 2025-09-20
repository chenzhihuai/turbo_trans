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
import { GroupOwner } from 'sampleentry/ets/model/GroupOwner';
import { Person } from 'sampleentry/ets/model/Person';
import { PersonWithDefaults } from 'sampleentry/ets/model/PersonWithDefaults';
import { Child } from 'sampleentry/ets/model/polymorphic/Child';
import { ChildWithAdditionalGenericParameter } from 'sampleentry/ets/model/polymorphic/ChildWithAdditionalGenericParameter';
import { Grandchild } from 'sampleentry/ets/model/polymorphic/Grandchild';
import { GrandchildThatRemovedGenericParameter } from 'sampleentry/ets/model/polymorphic/GrandchildThatRemovedGenericParameter';
import { Root } from 'sampleentry/ets/model/polymorphic/Root';
import { jsonStringifyCompat } from '../util/JSONCompat';

/**
 * Hilog tag used in this page.
 */
const TAG = 'Polymorphic Example';

@Entry
@ComponentV2
struct PolymorphicExample {
  @Local encoded1: string | undefined;
  @Local encoded2: string | undefined;
  @Local encoded3: string | undefined;
  @Local encoded4: string | undefined;
  @Local encoded5: string | undefined;
  @Local encoded6: string | undefined;
  @Local encoded7: string | undefined;
  @Local decoded1: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded2: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded3: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded4: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded5: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded6: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded7: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded8: GroupOwner<PersonWithDefaults, Person> | undefined;
  @Local decoded9: GroupOwner<PersonWithDefaults, Person> | undefined;
  private readonly hmjson = this.buildHmjson();
  private readonly toEncode1: Root = this.createToEncode1();
  private readonly toEncode2: Root = this.createToEncode2();
  private readonly toEncode3: Root = this.createToEncode3();
  private readonly toEncode4: Root = this.createToEncode4();
  private readonly toEncode5: Root = this.createToEncode5();
  private readonly toDecode1: string = this.getToDecode1();
  private readonly toDecode2: string = this.getToDecode2();
  private readonly toDecode3: string = this.getToDecode3();
  private readonly toDecode4: string = this.getToDecode4();
  private readonly toDecode5: string = this.getToDecode5();
  private readonly toDecode6: string = this.getToDecode6();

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

  private createToEncode1(): Root {
    return new Root(true);
  }

  private createToEncode2(): Root {
    return new Child(true, 40);
  }

  private createToEncode3(): Root {
    return new ChildWithAdditionalGenericParameter<Person>(false, this.createPerson());
  }

  private createToEncode4(): Root {
    return new Grandchild(true, 20, 'Wow!');
  }

  private createToEncode5(): Root {
    return new GrandchildThatRemovedGenericParameter(false, this.createPerson(), 3_000_000n);
  }

  private createPerson(): Person {
    return new Person(true, 22, 'He Jiyuan', 1_000_000n);
  }

  private getToDecode1(): string {
    return '{"rootProperty":true}';
  }

  private getToDecode2(): string {
    return '{"polymorphic_type":"invalid type mark","rootProperty":true}';
  }

  private getToDecode3(): string {
    return '{"polymorphic_type":"hmserializationsample/ets/model/polymorphic/Root/Root.class","rootProperty":true}';
  }

  private getToDecode4(): string {
    return '{"polymorphic_type":"hmserializationsample/ets/model/polymorphic/Child/Child.class","rootProperty":true,"childProperty":40.0}';
  }

  private getToDecode5(): string {
    return '{"polymorphic_type":"hmserializationsample/ets/model/polymorphic/Grandchild/Grandchild.class","rootProperty":true,"childProperty":20.0,"grandchildProperty":"Wow!"}';
  }

  private getToDecode6(): string {
    return '{"polymorphic_type":"hmserializationsample/ets/model/polymorphic/GrandchildThatRemovedGenericParameter/GrandchildThatRemovedGenericParameter.class","rootProperty":false,"childWithAdditionalGenericParameterProperty":{"gender":true,"age":22.0,"name":"He Jiyuan","money":1000000},"grandChildThatRemovedGenericParameterProperty":3000000}';
  }

  build() {
    Scroll() {
      Column({ space: 10 }) {
        Text(`Case 1 result: ${this.encoded1}`);

        Button() {
          Text('Case 1: serialize Root via Root type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded1 = this.hmjson.encodeToString(this.toEncode1, Root);
        });

        Text(`Case 2 result: ${this.encoded2}`);

        Button() {
          Text('Case 2: serialize Child via Root type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded2 = this.hmjson.encodeToString(this.toEncode2, Root);
        });

        Text(`Case 3 result: ${this.encoded3}`);

        Button() {
          Text('Case 3: serialize ChildWithAdditionalGenericParameter via Root type, will crash.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded3 = this.hmjson.encodeToString(this.toEncode3, Root);
        });

        Text(`Case 4 result: ${this.encoded4}`);

        Button() {
          Text('Case 4: serialize Grandchild via Root type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded4 = this.hmjson.encodeToString(this.toEncode4, Root);
        });

        Text(`Case 5 result: ${this.encoded5}`);

        Button() {
          Text('Case 5: serialize GrandchildThatRemovedGenericParameter via Root type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded5 = this.hmjson.encodeToString(this.toEncode5, Root);
        });

        Text(`Case 6 result: ${this.encoded6}`);

        Button() {
          Text('Case 6: serialize Grandchild via Child type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded6 = this.hmjson.encodeToString(this.toEncode4, Child);
        });

        Text(`Case 7 result: ${this.encoded7}`);

        Button() {
          Text('Case 7: serialize Grandchild via Grandchild type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.encoded7 = this.hmjson.encodeToString(this.toEncode4, Grandchild);
        });

        Text(`Case 101 result: ${jsonStringifyCompat(this.decoded1)}`);

        Button() {
          Text('Case 101: deserialize Root without polymorphic type mark via Root type, will crash.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded1 = this.hmjson.decodeFromString(this.toDecode1, Root);
        });

        Text(`Case 102 result: ${jsonStringifyCompat(this.decoded2)}`);

        Button() {
          Text('Case 102: deserialize Root with invalid polymorphic type mark via Root type, will crash.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded2 = this.hmjson.decodeFromString(this.toDecode2, Root);
        });

        Text(`Case 103 result: ${jsonStringifyCompat(this.decoded3)}`);

        Button() {
          Text('Case 103: deserialize Root via Root type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded3 = this.hmjson.decodeFromString(this.toDecode3, Root);
        });

        Text(`Case 104 result: ${jsonStringifyCompat(this.decoded4)}`);

        Button() {
          Text('Case 104: deserialize Child via Root type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded4 = this.hmjson.decodeFromString(this.toDecode4, Root);
        });

        Text(`Case 105 result: ${jsonStringifyCompat(this.decoded5)}`);

        Button() {
          Text('Case 105: deserialize Grandchild via Root type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded5 = this.hmjson.decodeFromString(this.toDecode5, Root);
        });

        Text(`Case 106 result: ${jsonStringifyCompat(this.decoded6)}`);

        Button() {
          Text('Case 106: deserialize GrandchildThatRemovedGenericParameter via Root type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded6 = this.hmjson.decodeFromString(this.toDecode6, Root);
        });

        Text(`Case 107 result: ${jsonStringifyCompat(this.decoded7)}`);

        Button() {
          Text('Case 107: deserialize Grandchild via Child type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded7 = this.hmjson.decodeFromString(this.toDecode5, Child);
        });

        Text(`Case 108 result: ${jsonStringifyCompat(this.decoded8)}`);

        Button() {
          Text('Case 108: deserialize Grandchild via Grandchild type.')
            .myTextStyle();
        }
        .myButtonStyle()
        .onClick(() => {
          this.decoded8 = this.hmjson.decodeFromString(this.toDecode5, Grandchild);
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