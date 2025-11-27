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

@HMRouter({ pageUrl: PageRouteConstants.ARRAY_MAP_SET_TYPE_PAGE })
@Component
export default struct BasicSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '数组、Map、Set序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  buildLogString() {
    // 数组序列化
    const array = ['1', '2', '3', '3'];
    const arrayVar = TJSON.toString(array, { classKey: 'Array', genericTypes: ['string'] });

    // map序列化
    const map = new Map<string, string>();
    map.set('1', 'country');
    map.set('2', 'province');
    map.set('3', 'city');
    map.set('3', 'town');
    const mapVar = TJSON.toString(map, { classKey: 'Map', genericTypes: ['string', 'string'] });

    // set序列化
    const set = new Set<number>();
    set.add(123);
    set.add(456);
    set.add(789);
    set.add(123);
    const setVar = TJSON.toString(set, { classKey: 'Set', genericTypes: ['number'] });

    this.logString = `数组序列化:\n` +
      `${arrayVar}\n\n` +
      `Map序列化:\n` +
      `${mapVar}\n\n` +
      `Set序列化:\n` +
      `${setVar}`;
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
        title: $r('app.string.object_creation'),
        code: this.buildMyCode()
      });
      LogContainer({ logString: this.logString });
    }
    .attributeModifier(this.baseContainerStyles);
  }

  private buildMyCode(): string {
    return 'const array = ["1", "2", "3", "3"];\n\n' +
      'const map = new Map<string, string>();\n' +
      'map.set("1", "country");\n' +
      'map.set("2", "province");\n' +
      'map.set("3", "city");\n' +
      'map.set("3", "town");\n\n' +
      'const set = new Set<number>();\n' +
      'set.add(123);\n' +
      'set.add(456);\n' +
      'set.add(789);\n' +
      'set.add(123);';
  }
}