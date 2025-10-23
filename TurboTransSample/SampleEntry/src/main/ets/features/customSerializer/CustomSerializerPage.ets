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
import { CustomClassSerializerDemoModel } from 'sampleentry/ets/model/customSerializer/CustomClassSerializerDemoModel';
import {
  CustomClassSerializerFactoryDemoModel
} from 'sampleentry/ets/model/customSerializer/CustomClassSerializerFactoryDemoModel';

@HMRouter({ pageUrl: PageRouteConstants.CUSTOM_SERIALIZER_PAGE })
@Component
export default struct CustomSerializerPage {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '自定义序列化器';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  buildLogString() {
    const customSerializerModel = new CustomClassSerializerDemoModel('CustomClass', 29, true);
    const customSerializerModelStr = TJSON.encodeToString(customSerializerModel, CustomClassSerializerDemoModel);
    // 反序列化
    const model =
      TJSON.decodeFromString<CustomClassSerializerDemoModel>(customSerializerModelStr, CustomClassSerializerDemoModel);
    this.logString = `序列化: \n${customSerializerModelStr}\n` + `反序列化: \n获取到name的值: ${model.name}\n`;

    const customSerializerFactoryModel =
      new CustomClassSerializerFactoryDemoModel<CustomClassSerializerDemoModel>('CustomClass2', customSerializerModel);
    const customSerializerFactoryModelStr = TJSON.encodeToString(customSerializerFactoryModel,
      { classKey: CustomClassSerializerFactoryDemoModel, genericTypes: [CustomClassSerializerDemoModel] });
    // 反序列化
    const factoryModel = TJSON.decodeFromString
    <CustomClassSerializerFactoryDemoModel<CustomClassSerializerDemoModel>>(customSerializerFactoryModelStr,
      { classKey: CustomClassSerializerFactoryDemoModel, genericTypes: [CustomClassSerializerDemoModel] });
    this.logString += `泛型序列化: \n${customSerializerFactoryModelStr}\n` +
      `反序列化: \n获取到name的值: ${factoryModel.concreteTypeProperty}`;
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