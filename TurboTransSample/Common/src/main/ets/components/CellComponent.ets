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
export struct Cell {
  @Require title: string | Resource | undefined = '';
  description: string | Resource | undefined = '';
  isLink: boolean = false;
  isLast: boolean = false;
  hasMore: boolean = false;
  click: () => void = () => {
  };

  aboutToAppear(): void {
    // no-op for now.
  }

  build() {
    Column() {
      Row() {
        Column() {
          Text(this.title)
            .fontSize($r('app.float.font_md'))
            .fontColor($r('app.color.text_primary'))
            .lineHeight($r('app.float.cell_title_line_height'))
            .maxLines(PageConstants.CELL_TITLE_MAX_LINES)
            .fontWeight(FontWeight.Medium)
            .textOverflow({ overflow: TextOverflow.Ellipsis });

          if (this.description) {
            Text(this.description)
              .fontSize($r('app.float.font_sm'))
              .fontColor($r('app.color.text_secondary'))
              .lineHeight($r('app.float.cell_description_line_height'))
              .maxLines(PageConstants.CELL_DESCRIPTION_MAX_LINES)
              .textOverflow({ overflow: TextOverflow.Ellipsis });
          }
        }
        .justifyContent(FlexAlign.SpaceAround)
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(PageConstants.CAPTION_LAYOUT_WEIGHT);

        if (this.isLink) {
          Row() {
            if (this.hasMore) {
              Text('更多')
                .fontSize($r('app.float.font_sm'))
                .fontColor($r('app.color.text_secondary'))
                .margin({ right: '5vp' })
            }
            Image($r('app.media.chevron_right'))
              .width(PageConstants.LINK_WIDTH)
              .height(PageConstants.LINK_HEIGHT)
          }
          .margin({ left: $r('app.float.link_margin_left') });
        }
      }
      .width(PageConstants.FULL_WIDTH)
      .padding({ top: $r('app.float.vp_12'), bottom: $r('app.float.vp_12') })
      .onClick(() => {
        this.click();
      })
      .border({
        width: {
          bottom: this.isLast ? PageConstants.CONSTANT_VALUE_ZERO : PageConstants.CONSTANT_VALUE_ONE,
          left: PageConstants.CONSTANT_VALUE_ZERO,
          right: PageConstants.CONSTANT_VALUE_ZERO,
          top: PageConstants.CONSTANT_VALUE_ZERO
        },
        color: $r('app.color.cell_border_color'),
        style: {
          bottom: BorderStyle.Solid
        }
      });
    }.padding({ left: $r('app.float.vp_12'), right: $r('app.float.vp_12') })
    .margin({ left: $r('app.float.vp_12'), right: $r('app.float.vp_12') })
    .backgroundColor($r('app.color.color_white'))
    .constraintSize({
      minHeight: $r('app.float.cell_min_height')
    });
  }
}