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
import { BaseContainerStyles, CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { socket } from '@kit.NetworkKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { http } from '@kit.NetworkKit';
import { LengthMetrics } from '@kit.ArkUI';
import { Person } from 'sampleentry/ets/model/Person';

class SocketInfo {
  message: ArrayBuffer = new ArrayBuffer(1);
  remoteInfo: socket.SocketRemoteInfo = {} as socket.SocketRemoteInfo;
}

@HMRouter({ pageUrl: PageRouteConstants.NETWORK_DATA_INTERACTION_PAGE })
@Component
export default struct NetworkDataInteractionPage {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '网络数据交互场景';
  @State logString: string = '';
  // 创建一个TCPSocketServer连接，返回一个TCPSocketServer对象。
  tcpServer: socket.TCPSocketServer = socket.constructTCPSocketServerInstance();

  aboutToDisappear(): void {
    this.tcpServer.off("connect");
  }

  // 构建HTTP响应报文
  buildHttpResponse(): string {
    const person = new Person(true, 29, 'dty', 100_000n)
    // 序列化
    const perSonStr = TJSON.encodeToString(person, Person);

    const body = perSonStr;
    return [
      'HTTP/1.1 200 OK',
      'Content-Type: text/html; charset=utf-8',
      'Content-Length: ' + body.length,
      'Connection: close',
      '',
      body
    ].join('\r\n');
  }

  createConnect() {
    // 绑定本地IP地址和端口，进行监听。
    let ipAddress: socket.NetAddress = {} as socket.NetAddress;
    ipAddress.address = "127.0.0.1";
    ipAddress.port = 8080;
    this.tcpServer.listen(ipAddress).then(() => {
      console.info('tcpServer listen success');
    }).catch((err: BusinessError) => {
      console.error('tcpServer listen fail');
    });

    // 订阅TCPSocketServer的connect事件，客户端与服务端建立连接后，返回一个TCPSocketConnection对象，用于与客户端通信。
    this.tcpServer.on("connect", (client: socket.TCPSocketConnection) => {
      // client即为建立连接后获取到的连接对象，可以通过该对象订阅TCPSocketConnection相关的事件。
      client.on("close", () => {
        console.info("tcpServer on close success");
      });
      client.on("message", (value: SocketInfo) => {
        let buffer = value.message;
        let dataView = new DataView(buffer);
        let str = "";
        for (let i = 0; i < dataView.byteLength; ++i) {
          str += String.fromCharCode(dataView.getUint8(i));
        }
        console.info("tcpServer received message--:" + str);
        console.info("tcpServer received address--:" + value.remoteInfo.address);
        console.info("tcpServer received family--:" + value.remoteInfo.family);
        console.info("tcpServer received port--:" + value.remoteInfo.port);
        console.info("tcpServer received size--:" + value.remoteInfo.size);

        // 向客户端发送数据。
        let tcpSendOptions: socket.TCPSendOptions = {} as socket.TCPSendOptions;
        tcpSendOptions.data = this.buildHttpResponse();
        console.log('111111111',tcpSendOptions.data);
        client.send(tcpSendOptions).then(() => {
          console.info('tcpServer send success');
        }).catch((err: Object) => {
          console.error('tcpServer send fail: ' + JSON.stringify(err));
        });

        // 关闭与客户端的连接。
        client.close().then(() => {
          console.info('tcpServer close success');
        }).catch((err: BusinessError) => {
          console.error('tcpServer close fail');
        });

        // 取消TCPSocketConnection相关的事件订阅。
        setTimeout(() => {
          client.off("message");
          client.off("close");
        }, 10 * 1000);
      });
    });
  }

  startRequest() {
    // 创建请求对象
    let httpRequest = http.createHttp();

    httpRequest.request(
      "http://127.0.0.1:8080",
      {
        method: http.RequestMethod.POST,
        header: { 'Content-Type': 'application/json' },
        extraData: "data to send",
      },
      (err: BusinessError, data: http.HttpResponse) => {
        if (!err) {
          console.info('tcpServer响应码：', data.responseCode);
          console.info('tcpServer响应体：', JSON.stringify(data.result));
          const dataArr = TJSON.decodeFromString<Person>(data.result as string,Person)
          this.logString = `tcpServer响应体：${data.result}\n 反序列化: \n${dataArr.name}`
        } else {
          console.error('tcpServer请求失败：', JSON.stringify(err));
        }
        httpRequest.destroy(); // 销毁请求对象
      }
    );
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
          this.createConnect();
          this.getUIContext().getPromptAction().showToast({
            message:'创建服务端连接成功',
            duration:1000
          })
        }).height($r('app.float.vp_40'));

        //从本地存储反序列化并恢复状态
        Button('请求服务端数据').onClick(() => {
          this.startRequest();
        }).height($r('app.float.vp_40'));
      }.width('100%')
      .margin({ left: $r('app.float.vp_16') })
      .padding({ right: $r('app.float.vp_16'), top: $r('app.float.vp_16') });

    }.attributeModifier(this.baseContainerStyles);
  }
}