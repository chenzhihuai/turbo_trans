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
import hiTraceMeter from '@ohos.hiTraceMeter';
import { DataSizeConstants } from '../constants/Constants';

@HMRouter({ pageUrl: PageRouteConstants.PERFORMANCE })
@Component
export default struct Performance {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '性能对比';
  data: ArrayBuffer | undefined = undefined;
  turboTransProtobufObj: camelCaseAndNoSendable_all_types.proto_perf_test.DataSet | undefined = undefined;
  protobufJsProtobufObj: pbjs.proto_perf_test.DataSet | undefined = undefined;
  traceStr: string = DataSizeConstants.SMALL;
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
      Button('加载小数据').onClick(() => {
        this.data = getAllTypesBySize(10);
        try {
          this.turboTransProtobufObj = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(this.data);
          this.protobufJsProtobufObj = pbjs.proto_perf_test.DataSet.decode(new Uint8Array(this.data));
        } catch (error) {
          this.logString = "decode失败";
        }
        this.traceStr = DataSizeConstants.SMALL;
      });

      Button('加载中数据').onClick(() => {
        this.data = getAllTypesBySize(1000);
        try {
          this.turboTransProtobufObj = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(this.data);
          this.protobufJsProtobufObj = pbjs.proto_perf_test.DataSet.decode(new Uint8Array(this.data));
        } catch (error) {
          this.logString = "decode失败";
        }
        this.traceStr = DataSizeConstants.MEDIUM;
      });

      Button('加载大数据').onClick(() => {
        this.data = getAllTypesBySize(5000);
        try {
          this.turboTransProtobufObj = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(this.data);
          this.protobufJsProtobufObj = pbjs.proto_perf_test.DataSet.decode(new Uint8Array(this.data));
        } catch (error) {
          this.logString = "decode失败";
        }
        this.traceStr = DataSizeConstants.LARGE;
      });

      Button('序列化').onClick(() => {
        if (!this.turboTransProtobufObj) {
          this.logString = "turbo trans 数据为空";
          return;
        }

        if (!this.protobufJsProtobufObj) {
          this.logString = "protobuf js 数据为空";
          return;
        }

        const turboTransEncodeBeginTime = Date.now();
        hiTraceMeter.startTrace(`turbo_trans_${this.traceStr}_encode`, 1);
        const turboTransProtobufEncodeRes: ArrayBuffer | undefined =
          camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.encode(this.turboTransProtobufObj);
        hiTraceMeter.finishTrace(`turbo_trans_${this.traceStr}_encode`, 1);
        const turboTransEncodeEndTime = Date.now();


        const protobufjsDecodeBeginTime = Date.now();
        hiTraceMeter.startTrace(`pbjs_${this.traceStr}_encode`, 1);
        const protobufJsProtobufEncodeRes: Uint8Array =
          pbjs.proto_perf_test.DataSet.encode(this.protobufJsProtobufObj).finish();
        hiTraceMeter.finishTrace(`pbjs_${this.traceStr}_encode`, 1);
        const protobufjsEncodeEndTime = Date.now();

        this.logString =
          "数据长度:" + this.data?.byteLength + "\n" + "turbo trans 序列化耗时: " + (turboTransEncodeEndTime -
            turboTransEncodeBeginTime) + "ms\n" + "protobufjs序列化耗时: " +
            (protobufjsEncodeEndTime - protobufjsDecodeBeginTime) + "ms\n";
      });


      Button('反序列化').onClick(() => {
        if (!this.data) {
          return;
        }
        const turboTransDecodeBeginTime = Date.now();
        hiTraceMeter.startTrace(`turbo_trans_${this.traceStr}_decode`, 1);
        const turboTransProtobufDecodeRes = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(this.data);
        hiTraceMeter.startTrace(`turbo_trans_${this.traceStr}_decode`, 1);
        const turboTransDecodeEndTime = Date.now();

        let uint8array = new Uint8Array(this.data);
        const protobufjsDecodeBeginTime = Date.now();
        hiTraceMeter.startTrace(`pbjs_${this.traceStr}_decode`, 1);
        const protobufJsProtobufDecodeRes = pbjs.proto_perf_test.DataSet.decode(uint8array);
        hiTraceMeter.finishTrace(`pbjs_${this.traceStr}_decode`, 1);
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