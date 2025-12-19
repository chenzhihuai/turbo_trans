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
import { HMRouterMgr } from '@hadss/hmrouter';

@Component
export struct NavBar {
  @Require title: string | Resource | undefined = '';
  private hideBackBtn: boolean = false;
  private backFunction?: () => void;

  aboutToAppear(): void {
    // no-op for now.
  }

  build() {
    Row() {
      if (!this.hideBackBtn) {
        Image($r('app.media.back'))
          .width($r('app.float.back_image_width'))
          .height($r('app.float.back_image_height'))
          .margin({ right: $r('app.float.vp_8') })
          .onClick(() => {
            if (this.backFunction) {
              this.backFunction();
            } else {
              HMRouterMgr.popAsync();
            }
          });
      }

      Text(this.title)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.text_primary'))
        .fontSize($r('app.float.font_title'));
    }.height($r('app.float.navBar_title_height'))
    .margin({
      left: $r('app.float.vp_16'),
      right: $r('app.float.vp_16')
    });
  }
}