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

import { HMRouterMgr, } from '@hadss/hmrouter';
import { Cell } from '../components/CellComponent';
import { CellGroup } from '../components/CellGroupComponent';
import { MainPageListItem } from '../components/interface/interface';

import { TabsMenuConstants } from '../constants/TabsMenuConstants';

@Component
export default struct BasicDemo {
  private serializationPageList: MainPageListItem[] = TabsMenuConstants.SERIALIZATION_PAGE_LIST;

  build() {
    Column() {
      CellGroup({ title: $r('app.string.serialization_case_title') }) {
        ForEach(this.serializationPageList, (item: MainPageListItem, index: number) => {
          Cell({
            title: item.title,
            description: item.description,
            isLink: true,
            isLast: this.serializationPageList.length - 1 === index,
            click: () => {
              HMRouterMgr.pushAsync({ pageUrl: item.pathInfo.pageUrl, param: item.pathInfo.param }, item.callback);
            }
          });
        }, (_item: MainPageListItem, index: number) => index.toString());
      }
    }
    .backgroundColor($r('app.color.main_content_background'));
  }
}