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

import { HMRouter } from '@hadss/hmrouter';
import { TJSON } from '@hadss/turbo-trans-json';
import { BaseContainerStyles, CaseDescriptor, CodePreviewer, LogContainer, NavBar, PageRouteConstants } from 'common';
import { Player } from 'sampleentry/ets/model/SelfReferenceType';


@HMRouter({ pageUrl: PageRouteConstants.SELF_REFERENCE_TYPE_PAGE })
@Component
export default struct SelfReferenceTypeSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '自引用类型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  private buildLogString(): void {
    const friend1 = new Player(false, 20, 'Alice', []);
    const friend2 = new Player(true, 23, 'Bob', []);
    const player = new Player(true, 22, 'Jack', [friend1, friend2]);

    // 序列化
    const encoded = TJSON.toString(player, Player);

    // 反序列化
    const decoded = TJSON.fromString<Player>(encoded, Player);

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
    return 'player: {\n' +
      '    gender: true,\n' +
      '    age: 22,\n' +
      '    name: "Jack",\n' +
      '    partners: [\n' +
      '         {\n' +
      '             gender: false,\n' +
      '             age: 20,\n' +
      '             name: "Alice",\n' +
      '             partners: [],\n' +
      '         }\n' +
      '         {\n' +
      '             gender: true,\n' +
      '             age: 23,\n' +
      '             name: "Bob",\n' +
      '             partners: [],\n' +
      '         }\n' +
      '     ]\n' +
      '}';
  }
}