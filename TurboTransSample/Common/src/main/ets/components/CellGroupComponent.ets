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

import { PageConstants } from '../constants/RouterPageConstant';

@Component
export struct CellGroup {
  title: string | Resource | undefined = '';
  @BuilderParam closer: () => void = this.closerDefault;

  aboutToAppear(): void {
    // no-op for now.
  }

  @Builder
  closerDefault() {
  }

  build() {
    Column() {
      if (this.title) {
        Text(this.title)
          .fontSize($r('app.float.font_lg'))
          .fontColor($r('app.color.text_secondary'))
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: $r('app.float.vp_12'), top: $r('app.float.vp_16') })
          .alignSelf(ItemAlign.Start);
      }
      Column() {
        this.closer();
      }
      .width(PageConstants.FULL_WIDTH)
      .clip(PageConstants.CELL_GROUP_CLIP)
      .borderRadius($r('app.float.vp_16'))
      .backgroundColor($r('app.color.color_white'));
    }.margin({
      left: $r('app.float.vp_16'),
      right: $r('app.float.vp_16'),
      bottom: '10vp'
    });
  }
}