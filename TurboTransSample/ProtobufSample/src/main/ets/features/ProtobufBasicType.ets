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
import { Isimple_test_pb2, simple_test_pb2 } from '../protobuf/simple_test_pb2';
import { genSimpleTestPb2Data, simpleTestPb2ToString } from '../utils/Util';

@HMRouter({ pageUrl: PageRouteConstants.PROTOBUF_BASIC_TYPE })
@Component
export default struct protobufBasicType {
  private title: string = '基础类型序列化';
  private messageSimple: Isimple_test_pb2 | undefined = undefined;
  private resSimple: ArrayBuffer | undefined = undefined;
  private resEnum: ArrayBuffer | undefined = undefined;
  @State logString: string | undefined = undefined;

  private messageToString(message: Isimple_test_pb2): string {
    return simpleTestPb2ToString(message);
  }

  printLog(newMsg: string) {
    let message = newMsg;
    this.logString = message;
  }

  aboutToDisappear(): void {
    this.resSimple = undefined;
    this.resEnum = undefined;
    this.messageSimple = undefined;
  }

  aboutToAppear(): void {
    this.messageSimple = genSimpleTestPb2Data();
    try {
      const encodeRes = simple_test_pb2.encode(this.messageSimple);
      if (!encodeRes) {
        this.printLog('序列化失败');
        return;
      }
      const decodeRes = simple_test_pb2.decode(encodeRes);
      if (!decodeRes) {
        this.printLog('反序列化失败');
        return;
      }
      this.logString = this.messageToString(decodeRes);
    } catch (error) {
      this.printLog('反序列化失败');
    }
  };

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