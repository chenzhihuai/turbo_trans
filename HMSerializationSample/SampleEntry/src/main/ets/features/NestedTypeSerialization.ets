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
import { CustomGeo } from 'sampleentry/ets/model/NestedType/CustomGeo';

@HMRouter({ pageUrl: PageRouteConstants.NESTED_TYPE_PAGE })
@Component
export default struct NestedTypeSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '嵌套类型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  buildLogString() {
    const data = this.getUIContext().getHostContext()?.resourceManager.getRawFileContentSync('location.json');
    const decoder = util.TextDecoder.create('utf-8');
    const fullText = decoder.decodeToString(data)
    //从json文件中反序列化的对象
    const geoObj = HMJSON.decodeFromString<CustomGeo>(fullText, CustomGeo);
    //序列化
    const geoObjStr = HMJSON.encodeToString(geoObj, CustomGeo)
    this.logString = `反序列化: \n` +
      `获取CustomGeo的type: ${geoObj.type}\n获取CustomGeo的features大小: ${geoObj.features.length}\n`+
      `获取第一个feature的type: ${geoObj.features[0].type}\n获取Geometry对象的type: ${geoObj.features[0].geometry.type}\n`+
      `序列化的值: \n${geoObjStr}`;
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