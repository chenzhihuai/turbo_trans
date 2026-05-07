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
export struct CodePreviewer {
  @Require title: ResourceStr = '';
  @Require code: ResourceStr = '';
  private controller: TextAreaController = new TextAreaController();

  aboutToAppear(): void {
    // no-op for now.
  }

  build() {
    Column({ space: PageConstants.CODE_PREVIEWER_SPACE }) {
      Text(this.title)
        .fontWeight(FontWeight.Bold)
        .fontSize($r('app.float.font_lg'))
        .margin({ top: $r('app.float.title_margin_top'), bottom: $r('app.float.vp_2') });
      Scroll() {
        TextArea({
          text: $$this.code,
          placeholder: $r('app.string.code_display_placeholder'),
          controller: this.controller
        })
          .enabled(PageConstants.TEXTAREA_DISABLED)
          .borderRadius($r('app.float.vp_16'))
          .lineHeight($r('app.float.code_display_area_line_height'))
          .constraintSize({
            minHeight: $r('app.float.code_display_area_min_height')
          });
      }
      .constraintSize({
        maxHeight: $r('app.float.code_preview_area_max_height')
      })
      .borderRadius($r('app.float.vp_16'));
    }
    .margin({
      left: $r('app.float.vp_16'),
      right: $r('app.float.vp_16'),
      bottom: $r('app.float.vp_8')
    })
    .alignItems(HorizontalAlign.Start);
  }
}