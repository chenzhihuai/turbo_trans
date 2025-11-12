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
import { getAllTypesBySize } from 'libprotobufsample.so';
import { camelCaseAndNoSendable_all_types } from '@hadss/turbotransprotobufcommon';
import { pbjs } from '@hadss/turbotransprotobufcommon';
import { compareUint8Array } from '../utils/util';

@HMRouter({ pageUrl: PageRouteConstants.PERFORMANCE })
@Component
export default struct Performance {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '性能对比';
  data: ArrayBuffer | undefined = undefined;
  @State logString: string = '';

  aboutToAppear(): void {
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
      Button('获取数据').onClick(() => {
        this.data = getAllTypesBySize(1);
      });

      Button('序列化').onClick(() => {
        if (!this.data) {
          return;
        }

        const turboTransProtobufDecodeRes = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(this.data);

        if (!turboTransProtobufDecodeRes) {
          return;
        }

        let uint8array = new Uint8Array(this.data);
        const tprotobufJsProtobufDecodeRes = pbjs.proto_perf_test.DataSet.decode(uint8array);

        const turboTransEncodeBeginTime = Date.now();
        const turboTransProtobufEncodeRes: ArrayBuffer | undefined =
          camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.encode(turboTransProtobufDecodeRes);
        const turboTransEncodeEndTime = Date.now();


        const protobufjsDecodeBeginTime = Date.now();
        const protobufJsProtobufEncodeRes: Uint8Array =
          pbjs.proto_perf_test.DataSet.encode(tprotobufJsProtobufDecodeRes).finish();
        const protobufjsEncodeEndTime = Date.now();

        let res1 = pbjs.proto_perf_test.DataSet.decode(protobufJsProtobufEncodeRes);
        let res2 =
          camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(protobufJsProtobufEncodeRes.buffer as ArrayBuffer);
        console.log("pbjs是否相等:", JSON.stringify(res1) === JSON.stringify(tprotobufJsProtobufDecodeRes));
        console.log("turbotrans是否相等:", JSON.stringify(res2, (key, value: ESObject): ESObject => {
          if (typeof value === 'bigint') {
            return value.toString();
          }
          return value;
        }) === JSON.stringify(turboTransProtobufDecodeRes, (key, value: ESObject): ESObject => {
          if (typeof value === 'bigint') {
            return value.toString();
          }
          return value;
        }));


        if (!turboTransProtobufEncodeRes) {
          return;
        }
        const turboTransProtobufEncodeResCompare =
          compareUint8Array(new Uint8Array(this.data), new Uint8Array(turboTransProtobufEncodeRes));
        const tprotobufJsProtobufEncodeResCompare =
          compareUint8Array(new Uint8Array(this.data), protobufJsProtobufEncodeRes);


        this.logString =
          "数据长度:" + this.data.byteLength + "\n" + "turbo trans 反序列化耗时: " + (turboTransEncodeEndTime -
            turboTransEncodeBeginTime) + "ms\n" + "protobufjs反序列化耗时: " +
            (protobufjsEncodeEndTime - protobufjsDecodeBeginTime) + "ms\n" + "turbo trans是否和原始数据保持一致:" +
            turboTransProtobufEncodeResCompare;
      });


      Button('反序列化').onClick(() => {
        if (!this.data) {
          return;
        }
        const turboTransDecodeBeginTime = Date.now();
        const turboTransProtobufDecodeRes = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(this.data);
        const turboTransDecodeEndTime = Date.now();

        let uint8array = new Uint8Array(this.data);
        const protobufjsDecodeBeginTime = Date.now();
        const protobufJsProtobufDecodeRes = pbjs.proto_perf_test.DataSet.decode(uint8array);
        const protobufjsDecodeEndTime = Date.now();
        this.logString =
          "数据长度:" + this.data.byteLength + "\n" + "turbo trans 反序列化耗时: " + (turboTransDecodeEndTime -
            turboTransDecodeBeginTime) + "ms\n" + "protobufjs反序列化耗时: " +
            (protobufjsDecodeEndTime - protobufjsDecodeBeginTime) + "ms";
      });


    }.attributeModifier(this.baseContainerStyles);
  }
}

function stringify(obj: ESObject) {
  return JSON.stringify(obj, (key, value: ESObject): ESObject => {
    if (typeof value === 'bigint') {
      return value.toString();
    }
    return value;
  });
}