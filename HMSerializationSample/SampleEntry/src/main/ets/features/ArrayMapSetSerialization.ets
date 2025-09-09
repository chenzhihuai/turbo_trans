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
    const array: string[] = ['1', '2', '3'];
    const arrayVar = HMJSON.encodeToString(array, { classKey: 'Array', genericTypes: ['string'] });
    // map序列化
    const map = new Map<string, string>();
    map.set('1', 'city');
    const mapVar = HMJSON.encodeToString(map, { classKey: 'Map', genericTypes: ['string', 'string'] });
    // set序列化
    const set = new Set<number>();
    set.add(123);
    const setVar = HMJSON.encodeToString(set, { classKey: 'Set', genericTypes: ['number'] });
    // 反序列化
    const arrayObject = HMJSON.decodeFromString<string[]>(arrayVar, {classKey: 'Array', genericTypes: ['string']})
    const mapObject = HMJSON.decodeFromString<Map<string, string>>(mapVar,
      { classKey: 'Map', genericTypes: ['string', 'string'] });
    const setObject = HMJSON.decodeFromString<Set<number>>(setVar, { classKey: 'Set', genericTypes: ['number'] })
    this.logString = `数组序列化: \n${arrayVar}\n` + `Map序列化: \n${mapVar}\n` + `Set序列化: \n${setVar}`;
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