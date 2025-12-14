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
import { taskpool, util } from '@kit.ArkTS';
import { Isimple_test_pb2, simple_test_pb2 } from '../protobuf/simple_test_pb2';
import { genSimpleTestPb2Data, simpleTestPb2ToString } from '../utils/Util';

@HMRouter({ pageUrl: PageRouteConstants.PROTOBUF_SENDABLE })
@Component
export default struct protobufSendable {
  private title: string = '基础类型Sendable序列化';
  private message_simple: Isimple_test_pb2 | undefined = undefined;
  @State logString: string = '';

  private messageToString(message: Isimple_test_pb2): string {
    return simpleTestPb2ToString(message);
  }

  aboutToDisappear(): void {
    this.message_simple = undefined;
  }

  printLog(newMsg: string) {
    let message = newMsg;
    message += newMsg;
    this.logString = message;
  }

  async aboutToAppear(): Promise<void> {
    this.message_simple = genSimpleTestPb2Data();

    let simpleCls = simple_test_pb2.create(this.message_simple);
    let encodeRes: ArrayBuffer | undefined;
    try {
      encodeRes = await taskpool.execute(encode, simpleCls) as ArrayBuffer | undefined;
    } catch (error) {
      this.printLog('序列化失败');
      return;
    }
    let ret_simple: simple_test_pb2 | undefined;
    try {
      ret_simple = await taskpool.execute(decode, encodeRes) as simple_test_pb2 | undefined;
    } catch (error) {
      this.printLog('反序列化失败');
    }
    if (!ret_simple) {
      this.printLog('反序列化失败');
      return;
    }
    const hash = util.getHash(ret_simple);
    const taskPoolHash = await taskpool.execute(getHash, ret_simple);
    if (hash === taskPoolHash) {
      console.log('[Thread] Same execution');
    } else {
      console.log('[Thread] Different execution');
      this.printLog('反序列化失败');
      return;
    }
    this.logString = this.messageToString(this.message_simple);
  }

  build() {
    Column() {
      Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Stretch }) {
        NavBar({ title: this.title });
        CaseDescriptor({
          desc: this.title
        });
        LogContainer({ logString: this.logString });
      }.height('80%');

    };
  };
}

@Concurrent
function getHash(obj: ESObject): number {
  return util.getHash(obj);
}

@Concurrent
function encode(simpleCls: simple_test_pb2): ArrayBuffer | undefined {
  try {
    const res = simple_test_pb2.encode(simpleCls);
    console.log('序列化成功');
    return res;
  } catch (error) {
    console.log('序列化失败');
    return undefined;
  }
}

@Concurrent
function decode(arrayBuffer: ArrayBuffer): simple_test_pb2 | undefined {
  try {
    const res = simple_test_pb2.decode(arrayBuffer);
    console.log('反序列化成功');
    return res;
  } catch (error) {
    console.log('反序列化失败');
    return undefined;
  }
}