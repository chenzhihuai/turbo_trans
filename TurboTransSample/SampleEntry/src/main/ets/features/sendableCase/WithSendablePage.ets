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
import { ErrorEvent, lang, MessageEvents, worker } from '@kit.ArkTS';
import { SerializableTestClass } from 'sampleentry/ets/model/sendableCase/SerializableTestClass';

@HMRouter({ pageUrl: PageRouteConstants.WITH_SENDABLE_PAGE })
@ComponentV2
export default struct WithSendablePage {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '结合sendable使用';
  @Local logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  buildLogString() {
    // 创建Worker对象
    let workerInstance = new worker.ThreadWorker('../../workers/SendableWorker.ets');

    // 注册onmessage回调，捕获宿主线程接收到来自其创建的Worker通过workerPort.postMessage接口发送的消息。该回调在宿主线程执行
    workerInstance.onmessage = (e: MessageEvents) => {
      let data: lang.ISendable = e.data as lang.ISendable;
      console.info('workerInstance onmessage is: ', JSON.stringify(data));

      const serializableObj: SerializableTestClass = TJSON.toOrigin<SerializableTestClass>(data);
      const sendableStr = TJSON.toString(serializableObj, SerializableTestClass);
      const serializableTest = TJSON.fromString<SerializableTestClass>(sendableStr, SerializableTestClass);
      this.logString = `多线程获取的数据\n序列化: \n` + `sendableStr: ${sendableStr}\n` +
        `反序列化: \n` +
        ` serializableTest.name: ${serializableTest.name}\n serializableTest.arr: ${serializableTest.arr}\n `;
    };

    // 注册onAllErrors回调，捕获Worker线程的onmessage回调、timer回调以及文件执行等流程产生的全局异常。该回调在宿主线程执行
    workerInstance.onAllErrors = (err: ErrorEvent) => {
      console.error('workerInstance onAllErrors message is: ' + err.message);
    };

    // 注册onmessageerror回调，当Worker对象接收到无法序列化的消息时被调用，在宿主线程执行
    workerInstance.onmessageerror = () => {
      console.error('workerInstance onmessageerror');
    };

    // 注册onexit回调，当Worker销毁时被调用，在宿主线程执行
    workerInstance.onexit = (e: number) => {
      // Worker正常退出时，code为0；异常退出时，code为1
      console.info('workerInstance onexit code is: ', e);
    };

    const serializableObj: SerializableTestClass =
      new SerializableTestClass('John', 20, 'man', [1, 2, 3]);

    // 发送消息给Worker线程
    workerInstance.postMessage(
      (serializableObj as object as ITSerializable).toSendable()!
    );

    setTimeout(() => {
      //销毁Worker线程并停止Worker线程接收消息
      workerInstance.terminate();
    }, 500);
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
    }.attributeModifier(this.baseContainerStyles);
  }
}