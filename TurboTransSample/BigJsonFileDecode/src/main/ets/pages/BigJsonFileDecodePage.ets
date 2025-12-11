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
import { CaseDescriptor, PageConstants, PageRouteConstants } from 'common';
import promptAction from '@ohos.promptAction';
import util from '@ohos.util';
import { application, Context } from '@kit.AbilityKit';
import { taskpool } from '@kit.ArkTS';
import { systemDateTime } from '@kit.BasicServicesKit';
import { BigJsonFileDecodingResult } from '../model/BigJsonFileDecodingResult';
import { generateLogContent } from '../util/GenerateLogContent';

@HMRouter({ pageUrl: PageRouteConstants.BIG_JSONFILE_DECODE_PAGE })
@Component
export default struct BigJsonFileDecodePage {
  private desc: ResourceStr = $r('app.string.big_jsonfile_decode_desc');
  private jsonFiles: string[] = [
    // JSON文件下载URL https://sample.json-format.com/
    'citylots.json',
    '300MB_1.json',
  ];
  private currentJsonFile: string = '';
  private json: ArrayBuffer | null = null;
  // 添加状态变量
  @State duration: number = 0;
  @State fileSize: number = 0;
  @State isParsing: boolean = false;
  @State result: string = '等待选择文件...';
  @State success: boolean = false;
  @State previewText: string = '请先加载文件...';
  @State logContent: string = '显示部分解析结果...';

  // 添加提取预览文本的方法
  private extractPreviewText(): void {
    if (!this.json || this.json.byteLength === 0) {
      this.previewText = '文件内容为空';
      return;
    }
    const maxPreviewLength = 150;
    try {
      // Take the first `maxPreviewLength × 4` bytes (covers up to `maxPreviewLength` UTF-8 characters,
      // accounting for the maximum 4-byte length of UTF-8 code points to avoid insufficiency).
      const leadingJsonSliceUint8Array = new Uint8Array(this.json).slice(0, maxPreviewLength * 4);
      const decoder = util.TextDecoder.create('utf-8');
      const leadingJsonSliceText = decoder.decode(leadingJsonSliceUint8Array);
      if (leadingJsonSliceText.length <= maxPreviewLength) {
        this.previewText = leadingJsonSliceText;
      } else {
        this.previewText = leadingJsonSliceText.substring(0, maxPreviewLength) + '...';
      }
    } catch (error) {
      this.previewText = '预览解析失败';
    }
  }

  // 切换JSON文件
  private changeJsonType(index: number): void {
    const jsonFile = this.jsonFiles[index];
    this.currentJsonFile = jsonFile;
    this.success = false;
    this.duration = 0;
    this.previewText = '加载中...';
    application.createModuleContext(this.getUIContext().getHostContext(), 'BigJsonFileDecode').then((data: Context) => {
      try {
        this.json = data.resourceManager.getRawFileContentSync(this.currentJsonFile)?.buffer as ArrayBuffer;
        this.fileSize = this.json.byteLength / 1024 / 1024;
        this.result = `文件加载成功，大小: ${this.fileSize.toFixed(2)} MB，等待解析...`;
        this.extractPreviewText();
        promptAction.showToast({
          message: `已加载文件${jsonFile}`,
          duration: 1000
        });
      } catch (e) {
        this.previewText = '加载失败，文件路径不存在';
        promptAction.showToast({
          message: this.previewText,
          duration: 1000
        });
      }
    });
  }

  build() {
    Scroll() { // 外层加 Scroll，防止超出页面显示不完整
      Column() {
        // 1：标题 + 介绍部分
        CaseDescriptor({ desc: this.desc });

        // 2：文件选择和展示区
        Column() {
          Text() {
            Span(this.jsonFiles[0])
              .fontColor($r('app.color.text_blue'))
              .onClick(() => this.changeJsonType(0))
              .width('95%');

            Span('|')
              .fontColor($r('app.color.text_secondary'));

            Span(this.jsonFiles[1])
              .fontColor($r('app.color.text_blue'))
              .onClick(() => this.changeJsonType(1));
          }
          .lineHeight($r('app.float.desc_line_height'))
          .wordBreak(WordBreak.BREAK_ALL)
          .textAlign(TextAlign.JUSTIFY)
          .fontSize($r('app.float.font_md'))
          .fontColor($r('app.color.text_secondary'));

          Scroll() {
            TextArea({
              text: this.previewText,
              placeholder: $r('app.string.log_display_placeholder'),
            })
              .enabled(PageConstants.TEXTAREA_DISABLED)
              .borderRadius($r('app.float.vp_16'))
              .lineHeight($r('app.float.log_display_area_line_height'))
              .constraintSize({
                minHeight: $r('app.float.log_display_area_min_height')
              });
          }.constraintSize({
            maxHeight: 150
          }).borderRadius($r('app.float.vp_16'));
        }
        .margin({
          left: $r('app.float.vp_16'),
          right: $r('app.float.vp_16'),
          bottom: $r('app.float.vp_8')
        })
        .alignItems(HorizontalAlign.Start);

        // 3：日志展示区
        Column() {
          Text('执行结果')
            .fontWeight(FontWeight.Bold)
            .fontSize($r('app.float.font_lg'))
            .margin({ bottom: $r('app.float.vp_2') });

          Row() {
            Text('文件大小:')
              .fontSize($r('app.float.font_md'))
              .fontColor($r('app.color.text_secondary'));
            Text(`${this.fileSize.toFixed(2)} MB`)
              .fontSize($r('app.float.font_md'))
              .fontColor($r('app.color.text_blue'))
              .margin({ left: 8 });
          }
          .margin({ bottom: 2 });

          Row() {
            Text('解析状态:')
              .fontSize($r('app.float.font_md'))
              .fontColor($r('app.color.text_secondary'));
            Text(this.isParsing ? '解析中...' : (this.success ? '成功' : '未开始'))
              .fontSize($r('app.float.font_md'))
              .fontColor(this.isParsing ? Color.Red :
                (this.success ? Color.Green : $r('app.color.text_secondary')))
              .margin({ left: 8 });
          }
          .margin({ bottom: 2 });

          // 显示解析耗时
          Row() {
            Text('解析耗时:')
              .fontSize($r('app.float.font_md'))
              .fontColor($r('app.color.text_secondary'));
            Text(`${this.duration.toFixed(2)} ms`)
              .fontSize($r('app.float.font_md'))
              .fontColor($r('app.color.text_blue'))
              .margin({ left: 8 });
          }
          .margin({ bottom: 2 });

          // 显示解析速度
          Row() {
            Text('解析速度:')
              .fontSize($r('app.float.font_md'))
              .fontColor($r('app.color.text_secondary'));
            Text(this.duration > 0 ? `${(this.fileSize * 1000 / this.duration).toFixed(2)} MB/s` : '--')
              .fontSize($r('app.float.font_md'))
              .fontColor($r('app.color.text_blue'))
              .margin({ left: 8 });
          }
          .margin({ bottom: 2 });

          // 结果显示区域
          Text(this.result)
            .fontSize($r('app.float.font_md'))
            .fontColor(this.success ? Color.Green : $r('app.color.text_secondary'))
            .textAlign(TextAlign.Start)
            .width('100%');
        }
        .margin({
          left: $r('app.float.vp_16'),
          right: $r('app.float.vp_16'),
        })
        .alignItems(HorizontalAlign.Start)
        .flexGrow(1);

        // 4：方法执行区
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
              text: this.logContent,
              placeholder: $r('app.string.log_display_placeholder'),
            })
              .enabled(PageConstants.TEXTAREA_DISABLED)
              .borderRadius($r('app.float.vp_16'))
              .lineHeight($r('app.float.log_display_area_line_height'))
              .constraintSize({
                minHeight: $r('app.float.log_display_area_min_height')
              });
          }
          .constraintSize({
            maxHeight: 200
          })
          .borderRadius($r('app.float.vp_16'));

          Button('文件解析', { type: ButtonType.Capsule })
            .width('95%')
            .height($r('app.float.cell_min_height'))
            .fontColor($r('app.color.color_white'))
            .backgroundColor(this.isParsing ? Color.Gray : $r('app.color.text_blue'))
            .margin({ bottom: 15 })
            .stateEffect(!this.isParsing)
            .onClick(async () => {
              await this.onClickParseButton();
            });
        }
        .margin($r('app.float.log_display_area_margin'))
        .alignItems(HorizontalAlign.Start);
      }
      .margin({
        left: $r('app.float.vp_16'),
        right: $r('app.float.vp_16'),
        bottom: $r('app.float.vp_8')
      });
    };
  }

  private async onClickParseButton(): Promise<void> {
    if (this.isParsing || this.json === null) {
      promptAction.showToast({
        message: '请先点击任意文件加载内容',
        duration: 1000
      });
      return;
    }

    this.isParsing = true;
    this.result = '正在解析JSON文件...';
    const decodingResult = await taskpool.execute(concurrentParse, this.json) as BigJsonFileDecodingResult;
    this.json = null;
    this.onDecodingResult(decodingResult);
    this.isParsing = false;
  }

  private onDecodingResult(decodingResult: BigJsonFileDecodingResult): void {
    if (decodingResult.type === 'success') {
      this.duration = decodingResult.milliTimeCost;
      this.result = decodingResult.resultContent;
      this.logContent = decodingResult.logContent;
      this.success = true;
      promptAction.showToast({
        message: 'JSON文件解析完成',
        duration: 1000
      });
    } else {
      this.result = decodingResult.resultContent;
      this.logContent = decodingResult.logContent;
      this.success = false;
      promptAction.showToast({
        message: 'JSON文件解析失败',
        duration: 1000
      });
    }
  }
}

@Concurrent
async function concurrentParse(buffer: ArrayBuffer): Promise<BigJsonFileDecodingResult> {
  try {
    const startTime = systemDateTime.getTime(true);
    const jsonNode = TJSON.toJsonNodeFromBuffer(buffer);
    const decoded: ESObject = await jsonNode.toPlainObjectAsync();
    const endTime = systemDateTime.getTime(true);
    const duration = (endTime - startTime) / 1e6;
    return {
      type: 'success',
      milliTimeCost: duration,
      resultContent: `共解析${Object.keys(decoded).length}个顶层属性，耗时${duration.toFixed(2)}毫秒`,
      logContent: generateLogContent(decoded),
    };
  } catch (e) {
    return {
      type: 'failure',
      resultContent: `JSON文件解析失败: ${e.errorMessage || '未知错误'}`,
      logContent: `解析失败: ${e.errorMessage || '未知错误'}`
    };
  }
}