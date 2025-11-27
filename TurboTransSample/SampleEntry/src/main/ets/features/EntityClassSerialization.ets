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
import { TJSON } from '@hadss/turbo-trans-json';
import { BaseContainerStyles, CaseDescriptor, CodePreviewer, LogContainer, NavBar, PageRouteConstants } from 'common';
import { Person } from 'sampleentry/ets/model/Person';

@HMRouter({ pageUrl: PageRouteConstants.ENTITY_CLASS_PAGE })
@Component
export default struct EntityClassSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '实体类序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  private buildLogString(): void {
    const person = new Person(true, 22, 'My Name', 100_000n);

    // 序列化
    const encoded = TJSON.toString(person, Person);

    // 反序列化
    const decoded = TJSON.fromString<Person>(encoded, Person);

    this.logString = `序列化:\n` +
      `${encoded}\n\n` +
      `反序列化:\n` +
      `${JSON.stringify(decoded)}`;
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
    return 'person: {\n' +
      '    gender: true,\n' +
      '    age: 22,\n' +
      '    name: "My Name",\n' +
      '    money: 100_000n\n' +
      '}';
  }
}