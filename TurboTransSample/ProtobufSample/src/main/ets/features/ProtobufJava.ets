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
import { CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { LengthMetrics } from '@kit.ArkUI';
import { com } from '../protobuf/order_data';
import { getUint8ArrayChecksum, orderQueryResponseToString } from '../utils/Util';

@HMRouter({ pageUrl: PageRouteConstants.PROTOBUF_JAVA })
@Component
export default struct protobufJava {
  private title: string = 'Java序列化交互';
  private messageSimple: com.hadss.OrderQueryResponse | undefined = undefined;
  private res_simple: ArrayBuffer | undefined = undefined;
  private bin: Uint8Array | undefined = undefined;
  @State logString: string = '';

  private messageToString(message: com.hadss.OrderQueryResponse): string {
    return orderQueryResponseToString(message);
  }

  printLog(newMsg: string) {
    let message = newMsg;
    this.logString = message;
  }

  aboutToDisappear(): void {
    this.res_simple = undefined;
    this.messageSimple = undefined;
  }

  aboutToAppear(): void {
    const context = getContext(this).createModuleContext('ProtobufSample');
    try {
      const bin = context.resourceManager.getRawFileContentSync('OrderData_java.bin');
      this.bin = bin;
      this.messageSimple = com.hadss.OrderQueryResponse.decode(bin.buffer as ArrayBuffer);
    } catch (error) {
      console.log('构造数据失败', error);
    }
    if (!this.messageSimple) {
      return;
    }
    this.logString = this.messageToString(this.messageSimple);
  }

  build() {
    Column() {
      Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Stretch }) {
        NavBar({ title: this.title });
        CaseDescriptor({
          desc: this.title
        });
        LogContainer({ logString: this.logString });
      }
      .flexGrow(2)
      .height(0);

      Flex({
        direction: FlexDirection.Column,
        alignItems: ItemAlign.Stretch,
        justifyContent: FlexAlign.Center,
        space: { main: LengthMetrics.vp(8) }
      }) {
        Button('ProtoBuf序列化').onClick(() => {
          if (!this.messageSimple || !this.bin) {
            return;
          }
          try {
            this.res_simple = com.hadss.OrderQueryResponse.encode(this.messageSimple);
          } catch (error) {
            this.logString = '序列化失败';
            return;
          }
          if (!this.res_simple) {
            this.logString = '序列化失败';
            return;
          }
          this.logString =
            `序列化成功\n数据长度:${this.res_simple?.byteLength}\n原始数据checksum:${getUint8ArrayChecksum(this.bin)}\n` +
              `序列化数据checksum:${getUint8ArrayChecksum(new Uint8Array(this.res_simple))}`;
        }).height($r('app.float.vp_40'));
        Button('ProtoBuf反序列化').onClick(() => {
          if (this.res_simple) {
            try {
              let ret_simple =
                com.hadss.OrderQueryResponse.decode(this.res_simple) as com.hadss.OrderQueryResponse;
              this.logString = this.messageToString(ret_simple);
              return;
            } catch (error) {
              console.log('begin decode native', error);
            }
          }
          this.logString = '反序列化失败';
        }).height($r('app.float.vp_40'));
      }
      .flexGrow(1)
      .height(0)
      .width('100%')
      .margin({
        top: 20
      });
    }
    .height('100%');
  };
}