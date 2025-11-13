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

import { HMRouterMgr } from '@hadss/hmrouter';
import { Cell, CellGroup, MainPageListItem } from 'common';
import { TabsMenuConstants } from 'common/src/main/ets/constants/TabsMenuConstants';
import { TcpServerClass } from '../common/NetworkConstants';

@Component
export default struct AdvancedDemo {
  private highLevelUsePageList: MainPageListItem[] = TabsMenuConstants.HIGH_LEVEL_USE_PAGE_LIST;

  aboutToAppear(): void {
    TcpServerClass.getInstance().createListen()
  }

  build() {
    Column() {
      CellGroup({ title: $r('app.string.high_level_use_scene') }) {
        ForEach(this.highLevelUsePageList, (item: MainPageListItem, index: number) => {
          Cell({
            title: item.title,
            description: item.description,
            isLink: true,
            isLast: this.highLevelUsePageList.length - 1 === index,
            click: () => {
              HMRouterMgr.pushAsync(item.pathInfo, item.callback);
            }
          })
        }, (_item: MainPageListItem, index: number) => index.toString());
      }
    }
    .backgroundColor($r('app.color.main_content_background'));
  }
}