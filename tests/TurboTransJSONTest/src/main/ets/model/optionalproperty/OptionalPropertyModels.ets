/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
import { Serializable } from '@hadss/turbo-trans-core';

@Serializable({ deserializationMode: 'performance' })
export class Mate {
  public name: string;

  constructor(name: string) {
    this.name = name;
  }
}

export class BaseOptionalPropertyModel {
  // `Mate` and its variations
  public prop0: Mate;
  public prop1: Mate | undefined;
  public prop2: Mate | null;
  public prop3: Mate | undefined | null;
  public prop10?: Mate;
  public prop11?: Mate | undefined;
  public prop12?: Mate | null;
  public prop13?: Mate | undefined | null;
  // `Array<Mate>` and its variations
  public prop100: Array<Mate>;
  public prop101: Array<Mate> | undefined;
  public prop102: Array<Mate> | null;
  public prop103: Array<Mate> | undefined | null;
  public prop110?: Array<Mate>;
  public prop111?: Array<Mate> | undefined;
  public prop112?: Array<Mate> | null;
  public prop113?: Array<Mate> | undefined | null;
  // `Array<Array<Mate>>` and its variations
  public prop200: Array<Array<Mate>>;
  public prop201: Array<Array<Mate>> | undefined;
  public prop202: Array<Array<Mate>> | null;
  public prop203: Array<Array<Mate>> | undefined | null;
  public prop210?: Array<Array<Mate>>;
  public prop211?: Array<Array<Mate>> | undefined;
  public prop212?: Array<Array<Mate>> | null;
  public prop213?: Array<Array<Mate>> | undefined | null;
  // `(Mate | Array<Mate>)` and its variations
  public prop300: (Mate | Array<Mate>);
  public prop301: (Mate | Array<Mate>) | undefined;
  public prop302: (Mate | Array<Mate>) | null;
  public prop303: (Mate | Array<Mate>) | undefined | null;
  public prop310?: (Mate | Array<Mate>);
  public prop311?: (Mate | Array<Mate>) | undefined;
  public prop312?: (Mate | Array<Mate>) | null;
  public prop313?: (Mate | Array<Mate>) | undefined | null;

  constructor(
    prop0: Mate,
    prop1: Mate | undefined,
    prop2: Mate | null,
    prop3: Mate | undefined | null,
    prop10: Mate | undefined,
    prop11: Mate | undefined,
    prop12: Mate | null | undefined,
    prop13: Mate | undefined | null,
    prop100: Array<Mate>,
    prop101: Array<Mate> | undefined,
    prop102: Array<Mate> | null,
    prop103: Array<Mate> | undefined | null,
    prop110: Array<Mate> | undefined,
    prop111: Array<Mate> | undefined,
    prop112: Array<Mate> | null | undefined,
    prop113: Array<Mate> | undefined | null,
    prop200: Array<Array<Mate>>,
    prop201: Array<Array<Mate>> | undefined,
    prop202: Array<Array<Mate>> | null,
    prop203: Array<Array<Mate>> | undefined | null,
    prop210: Array<Array<Mate>> | undefined,
    prop211: Array<Array<Mate>> | undefined,
    prop212: Array<Array<Mate>> | null | undefined,
    prop213: Array<Array<Mate>> | undefined | null,
    prop300: (Mate | Array<Mate>),
    prop301: (Mate | Array<Mate>) | undefined,
    prop302: (Mate | Array<Mate>) | null,
    prop303: (Mate | Array<Mate>) | undefined | null,
    prop310: (Mate | Array<Mate>) | undefined,
    prop311: (Mate | Array<Mate>) | undefined,
    prop312: (Mate | Array<Mate>) | null | undefined,
    prop313: (Mate | Array<Mate>) | undefined | null
  ) {
    this.prop0 = prop0;
    this.prop1 = prop1;
    this.prop2 = prop2;
    this.prop3 = prop3;
    this.prop10 = prop10;
    this.prop11 = prop11;
    this.prop12 = prop12;
    this.prop13 = prop13;
    this.prop100 = prop100;
    this.prop101 = prop101;
    this.prop102 = prop102;
    this.prop103 = prop103;
    this.prop110 = prop110;
    this.prop111 = prop111;
    this.prop112 = prop112;
    this.prop113 = prop113;
    this.prop200 = prop200;
    this.prop201 = prop201;
    this.prop202 = prop202;
    this.prop203 = prop203;
    this.prop210 = prop210;
    this.prop211 = prop211;
    this.prop212 = prop212;
    this.prop213 = prop213;
    this.prop300 = prop300;
    this.prop301 = prop301;
    this.prop302 = prop302;
    this.prop303 = prop303;
    this.prop310 = prop310;
    this.prop311 = prop311;
    this.prop312 = prop312;
    this.prop313 = prop313;
  }
}

@Serializable({ deserializationMode: 'performance' })
export class PerfOptionalPropertyModel extends BaseOptionalPropertyModel {
}

@Serializable({ deserializationMode: 'strict' })
export class StrictOptionalPropertyModel extends BaseOptionalPropertyModel {
}