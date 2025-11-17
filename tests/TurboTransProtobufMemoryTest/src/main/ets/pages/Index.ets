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
import { defaultPatternAndNoSendable_bigdata, pbjs } from '@hadss/turbotransprotobufcommon';
import { getDataByLength } from 'libturbotransprotobufmemorytest.so';
import { hiTraceMeter } from '@kit.PerformanceAnalysisKit';

enum ButtonType {
  TURBO_TRANS_PROTOBUF_ENCODE,
  TURBO_TRANS_PROTOBUF_DECODE,
  PROTOBUF_JS_ENCODE,
  PROTOBUF_JS_DECODE,
}

@Entry
export struct Index {
  decodedObject: ESObject = undefined;
  length: number = 2000;
  seed: number = 1;
  data: ArrayBuffer | undefined;
  @State dataReady: boolean = false;
  @State uint8ArrayReady: boolean = false;
  @State turboTransDataReady: boolean = false;
  @State protobufjsDataReady: boolean = false;
  uint8Array: Uint8Array | undefined;
  turboTransData: defaultPatternAndNoSendable_bigdata.com.example.Resp | undefined;
  protobufJsData: pbjs.com.example.Resp | undefined;
  @State logString: string = '';

  build() {
    Column() {
      TextInput({ placeholder: '请输入数据数量' })
        .width('90%')
        .height(50)
        .margin(10)
        .fontSize(16)
        .type(InputType.Number)
        .onChange((value) => {
          this.length = Number(value);
        });

      TextInput({ placeholder: '请输入种子' })
        .width('90%')
        .height(50)
        .margin(10)
        .fontSize(16)
        .type(InputType.Number)
        .onChange((value) => {
          this.seed = Number(value);
        });

      Column() {
        Button($r('app.string.prepare_for_serialization'))
          .width(80)
          .height(40)
          .onClick(() => {
            this.dataReady = false;
            this.uint8ArrayReady = false;
            this.turboTransDataReady = false;
            this.protobufjsDataReady = false;
            this.data = getDataByLength(this.length > 0 ? this.length : 2000, this.seed);
            this.dataReady = true;
            this.uint8Array = new Uint8Array(this.data);
            this.uint8ArrayReady = true;
          });


        this.buildButton($r('app.string.TurboTransProtobufDeserialize'), ButtonType.TURBO_TRANS_PROTOBUF_DECODE, () => {
          if (!this.data) {
            this.logString = "反序列化失败";
            return;
          }
          const turboTransDecodeBeginTime = Date.now();
          hiTraceMeter.startTrace(`turbo_trans_decode`, 1);
          this.turboTransData = defaultPatternAndNoSendable_bigdata.com.example.Resp.decode(this.data);
          hiTraceMeter.finishTrace(`turbo_trans_decode`, 1);
          const turboTransDecodeEndTime = Date.now();
          this.turboTransDataReady = true;
          this.logString =
            "数据长度:" + this.data?.byteLength.toFixed(3) + "MB\n" + "turbo trans 反序列化耗时: " + (turboTransDecodeEndTime -
              turboTransDecodeBeginTime) + "ms\n";

        });
        this.buildButton($r('app.string.TurboTransProtobufSerialize'), ButtonType.TURBO_TRANS_PROTOBUF_ENCODE, () => {
          if (!this.turboTransData) {
            this.logString = "序列化失败";
            return;
          }
          const turboTransEncodeBeginTime = Date.now();
          hiTraceMeter.startTrace(`turbo_trans_encode`, 1);
          defaultPatternAndNoSendable_bigdata.com.example.Resp.encode(this.turboTransData);
          hiTraceMeter.finishTrace(`turbo_trans_encode`, 1);
          const turboTransEncodeEndTime = Date.now();
          this.logString =
            "数据长度:" + this.data?.byteLength.toFixed(3) + "MB\n" + "protobufjs 序列化耗时: " + (turboTransEncodeEndTime -
              turboTransEncodeBeginTime) + "ms\n";
        });
        this.buildButton($r('app.string.ProtobufJsDeserialize'), ButtonType.PROTOBUF_JS_DECODE, () => {
          if (!this.uint8Array) {
            this.logString = "反序列化失败";
            return;
          }
          const pbjsDecodeBeginTime = Date.now();
          hiTraceMeter.startTrace(`pbjs_decode`, 1);
          this.protobufJsData = pbjs.com.example.Resp.decode(this.uint8Array);
          hiTraceMeter.finishTrace(`pbjs_decode`, 1);
          const pbjsDecodeEndTime = Date.now();
          this.protobufjsDataReady = true;
          this.logString =
            "数据长度:" + this.data?.byteLength.toFixed(3) + "MB\n" + "turbo trans 反序列化耗时: " + (pbjsDecodeEndTime -
              pbjsDecodeBeginTime) + "ms\n";
        });
        this.buildButton($r('app.string.ProtobufJsSerialize'), ButtonType.PROTOBUF_JS_ENCODE, () => {
          if (!this.protobufJsData) {
            this.logString = "序列化失败";
            return;
          }
          const turboTransEncodeBeginTime = Date.now();
          hiTraceMeter.startTrace(`protobufjs_encode`, 1);
          pbjs.com.example.Resp.encode(this.protobufJsData)
            .finish();
          hiTraceMeter.finishTrace(`protobufjs_encode`, 1);
          const turboTransEncodeEndTime = Date.now();
          this.logString =
            "数据长度:" + this.data?.byteLength.toFixed(3) + "MB\n" + "protobufjs 序列化耗时: " + (turboTransEncodeEndTime -
              turboTransEncodeBeginTime) + "ms\n";
        });
        this.LogContainer();
      }
      .justifyContent(FlexAlign.SpaceAround)
      .width('100%')
      .margin(20);

      TextArea();
    }
    .width('100%')
    .height('100%')
    .padding(20);
  }

  getEnable(type: ButtonType): boolean {
    switch (type) {
      case ButtonType.TURBO_TRANS_PROTOBUF_ENCODE:
        return this.turboTransDataReady;
      case ButtonType.TURBO_TRANS_PROTOBUF_DECODE:
        return this.dataReady;
      case ButtonType.PROTOBUF_JS_ENCODE:
        return this.protobufjsDataReady;
      case ButtonType.PROTOBUF_JS_DECODE:
        return this.uint8ArrayReady;
    }
  }

  @Builder
  private buildButton(resource: Resource, type: ButtonType, func: () => void) {
    Button(resource)
      .height(40)
      .margin(10)
      .enabled(this.getEnable(type))
      .onClick(() => {
        func();
      });
  }

  @Builder
  private LogContainer() {

    Column({ space: 12 }) {
      Text($r('app.string.log_display_area'))
        .margin({
          top: "18vp",
          bottom: "8vp"
        })
        .fontWeight(FontWeight.Bold)
        .fontColor($r('sys.color.password_icon_focus_color'))
        .fontSize("18vp");
      Scroll() {
        TextArea({
          text: $$this.logString
        }).enabled(false);
      }.constraintSize({
        maxHeight: "300vp"
      }).borderRadius($r('sys.float.corner_radius_level9'));
    }.margin("16vp")
    .alignItems(HorizontalAlign.Start);
  };
}


