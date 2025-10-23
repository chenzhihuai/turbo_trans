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
import { BaseContainerStyles, CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { SendableTestClass } from '../../model/sendableCase/SendableTestClass';
import { collections } from '@kit.ArkTS';
import { SerializableTestClass } from 'sampleentry/ets/model/sendableCase/SerializableTestClass';

@HMRouter({ pageUrl: PageRouteConstants.WITH_SENDABLE_PAGE })
@Component
export default struct WithSendablePage {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '结合sendable使用';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  buildLogString() {
    const sendableObj: SendableTestClass =
      new SendableTestClass('John', 20, 'man', new collections.Array<number>(1, 2, 3));

    const serializableObj:SerializableTestClass =
      new SerializableTestClass(sendableObj.name, sendableObj.age, sendableObj.sex, sendableObj.arr);

    // 序列化
    const nameStr = TJSON.encodeToString(sendableObj.name, 'string');
    const ageStr = TJSON.encodeToString(sendableObj.age, 'number');
    const sexStr = TJSON.encodeToString(sendableObj.sex, 'string');
    const arrStr = TJSON.encodeToString(sendableObj.arr, { classKey: 'collections.Array', genericTypes: ['number'] });
    const sendableStr = TJSON.encodeToString(serializableObj, SerializableTestClass);

    // 反序列化
    const nameObj = TJSON.decodeFromString<string>(nameStr, 'string');
    const ageObj = TJSON.decodeFromString<number>(ageStr, 'number');
    const sexObj = TJSON.decodeFromString<string>(sexStr, 'string');
    const arrObj = TJSON.decodeFromString<collections.Array<number>>(arrStr,
      { classKey: 'collections.Array', genericTypes: ['number'] });
    const serializableTest = TJSON.decodeFromString<SerializableTestClass>(sendableStr, SerializableTestClass);
    this.logString = `序列化: \n` +
      ` nameStr: ${nameStr}\n ageStr: ${ageStr}\n sexStr: ${sexStr}\n arrStr: ${arrStr}\n `+
      `sendableStr: ${sendableStr}\n` + `反序列化: \n` +
      ` nameObj: ${nameObj}\n ageObj: ${ageObj}\n sexObj: ${sexObj}\n arrObj: ${arrObj}\n` +
      ` serializableTest.name: ${serializableTest.name}\n serializableTest.arr: ${serializableTest.arr}\n `;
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
      LogContainer({ logString: this.logString });
    }.attributeModifier(this.baseContainerStyles);
  }
}