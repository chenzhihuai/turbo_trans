/*
 * Copyright (c) 2024-2025 Huawei Device Co., Ltd.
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
export struct LogContainer {
  @Prop logString: ResourceStr;
  private controller: TextAreaController = new TextAreaController();

  aboutToAppear(): void {
    // no-op for now.
  }

  build() {
    Column({ space: PageConstants.LOG_DISPLAY_AREA_COLUMN_SPACE }) {
      Text($r('app.string.log_display_area'))
        .margin({
          top: $r('app.float.log_display_area_margin_top'),
          bottom: $r('app.float.log_display_area_margin_bottom')
        })
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.text_primary'))
        .fontSize($r('app.float.font_lg'));
      Scroll() {
        TextArea({
          text: $$this.logString,
          placeholder: $r('app.string.log_display_placeholder'),
          controller: this.controller
        })
          .enabled(PageConstants.TEXTAREA_DISABLED)
          .borderRadius($r('app.float.vp_16'))
          .lineHeight($r('app.float.log_display_area_line_height'))
          .constraintSize({
            minHeight: $r('app.float.log_display_area_min_height')
          });
      }.constraintSize({
        maxHeight: $r('app.float.log_display_area_max_height')
      }).borderRadius($r('app.float.vp_16'));
    }.margin($r('app.float.log_display_area_margin'))
    .alignItems(HorizontalAlign.Start);
  }
}