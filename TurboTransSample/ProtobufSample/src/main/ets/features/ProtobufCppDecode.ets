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
import { Isingular_test_pb3, singular_test_pb3, singular_test_pb3_message } from '../../../proto/singular_test_pb3';

@HMRouter({ pageUrl: PageRouteConstants.BASIC_PROTOBUF_CPP_DECODE })
@Component
export default struct ProtobufEncode {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '基础类型序列化';
  @State logString: string = '';
  @State encodeRes: ArrayBuffer | undefined = undefined;

  aboutToAppear(): void {
    let message: Isingular_test_pb3 =
      new singular_test_pb3({
        singular_string_no_default: "123",
        singular_bytes_no_default: new Uint8Array([12, 34, 5]),
        singular_enum_no_default: 1,
        singular_message: new singular_test_pb3_message({ content: "345" })
      });
    console.log("begin encode native");
    let res = encode(message, "singular_test_pb3");
    this.encodeRes = res;
    this.logString = JSON.stringify(res);
    import("../../../proto/required_test_pb2");
    import("../../../proto/singular_test_pb3");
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