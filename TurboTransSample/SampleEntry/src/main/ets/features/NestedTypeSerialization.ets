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
import { CustomGeo } from 'sampleentry/ets/model/NestedType/CustomGeo';
import { CustomGeoFeature } from 'sampleentry/ets/model/NestedType/CustomGeoFeature';
import { Geometry } from 'sampleentry/ets/model/NestedType/Geometry';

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
    const properties = new Map<string, null | number | string | bigint>();
    properties.set('attributeNull', null);
    properties.set('attributeNum', 222);
    properties.set('attributeStr', 'attribute is string');
    properties.set('attributeBigint', 666n);
    const customGeo = new CustomGeo(
      'FeatureCollection',
      [
        new CustomGeoFeature(
          'feature',
          new Geometry(
            'Polygon',
            [[[1, 2, 3]]]
          ),
          properties
        )
      ]
    );

    const encoded = TJSON.toString(customGeo);
    const decoded = TJSON.fromString<CustomGeo>(encoded, CustomGeo);

    this.logString = `序列化的值:\n` +
      `${encoded}\n\n` +
      `反序列化:\n` +
      `获取CustomGeo的type: ${decoded.type}\n` +
      `获取CustomGeo的features大小: ${decoded.features.length}\n` +
      `获取第一个feature的type: ${decoded.features[0].type}\n` +
      `获取Geometry对象的type: ${decoded.features[0].geometry.type}`;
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
    }.attributeModifier(this.baseContainerStyles);
  }

  private buildMyCode(): string {
    return 'customGeo: {\n' +
      '    type: "FeatureCollection",\n' +
      '    features: [{\n' +
      '        type: "feature",\n' +
      '        geometry: {\n' +
      '            type: "Polygon",\n' +
      '            coordinates: [\n' +
      '                [\n' +
      '                    [1, 2, 3]\n' +
      '                ]\n' +
      '            ]\n' +
      '        },\n' +
      '        properties: {\n' +
      '            attributeNull: null,\n' +
      '            attributeNum: 222,\n' +
      '            attributeStr: "attribute is string",\n' +
      '            attributeBigint: 666n\n' +
      '        }\n' +
      '    }]\n' +
      '}';
  }
}