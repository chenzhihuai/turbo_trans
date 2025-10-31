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
import { systemDateTime } from '@kit.BasicServicesKit';
import util from '@ohos.util';
import { application, Context } from '@kit.AbilityKit';

@HMRouter({ pageUrl: PageRouteConstants.BIG_JSONFILE_DECODE_PAGE })
@Component
export default struct BigJsonFileDecodePage {
  private desc: ResourceStr = $r('app.string.big_jsonfile_decode_desc');
  private jsonFiles: string[] = [
    // JSON文件下载URL https://sample.json-format.com/
    'citylots.json',
    '200MB_1.json',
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
  private extractPreviewText() {
    if (!this.json || this.json.byteLength === 0) {
      this.previewText = '文件内容为空';
      return;
    }

    try {
      const decoder = util.TextDecoder.create('utf-8');
      const fullText = decoder.decode(new Uint8Array(this.json));
      if (fullText.length <= 150) {
        this.previewText = fullText;
      } else {
        this.previewText = fullText.substring(0, 150) + '...';
      }
    } catch (error) {
      this.previewText = '预览解析失败';
    }
  }

  // 切换JSON文件
  private changeJsonType(index: number) {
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

  // 生成日志内容的方法
  private generateLogContent(obj: ESObject, value: string = '', depth: number = 0): string {
    if (typeof obj === null || obj === undefined) {
      return '解析结果为空';
    }
    let log = `============ 第${depth}层 ============\n`;
    if (Array.isArray(obj)) {
      log += `当前结构为数组，元素个数为: ${obj.length}\n`;
      log += this.generateLogContent(obj[0], '[0]', depth + 1);
      return log;
    } else if (typeof obj === 'object') {
      const keys = Object.keys(obj);
      log += `当前结构为对象，Key数量为: ${keys.length}\n`;
      log += '展示前三个{Key: Value}：\n';
      const count = Math.min(3, keys.length);
      for (let i = 0; i < count; i++) {
        const key = keys[i];
        let value: ESObject = obj[key];
        log += `{${key}: `;

        if (Array.isArray(value)) {
          log += `Array[${value.length}]}\n`;
        } else if (value && typeof value === 'object') {
          log += `Object{${Object.keys(value).length}}}\n`;
        } else if (value && typeof value === 'string') {
          log += `"${value}"}\n`;
        } else {
          log += `${value}}\n`;
        }
      }

      if (keys.length > 0) {
        const firstKey = keys[0];
        let firstValue: ESObject = obj[firstKey];

        log += this.exploreDeepValue(firstValue, value + '.' + firstKey, depth + 1);
      }
      return log;
    }
    return `解析结果为基本类型：${obj.toString()}`;
  }

  // 递归探索对象深层值
  private exploreDeepValue(value: ESObject, path: string, depth: number): string {
    let log = `============ 第${depth}层 ============\n` + '深搜到的第一个最底层元素:\n';
    ;
    if (depth > 30) { // 防止无限递归
      return log + `${path}: [已达到最大探索深度]\n`;
    }

    if (value === null || value === undefined) {
      return log + `{${path}: ${value}}\n`;
    }

    if (typeof value !== 'object') {
      if (typeof value === 'string') {
        return log + `{${path}: "${value}"}\n`;
      } else {
        return log + `{${path}: ${value}}\n`;
      }
    }

    if (Array.isArray(value)) {
      if (value.length === 0) {
        return log + `{${path}: [] (空数组)}\n`;
      }
      return this.exploreDeepValue(value[0], path + '.' + '[0]', depth + 1);
    }

    const keys = Object.keys(value);
    if (keys.length === 0) {
      return log + `{${path}: {} (空对象)}\n`;
    }

    const firstKey = keys[0];
    return this.exploreDeepValue(value[firstKey], path + '.' + firstKey, depth + 1);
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

            Span('|')
              .fontColor($r('app.color.text_secondary'));

            Span(this.jsonFiles[2])
              .fontColor($r('app.color.text_blue'))
              .onClick(() => this.changeJsonType(2));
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
              if (this.isParsing || this.json === null) {
                promptAction.showToast({
                  message: '请先点击任意文件加载内容',
                  duration: 1000
                });
                return;
              }

              this.isParsing = true;
              this.result = '正在解析JSON文件...';

              try {
                // 记录开始时间
                const startTime = systemDateTime.getTime(true);

                // 执行解析
                let jsonNode = TJSON.toJsonNodeFromBuffer(this.json);
                let obj: ESObject = await jsonNode.toPlainObjectAsync();
                this.json = null;

                // 计算耗时
                const endTime = systemDateTime.getTime(true);
                this.duration = (endTime - startTime) / 1e6;

                // 生成日志内容
                this.logContent = this.generateLogContent(obj);

                // 更新结果
                this.success = true;
                this.result = `共解析${Object.keys(obj).length}个顶层属性，耗时${this.duration.toFixed(2)}毫秒`;

                promptAction.showToast({
                  message: 'JSON文件解析完成',
                  duration: 1000
                });
              } catch (e) {
                this.success = false;
                this.result = `JSON文件解析失败: ${e.message || '未知错误'}`;
                this.logContent = `解析失败: ${e.message || '未知错误'}`;
                promptAction.showToast({
                  message: 'JSON文件解析失败',
                  duration: 1000
                });
              } finally {
                this.isParsing = false;
              }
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
}