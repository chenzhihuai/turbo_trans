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
import { BaseContainerStyles, CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { defaultPatternAndNoSendable_singular_test_pb3 } from '@hadss/turbotransprotobufcommon';

@HMRouter({ pageUrl: PageRouteConstants.BASIC_PROTOBUF_DECODE })
@Component
export default struct ProtobufEncode {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '基础类型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    let message: defaultPatternAndNoSendable_singular_test_pb3.Isingular_test_pb3 =
      new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3({
        singular_string_no_default: "123",
        singular_bytes_no_default: new Uint8Array([12, 34, 5]),
        singular_enum_no_default: 1,
        singular_message: new defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3_message({
          content: "345"
        })
      });
    console.log("begin encode native");
    let res = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.encode(message);
    if (!res) {
      console.error("encode res is undefined");
      return;
    }
    let decodeRes = defaultPatternAndNoSendable_singular_test_pb3.singular_test_pb3.decode(res);
    this.logString = "upb ==> " + JSON.stringify(decodeRes);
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