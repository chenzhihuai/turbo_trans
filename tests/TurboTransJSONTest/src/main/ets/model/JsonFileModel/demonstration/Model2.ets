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
  public p0: undefined;
  public p1: undefined = undefined;
  public p2: null;
  public p3: null = null;
  public p4: boolean;
  public p5: boolean = true;
  public p6: number;
  public p7: number = 666;
  public p8: string;
  public p9: string = '恭喜发财';
  public p10: bigint;
  public p11: bigint = 999n;
  public p12: Person;
  public p13: Person = new Person(true, 18, 'good', 1000n);
  public p14: Person[];
  public p15: Person[] = [];
  public p16: Set<Person>;
  public p17: Set<Person> = new Set();
  public p18: Map<string, Person>;
  public p19: Map<string, Person> = new Map();
  public p20: string | undefined;
  public p21: string | undefined = 'ok';
  public p22: string | null;
  public p23: string | null = 'amazing';
  public p24: null | undefined;
  public p25: null | undefined = null;
  public p26: undefined | null | boolean | number | string | bigint | Person;
  public p27: undefined | null | boolean | number | string | bigint | Person = 3000n;
  @SerialName({ name: '28' })
  public p28: string;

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
