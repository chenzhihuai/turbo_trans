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
import { SerialNameModel } from 'sampleentry/ets/model/SerialNameModel';

@HMRouter({ pageUrl: PageRouteConstants.USE_ANNOTATION_PAGE })
@Component
export default struct BasicSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '使用注解序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  private buildLogString(): void {
    const serialNameModel = new SerialNameModel(false, 22, 'My Name', 100_000n, '500', '2');
    const encoded = TJSON.toString(serialNameModel, SerialNameModel);
    const decoded = TJSON.fromString<SerialNameModel>(encoded, SerialNameModel);
    this.logString = `序列化:\n` +
      `${encoded}\n\n` +
      `反序列化:\n` +
      `获取到award的值: ${decoded.award}`;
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
    return 'serialNameModel: {\n' +
      '    gender: false,\n' +
      '    age: 22,\n' +
      '    name: "My Name",\n' +
      '    money: 100_000n,\n' +
      '    award: "500",\n' +
      '    punish: "2"\n' +
      '}';
  }
}