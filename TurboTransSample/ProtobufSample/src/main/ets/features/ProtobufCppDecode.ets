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
import { encode } from '@hadss/turbo-trans-protobuf';
import { BaseContainerStyles, CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { getRepeatedTestPb3DecodeRes } from 'libprotobufsample.so';
import { util } from '@kit.ArkTS';
import { defaultPatternAndNoSendable_repeated_test_pb3 } from '@hadss/turbotransprotobufcommon';

@HMRouter({ pageUrl: PageRouteConstants.BASIC_PROTOBUF_CPP_DECODE })
@Component
export default struct ProtobufEncode {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '基础类型序列化';
  @State logString: string = '';
  encodeRes: ArrayBuffer | undefined = undefined;

  async aboutToAppear(): Promise<void> {
    let message: defaultPatternAndNoSendable_repeated_test_pb3.Irepeated_test_pb3 = {
      repeated_string: ["abc", "def"],
      repeated_bytes: [new Uint8Array([12, 3, 5, 2]), new Uint8Array([4, 2, 4, 2, 3, 4])],
      repeated_enum: [2, 1, 1, 0],
      repeated_message: [new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message({ content: "test" }),
        new defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3_message({ content: "demo" })],
      repeated_int64: [10]
    }
    let res = defaultPatternAndNoSendable_repeated_test_pb3.repeated_test_pb3.encode(message);
    this.encodeRes = res;
    let decoder = util.TextDecoder.create("utf-8");
    let decodeStr = decoder.decodeToString(new Uint8Array(res));
    this.logString = decodeStr;
  }

  build() {
    Flex({
      direction: FlexDirection.Column,
      justifyContent: FlexAlign.Start,
      alignItems: ItemAlign.Stretch,
    }) {
      NavBar({ title: this.title });
      Button("序列化").onClick(() => {
        let res = getRepeatedTestPb3DecodeRes(this.encodeRes);
        this.logString = res;
      });
      CaseDescriptor({
        desc: this.title
      });
      LogContainer({ logString: this.logString });
    }.attributeModifier(this.baseContainerStyles);
  }
}