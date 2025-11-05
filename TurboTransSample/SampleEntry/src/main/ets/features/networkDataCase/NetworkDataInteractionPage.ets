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
import { ITSerializable, TJSON } from '@hadss/turbo-trans-json';
import { BaseContainerStyles, CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { socket } from '@kit.NetworkKit';
import { LengthMetrics } from '@kit.ArkUI';
import { createConnect, startRequest } from '../../common/NetworkConstants';
import { SerializableTestClass } from 'sampleentry/ets/model/sendableCase/SerializableTestClass';
import { lang } from '@kit.ArkTS';

@HMRouter({ pageUrl: PageRouteConstants.NETWORK_DATA_INTERACTION_PAGE })
@Component
export default struct NetworkDataInteractionPage {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '网络数据交互场景';
  @State logString: string = '';
  // 创建一个TCPSocketServer连接，返回一个TCPSocketServer对象。
  tcpServer: socket.TCPSocketServer = socket.constructTCPSocketServerInstance();

  aboutToDisappear(): void {
    this.tcpServer.off('connect');
  }

  build() {
    Flex({
      direction: FlexDirection.Column,
      justifyContent: FlexAlign.Start,
      alignItems: ItemAlign.Stretch,
    }) {
      NavBar({ title: this.title });
      CaseDescriptor({
        desc: this.title
      });
      LogContainer({ logString: this.logString });
      Blank().layoutWeight(1);

      Flex({
        direction: FlexDirection.Column,
        alignItems: ItemAlign.Stretch,
        space: { main: LengthMetrics.vp(8) }
      }) {
        // 删除本地存储的状态数据
        Button('创建服务端连接').onClick(() => {
          const serializableObj: SerializableTestClass =
            new SerializableTestClass('manger', 18, 'woman', [4, 5, 6]);
          createConnect(
            this.tcpServer,
            8080,
            (serializableObj as object as ITSerializable).toSendable()!
          );
          this.getUIContext().getPromptAction().showToast({
            message: '创建服务端连接成功',
            duration: 1000
          });
        }).height($r('app.float.vp_40'));

        //从本地存储反序列化并恢复状态
        Button('请求服务端数据').onClick(async () => {
          const data = await startRequest('http://127.0.0.1:8080');
          const dataArr = TJSON.fromString<SerializableTestClass>(data, SerializableTestClass);
          this.logString = `tcpServer响应体：${data}\n 反序列化: \n${dataArr.name}`;
        }).height($r('app.float.vp_40'));
      }.width('100%')
      .margin({ left: $r('app.float.vp_16') })
      .padding({ right: $r('app.float.vp_16'), top: $r('app.float.vp_16') });

    }.attributeModifier(this.baseContainerStyles);
  }
}