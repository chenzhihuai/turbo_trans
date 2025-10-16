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
import { CoerceInputValuesModel } from 'sampleentry/ets/model/CoerceInputValuesModel';

@HMRouter({ pageUrl: PageRouteConstants.UNION_TYPE_PAGE })
@Component
export default struct PolymorphicSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '联合类型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  buildLogString() {
    const model = new CoerceInputValuesModel(29);
    model.cool = 10_000_000_000_000_100n;
    const modelCoolBigintStr = TJSON.encodeToString(model, CoerceInputValuesModel);
    const modelCoolBigint = TJSON.decodeFromString<CoerceInputValuesModel>(modelCoolBigintStr, CoerceInputValuesModel);
    model.cool = false;
    const modelCoolBoolStr = TJSON.encodeToString(model, CoerceInputValuesModel);
    const modelCoolBool = TJSON.decodeFromString<CoerceInputValuesModel>(modelCoolBoolStr, CoerceInputValuesModel);
    this.logString = `序列化, cool类型为bigint: \n${modelCoolBigintStr}\n` +
      `反序列化, cool值为: \n${modelCoolBigint.cool}\n` +
      `序列化, cool类型为bool: \n${modelCoolBoolStr}\n` +
      `反序列化, cool值为: \n${modelCoolBool.cool}\n`;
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