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
import { describe, expect, it } from '@ohos/hypium';
import { json } from '@hadss/turbo-trans-json';
import { SourceReusableModel } from 'turbotransjsontest/ets/model/disablesourcereuse/SourceReusableModel';

export default function DisableSourceReuseTest() {
  describe('DisableSourceReuseTest', () => {
    const enableSourceReuseJson = json({ disableObjectReuse: false });
    const disableSourceReuseJson = json({ disableObjectReuse: true });
    const source = new SimulateObservedV2SourceReusableModel(true, 33.3, 'My Name', 888n);

    it('encodeSource_enableSourceReuse_willGetUnexpectedResult', 0, () => {
      const encoded = enableSourceReuseJson.encodeToString(source, SourceReusableModel);
      expect(encoded).not().assertContain('"gender":');
      expect(encoded).not().assertContain('"age":');
      expect(encoded).not().assertContain('"name":');
      expect(encoded).not().assertContain('"money":');
      expect(encoded).assertContain('"__ob_gender":true');
      expect(encoded).assertContain('"__ob_age":33.3');
      expect(encoded).assertContain('"__ob_name":"My Name"');
      expect(encoded).assertContain('"__ob_money":888');
    });

    it('encodeSource_disableSourceReuse_willGetCorrectResult', 0, () => {
      const encoded = disableSourceReuseJson.encodeToString(source, SourceReusableModel);
      expect(encoded).assertContain('"gender":true');
      expect(encoded).assertContain('"age":33.3');
      expect(encoded).assertContain('"name":"My Name"');
      expect(encoded).assertContain('"money":888');
    });

  });
}

class SimulateObservedV2SourceReusableModel {
  public __ob_gender: boolean;
  public __ob_age: number;
  public __ob_name: string;
  public __ob_money: bigint;

  public set gender(value: boolean) {
    this.__ob_gender = value;
  }

  public get gender(): boolean {
    return this.__ob_gender;
  }

  public set age(value: number) {
    this.__ob_age = value;
  }

  public get age(): number {
    return this.__ob_age;
  }

  public set name(value: string) {
    this.__ob_name = value;
  }

  public get name(): string {
    return this.__ob_name;
  }

  public set money(value: bigint) {
    this.__ob_money = value;
  }

  public get money(): bigint {
    return this.__ob_money;
  }

  constructor(gender: boolean, age: number, name: string, money: bigint) {
    this.__ob_gender = gender;
    this.__ob_age = age;
    this.__ob_name = name;
    this.__ob_money = money;
  }
}