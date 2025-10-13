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
import { Serializable, SerialName } from '@hadss/turbo-trans-core';
import { Person } from '../../Person';

/**
 * @brief Model2.
 * Demonstrates:
 *   1、How to handle default value in performance/strict deserialization.
 *   2、How to handle required property in performance/strict deserialization.
 *   3、How to handle non-negative integer element name when build serial descriptor.
 *   4、Introduce the new OptionalSerializer and NullableSerializer.
 *   5、`isOptional` property is deprecated when building serial descriptor.
 */
@Serializable()
export class Model2 {
  // @终宇飞:
  // @SerialName、@Required、@Transient的处理没有改变， 这里没有体现.
  // 类的泛型的处理没有改变，这里也没有体现.
  p0: undefined;
  p1: undefined = undefined;
  p2: null;
  p3: null = null;
  p4: boolean;
  p5: boolean = true;
  p6: number;
  p7: number = 666;
  p8: string;
  p9: string = '恭喜发财';
  p10: bigint;
  p11: bigint = 999n;
  p12: Person;
  p13: Person = new Person(true, 18, 'good', 1000n);
  p14: Person[];
  p15: Person[] = [];
  p16: Set<Person>;
  p17: Set<Person> = new Set();
  p18: Map<string, Person>;
  p19: Map<string, Person> = new Map();
  p20: string | undefined;
  p21: string | undefined = 'ok';
  p22: string | null;
  p23: string | null = 'amazing';
  p24: null | undefined;
  p25: null | undefined = null;
  p26: undefined | null | boolean | number | string | bigint | Person;
  p27: undefined | null | boolean | number | string | bigint | Person = 3000n;
  @SerialName({ name: '28' })
  p28: string;

  constructor(
    p2: null,
    p4: boolean,
    p6: number,
    p8: string,
    p10: bigint,
    p12: Person,
    p14: Person[],
    p16: Set<Person>,
    p18: Map<string, Person>,
    p22: string | null,
    p28: string,
  ) {
    this.p2 = p2;
    this.p4 = p4;
    this.p6 = p6;
    this.p8 = p8;
    this.p10 = p10;
    this.p12 = p12;
    this.p14 = p14;
    this.p16 = p16;
    this.p18 = p18;
    this.p22 = p22;
    this.p28 = p28;
  }
}
