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
import { TypeKey } from '@hadss/turbo-trans-core';
import { TJSON } from '@hadss/turbo-trans-json';
import { BaseContainerStyles, CaseDescriptor, CodePreviewer, LogContainer, NavBar, PageRouteConstants } from 'common';
import { GroupModel } from 'sampleentry/ets/model/GenericsType/GroupModel';
import { Person } from 'sampleentry/ets/model/Person';
import { PersonWithDefaults } from 'sampleentry/ets/model/GenericsType/PersonWithDefaults';

@HMRouter({ pageUrl: PageRouteConstants.GENERICS_PAGE })
@Component
export default struct NestedTypeSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '泛型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  private buildLogString(): void {
    const owner = new PersonWithDefaults();
    owner.name = 'Team Leader';
    owner.age = 32;
    owner.money = 888_888_888n;
    owner.gender = true;
    const group = [
      new Person(true, 28, 'Member 1', 100_000n),
      new Person(false, 48, 'EliteMember 4', 1_000_000_000n),
    ];
    const groupModel = new GroupModel<PersonWithDefaults, Person>(owner, group, group);

    const typeKey: TypeKey = { classKey: GroupModel, genericTypes: [PersonWithDefaults, Person] };
    const encoded = TJSON.toString(groupModel, typeKey);
    const decoded = TJSON.fromString<GroupModel<PersonWithDefaults, Person>>(encoded, typeKey);

    this.logString = `序列化:\n` +
      `${encoded}\n\n` +
      `反序列化:\n` +
      `获取到owner的age值: ${decoded.owner.age}`;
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
      CodePreviewer({
        title: $r('app.string.object_structure'),
        code: this.buildMyCode()
      });
      LogContainer({ logString: this.logString });
    }
    .attributeModifier(this.baseContainerStyles);
  }

  private buildMyCode(): string {
    return 'groupModel: {\n' +
      '    owner: {\n' +
      '        gender: true,\n' +
      '        age: 32,\n' +
      '        name: "Team Leader",\n' +
      '        money: 888_888_888n\n' +
      '    },\n' +
      '    group: [{\n' +
      '        gender: true,\n' +
      '        age: 28,\n' +
      '        name: "Member 1",\n' +
      '        money: 100_000n\n' +
      '    },\n' +
      '    {\n' +
      '        gender: false,\n' +
      '        age: 48,\n' +
      '        name: "EliteMember 4",\n' +
      '        money: 1_000_000_000n\n' +
      '    }],\n' +
      '    group2: [{\n' +
      '        gender: true,\n' +
      '        age: 28,\n' +
      '        name: "Member 1",\n' +
      '        money: 100_000n\n' +
      '    },\n' +
      '    {\n' +
      '        gender: false,\n' +
      '        age: 48,\n' +
      '        name: "EliteMember 4",\n' +
      '        money: 1_000_000_000n\n' +
      '    }]\n' +
      '}';
  }
}