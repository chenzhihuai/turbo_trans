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
import { util } from '@kit.ArkTS';
import hiTraceMeter from '@ohos.hiTraceMeter';
import { defaultPatternAndNoSendable_required_test_pb2 } from '@hadss/turbotransprotobufcommon';

@HMRouter({ pageUrl: PageRouteConstants.BASIC_PROTOBUF_ENCODE })
@Component
export default struct ProtobufEncode {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '基础类型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    let message: defaultPatternAndNoSendable_required_test_pb2.Irequired_test_pb2 = {
      required_string_no_default: '123',
      required_string_has_default: '456',
      required_bytes_no_default: new Uint8Array([12, 45, 67]),
      required_bytes_has_default: new Uint8Array([12, 45, 67, 89]),
      required_enum_no_default: 1,
      required_enum_has_default: 0,
      required_message: new defaultPatternAndNoSendable_required_test_pb2.required_test_pb2_message(),
      required_int64_no_default: 12,
      required_int64_has_default: 0
    };
    console.log("begin encode native");
    hiTraceMeter.startTrace("encode-native", 1);
    let res = defaultPatternAndNoSendable_required_test_pb2.required_test_pb2.encode(message);
    hiTraceMeter.finishTrace("encode-native", 1);
    console.log("end encode native");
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
      CaseDescriptor({
        desc: this.title
      });
      LogContainer({ logString: this.logString });
    }.attributeModifier(this.baseContainerStyles);
  }
}