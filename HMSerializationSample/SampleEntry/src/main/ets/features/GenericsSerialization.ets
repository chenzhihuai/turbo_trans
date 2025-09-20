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

import { HMRouter } from '@hadss/hmrouter';
import { HMJSON } from '@hadss/hmserialization-json';
import { BaseContainerStyles, CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { GroupModel } from 'sampleentry/ets/model/GroupModel';
import { Person } from 'sampleentry/ets/model/Person';
import { PersonWithDefaults } from 'sampleentry/ets/model/PersonWithDefaults';

@HMRouter({ pageUrl: PageRouteConstants.GENERICS_PAGE })
@Component
export default struct NestedTypeSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '泛型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  buildLogString() {
    const owner = new PersonWithDefaults();
    owner.name = 'Team Leader';
    owner.age = 32;
    owner.money = 888_888_888n;
    owner.gender = true;
    const group = [
      new Person(true, 28, 'Member 1', 100_000n),
      new Person(false, 48, 'EliteMember 4', 1_000_000_000n),
    ];
    const groupModel =  new GroupModel<PersonWithDefaults, Person>(owner, group, group);

    const groupModelStr = HMJSON.encodeToString(groupModel,
      { classKey: GroupModel, genericTypes: [PersonWithDefaults,Person] });
    // 反序列化
    const model =  HMJSON.decodeFromString<GroupModel<PersonWithDefaults, Person>>(groupModelStr,
      { classKey: GroupModel, genericTypes: [PersonWithDefaults,Person] });
    this.logString = `序列化: \n${groupModelStr}\n`
      + `反序列化: \n获取到owner的age值: ${model.owner.age}`;
  }

  build() {
    Flex({
      direction: FlexDirection.Column,
      justifyContent: FlexAlign.Start,
      alignItems: ItemAlign.Stretch,
    }) {
      NavBar({ title: this.title });
      CaseDescriptor({
        desc: this.title
      });
      LogContainer({logString: this.logString})
    }.attributeModifier(this.baseContainerStyles);
  }
}