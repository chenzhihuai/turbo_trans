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

@HMRouter({ pageUrl: PageRouteConstants.BASIC_TYPE_PAGE })
@Component
export default struct BasicSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '基础类型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  buildLogString() {
    // 序列化
    const numVar = TJSON.toString(1, 'number');
    const strVar = TJSON.toString('study', 'string');
    const boolVar = TJSON.toString(true, 'boolean');
    const nullVar = TJSON.toString(null, 'null');
    const undefinedVar = TJSON.toString(undefined, 'undefined');
    // 反序列化
    const num: number = TJSON.fromString<number>(numVar, 'number');
    const str: string = TJSON.fromString<string>(strVar, 'string');
    const bool: boolean = TJSON.fromString<boolean>(boolVar, 'boolean');
    const null_: null = TJSON.fromString<null>(nullVar, 'null');
    const undefined_: undefined = TJSON.fromString<undefined>(undefinedVar, 'undefined');

    this.logString = `序列化: \n` +
      ` numVar: ${numVar}\n strVar: ${strVar}\n boolVar: ${boolVar}\n nullVar: ${nullVar}\n undefinedVar: ${undefinedVar}\n` +
      `反序列化: \n` +
      ` num: ${num}\n str: ${str}\n bool: ${bool}\n null: ${null_}\n undefined: ${undefined_}`;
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