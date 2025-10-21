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
import { SendableTestClass } from '../sendableCase/SendableTestClass';
import { collections, taskpool } from '@kit.ArkTS';
import { Person } from 'sampleentry/ets/model/Person';
import { SerializableTestClass } from 'sampleentry/ets/features/comprehensiveUseCase/SerializableTestClass';

class SocketInfo {
  message: ArrayBuffer = new ArrayBuffer(1);
  remoteInfo: socket.SocketRemoteInfo = {} as socket.SocketRemoteInfo;
}

@Concurrent
function createConnectTaskFunc(sendableObj: SendableTestClass) {
  let tcpServer: socket.TCPSocketServer = socket.constructTCPSocketServerInstance();
  // 绑定本地IP地址和端口，进行监听。
  let ipAddress: socket.NetAddress = {} as socket.NetAddress;
  ipAddress.address = "127.0.0.1";
  ipAddress.port = 8081;
  tcpServer.listen(ipAddress).then(() => {
    console.info('tcpServer listen success');
  }).catch((err: BusinessError) => {
    console.error('tcpServer listen fail');
  });
  taskpool.Task.sendData('success');

  // 订阅TCPSocketServer的connect事件，客户端与服务端建立连接后，返回一个TCPSocketConnection对象，用于与客户端通信。
  tcpServer.on("connect", (client: socket.TCPSocketConnection) => {
    // client即为建立连接后获取到的连接对象，可以通过该对象订阅TCPSocketConnection相关的事件。
    client.on("close", () => {
      console.info("tcpServer on close success");
      tcpServer.off("connect");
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
      const person = new SerializableTestClass(sendableObj.name, sendableObj.age, sendableObj.sex, sendableObj.arr);
      // 序列化
      const body = TJSON.encodeToString(person, SerializableTestClass);
      // const person = new Person(true, 29, 'dty', 100_000n)
      // // 序列化
      // const body = TJSON.encodeToString(person, Person);
      tcpSendOptions.data = [
        'HTTP/1.1 200 OK',
        'Content-Type: text/html; charset=utf-8',
        'Content-Length: ' + body.length,
        'Connection: close',
        '',
        body
      ].join('\r\n');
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

@Concurrent
function requestTaskFunc() {
  // 创建请求对象
  let httpRequest = http.createHttp();

  httpRequest.request(
    "http://127.0.0.1:8081",
    {
      method: http.RequestMethod.POST,
      header: { 'Content-Type': 'application/json' },
      extraData: "data to send",
    },
    (err: BusinessError, data: http.HttpResponse) => {
      if (!err) {
        console.info('tcpServer响应码：', data.responseCode);
        console.info('tcpServer响应体：', JSON.stringify(data.result));
        const dataArr = TJSON.decodeFromString<SerializableTestClass>(data.result as string, SerializableTestClass);
        taskpool.Task.sendData('dataArr');
      } else {
        console.error('tcpServer请求失败：', JSON.stringify(err));
      }
      httpRequest.destroy(); // 销毁请求对象
    }
  );
  taskpool.Task.sendData('dataArr1');
}

@HMRouter({ pageUrl: PageRouteConstants.COMPREHENSIVE_USE_PAGE })
@ComponentV2
export default struct ComprehensiveUsePage {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '综合使用场景';
  @Local SerializableObj: SerializableTestClass =
    new SerializableTestClass('manger', 18, 'woman', new collections.Array<number>(4, 5, 6));
  private sendableObj: SendableTestClass =
    new SendableTestClass('John', 20, 'man', new collections.Array<number>(1, 2, 3));
  private createConnectTask: taskpool.Task = new taskpool.Task(createConnectTaskFunc, this.sendableObj);
  private requestTask: taskpool.Task = new taskpool.Task(requestTaskFunc);

  startRequest() {
    // 创建请求对象
    let httpRequest = http.createHttp();

    httpRequest.request(
      "http://127.0.0.1:8081",
      {
        method: http.RequestMethod.POST,
        header: { 'Content-Type': 'application/json' },
        extraData: "data to send",
      },
      (err: BusinessError, data: http.HttpResponse) => {
        if (!err) {
          console.info('tcpServer响应码：', data.responseCode);
          console.info('tcpServer响应体：', JSON.stringify(data.result));
          // this.SerializableObj =
          TJSON.decodeFromString<SerializableTestClass>(data.result as string, SerializableTestClass);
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
      Column({ space: 8 }) {
        Row() {
          Text('name:')
            .fontSize(14)
            .fontColor($r('app.color.text_primary'))
            .width(80);

          Text(this.SerializableObj.name)
            .fontSize(14)
            .fontColor($r('app.color.text_secondary'))
            .layoutWeight(1)
            .textAlign(TextAlign.Start);
        }
        .width('100%')
        .alignItems(VerticalAlign.Center);

        Row() {
          Text('age:')
            .fontSize(14)
            .fontColor($r('app.color.text_primary'))
            .width(80);

          Text(this.SerializableObj.age.toString())
            .fontSize(14)
            .fontColor($r('app.color.text_secondary'))
            .layoutWeight(1)
            .textAlign(TextAlign.Start);
        }
        .width('100%')
        .alignItems(VerticalAlign.Center);

        Row() {
          Text('sex:')
            .fontSize(14)
            .fontColor($r('app.color.text_primary'))
            .width(80);

          Text(this.SerializableObj.sex)
            .fontSize(14)
            .fontColor($r('app.color.text_secondary'))
            .layoutWeight(1)
            .textAlign(TextAlign.Start);
        }
        .width('100%')
        .alignItems(VerticalAlign.Center);

        Row() {
          Text('arr:')
            .fontSize(14)
            .fontColor($r('app.color.text_primary'))
            .width(80);

          Text(this.SerializableObj.arr.toString())
            .fontSize(14)
            .fontColor($r('app.color.text_secondary'))
            .layoutWeight(1)
            .textAlign(TextAlign.Start);
        }
        .width('100%')
        .alignItems(VerticalAlign.Center);
      }
      .alignItems(HorizontalAlign.Start)
      .padding(12)
      .width('100%');

      Blank().layoutWeight(1);

      Flex({
        direction: FlexDirection.Column,
        alignItems: ItemAlign.Stretch,
        space: { main: LengthMetrics.vp(8) }
      }) {
        Button('创建服务端连接').onClick(() => {
          this.getUIContext().getPromptAction().showToast({
            message: '创建服务端连接成功',
            duration: 1000
          });
          taskpool.execute(this.createConnectTask);
          this.createConnectTask.onReceiveData((data: string) => {
            console.log('tcpServer--1', data);
          });
        }).height($r('app.float.vp_40'));

        Button('请求服务端数据').onClick(() => {
          // taskpool.execute(this.requestTask)
          // this.requestTask.onReceiveData((dataArr:string)=>{
          //   console.log('tcpServer--2',dataArr);
          // })
          this.startRequest();
        }).height($r('app.float.vp_40'));
      }.width('100%')
      .margin({ left: $r('app.float.vp_16') })
      .padding({ right: $r('app.float.vp_16'), top: $r('app.float.vp_16') });

    }.attributeModifier(this.baseContainerStyles);
  }
}