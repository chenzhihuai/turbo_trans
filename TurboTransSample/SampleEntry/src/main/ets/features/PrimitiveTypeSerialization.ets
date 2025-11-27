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

@HMRouter({ pageUrl: PageRouteConstants.PRIMITIVE_TYPE_PAGE })
@Component
export default struct PrimitiveTypeSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '原始类型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  private buildLogString(): void {
    // 序列化
    const encodedBoolean = TJSON.toString(true, 'boolean');
    const encodedNumber = TJSON.toString(1, 'number');
    const encodedString = TJSON.toString('study', 'string');
    const encodedNull = TJSON.toString(null, 'null');
    const encodedUndefined = TJSON.toString(undefined, 'undefined');
    const encodedBigint = TJSON.toString(666_666_666n, 'bigint');

    // 反序列化
    const decodedBoolean: boolean = TJSON.fromString<boolean>(encodedBoolean, 'boolean');
    const decodedNumber: number = TJSON.fromString<number>(encodedNumber, 'number');
    const decodedString: string = TJSON.fromString<string>(encodedString, 'string');
    const decodedNull: null = TJSON.fromString<null>(encodedNull, 'null');
    const decodedUndefined: undefined = TJSON.fromString<undefined>(encodedUndefined, 'undefined');
    const decodedBigint: bigint = TJSON.fromString<bigint>(encodedBigint, 'bigint');

    this.logString = `序列化:\n` +
      `boolVar: ${encodedBoolean}\n` +
      `numVar: ${encodedNumber}\n` +
      `strVar: ${encodedString}\n` +
      `nullVar: ${encodedNull}\n` +
      `undefinedVar: ${encodedUndefined}\n` +
      `bigintVar: ${encodedBigint}\n\n` +
      `反序列化:\n` +
      `bool: ${decodedBoolean}\n` +
      `num: ${decodedNumber}\n` +
      `str: ${decodedString}\n` +
      `null: ${decodedNull}\n` +
      `undefined: ${decodedUndefined}\n` +
      `bigint: ${decodedBigint}`;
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
    }
    .attributeModifier(this.baseContainerStyles);
  }
}