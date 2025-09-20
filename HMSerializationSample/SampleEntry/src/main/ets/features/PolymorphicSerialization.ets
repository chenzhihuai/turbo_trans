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
import { util } from '@kit.ArkTS';
import { Child } from 'sampleentry/ets/model/polymorphic/Child';
import { Grandchild } from 'sampleentry/ets/model/polymorphic/Grandchild';
import { Root } from 'sampleentry/ets/model/polymorphic/Root';

@HMRouter({ pageUrl: PageRouteConstants.POLYMORPHIC_PAGE })
@Component
export default struct PolymorphicSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '多态序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  buildLogString() {
    const data = this.getUIContext().getHostContext()?.resourceManager.getRawFileContentSync('child.json');
    const decoder = util.TextDecoder.create('utf-8');
    const fullText = decoder.decodeToString(data)
    const child = HMJSON.decodeFromString<Child>(fullText, Child);
    const childStr = HMJSON.encodeToString(child, Child);

    const grandchild = HMJSON.decodeFromString<Grandchild>(fullText, Grandchild);
    const grandchildStr = HMJSON.encodeToString(grandchild, Grandchild);

    const root = HMJSON.decodeFromString<Root>(fullText, Root);
    const rootStr = HMJSON.encodeToString(root, Root);

    this.logString = `反序列化成child对象,转换成字符串: \n${childStr}\n` +
      `反序列化成grandChild对象，转换成字符串:: \n${grandchildStr}\n`+
      `反序列化成root对象，转换成字符串:: \n${rootStr}\n`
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