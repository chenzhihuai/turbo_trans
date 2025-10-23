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
import { LengthMetrics } from '@kit.ArkUI';
import { SendableTestClass } from '../../model/sendableCase/SendableTestClass';
import { collections, taskpool } from '@kit.ArkTS';
import { createConnect, startRequest } from '../../common/NetworkConstants';
import { SerializableTestClass } from 'sampleentry/ets/model/sendableCase/SerializableTestClass';

@Concurrent
function createConnectTaskFunc(sendableObj: SendableTestClass) {
  let tcpServer: socket.TCPSocketServer = socket.constructTCPSocketServerInstance();
  const serializableObj: SerializableTestClass =
    new SerializableTestClass(sendableObj.name, sendableObj.age, sendableObj.sex, sendableObj.arr);
  createConnect(tcpServer,8081,serializableObj);
  taskpool.Task.sendData('success');
}

@Concurrent
async function requestTaskFunc() {
  const data = await startRequest('http://127.0.0.1:8081');
  taskpool.Task.sendData(data);
}

@HMRouter({ pageUrl: PageRouteConstants.COMPREHENSIVE_USE_PAGE })
@ComponentV2
export default struct ComprehensiveUsePage {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '综合使用场景';
  @Local logString: string = '';
  @Local serializableTestObj: SerializableTestClass =
    new SerializableTestClass('manger', 18, 'woman', new collections.Array<number>(4, 5, 6));
  private sendableObj: SendableTestClass =
    new SendableTestClass('John', 20, 'man', new collections.Array<number>(1, 2, 3));
  private createConnectTask: taskpool.Task = new taskpool.Task(createConnectTaskFunc, this.sendableObj);
  private requestTask: taskpool.Task = new taskpool.Task(requestTaskFunc);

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

          Text(this.serializableTestObj.name)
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

          Text(this.serializableTestObj.age.toString())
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

          Text(this.serializableTestObj.sex)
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

          Text(this.serializableTestObj.arr.toString())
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

      LogContainer({ logString: this.logString });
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
          taskpool.execute(this.requestTask)
          this.requestTask.onReceiveData((dataArr:string)=>{
            console.log('tcpServer--2',dataArr);
            this.logString = `请求服务端数据：${dataArr}`
            this.serializableTestObj = TJSON.decodeFromString<SerializableTestClass>(dataArr, SerializableTestClass)
          })
        }).height($r('app.float.vp_40'));
      }.width('100%')
      .margin({ left: $r('app.float.vp_16') })
      .padding({ right: $r('app.float.vp_16'), top: $r('app.float.vp_16') });

    }.attributeModifier(this.baseContainerStyles);
  }
}