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

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect, TestType } from '@ohos/hypium';
import { camelCaseAndNoSendable_all_types, pbjs } from '@hadss/turbotransprotobufcommon';
import {
  getAllTypesByCount} from 'libturbotransprotobuftest.so';
import { measureBatch } from '../../utils/PerformanceUtil';
import { getUint8ArrayChecksum } from '../../utils/Compare';

declare class ArkTools {
  static hintGC(): void;
}

function PrintOnePerformanceResult(funcName: string, dataName: string, res: Array<Number>) {
  console.log('------------Performance Result------------');
  console.log('\t\t\t\t\t\t' + funcName);
  const key = dataName.padEnd(8, ' ');
  console.log(`${key}serialization\t\t\t${(res[1]).toFixed(3)}`);
  console.log(`${key}deserialization\t\t\t${(res[0]).toFixed(3)}`);
  console.log('-------------------------------------------');
}

export default function AllTypesPerformanceTest() {


  describe('AllTypesPerformanceTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    });
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    });
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    });
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    });


    /**
     * 小数据，10条，种子使用1（种子保证数据可以复现）
     */
    it('smallPerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAllTypesByCount(10, 0);
      if (!data) {
        console.log("The randomly generated data is empty");
        expect(true).assertEqual(false);
        return;
      }
      const round = 10;
      const smallRes: Array<number> = new Array();
      let smallData: camelCaseAndNoSendable_all_types.proto_perf_test.DataSet | undefined;
      let decodeAverage = await measureBatch(() => {
        smallData = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(data);
      }, round);
      smallRes.push(decodeAverage);

      let smallDateArraybuffer: ArrayBuffer | undefined;
      if (!smallData) {
        console.log("The deserialized data is empty");
        expect(true).assertEqual(false);
        return;
      }
      const decodeData = smallData;
      const encodeAverage = await measureBatch(() => {
        smallDateArraybuffer = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.encode(decodeData);
      }, round);
      if (!smallDateArraybuffer) {
        console.log("Data is empty");
        expect(true).assertEqual(false);
        return;
      }
      smallRes.push(encodeAverage);
      PrintOnePerformanceResult('TurboTrans', 'small', smallRes);
      ArkTools.hintGC();
    });

    /**
     * 中数据，1000条，种子使用2（种子保证数据可以复现）
     */
    it('mediumPerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAllTypesByCount(1000, 1);
      if (!data) {
        console.log("The randomly generated data is empty");
        expect(true).assertEqual(false);
        return;
      }
      const round = 3;
      const mediumRes: Array<number> = new Array();
      let mediumData: camelCaseAndNoSendable_all_types.proto_perf_test.DataSet | undefined;
      let decodeAverage = await measureBatch(() => {
        mediumData = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(data);
      }, round);
      mediumRes.push(decodeAverage);

      let mediumDateArraybuffer: ArrayBuffer | undefined;
      if (!mediumData) {
        console.log("The deserialized data is empty");
        expect(true).assertEqual(false);
        return;
      }
      const decodeData = mediumData;
      const encodeAverage = await measureBatch(() => {
        mediumDateArraybuffer = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.encode(decodeData);
      }, round);

      if (!mediumDateArraybuffer) {
        console.log("Data is empty");
        expect(true).assertEqual(false);
        return;
      }
      mediumRes.push(encodeAverage);
      expect(getUint8ArrayChecksum(new Uint8Array(data))).assertEqual(getUint8ArrayChecksum(new Uint8Array(mediumDateArraybuffer)));
      PrintOnePerformanceResult('TurboTrans', 'medium', mediumRes);
      ArkTools.hintGC();
    });

    /**
     * 大数据，5000条，种子使用3（种子保证数据可以复现）
     */
    it('largePerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAllTypesByCount(2500, 2);
      if (!data) {
        console.log("The randomly generated data is empty");
        expect(true).assertEqual(false);
        return;
      }
      const round = 1;
      const largeRes: Array<number> = new Array();
      let largeData: camelCaseAndNoSendable_all_types.proto_perf_test.DataSet | undefined;
      let decodeAverage = await measureBatch(() => {
        largeData = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.decode(data);
      }, round);
      largeRes.push(decodeAverage);

      let largeDateArraybuffer: ArrayBuffer | undefined;
      if (!largeData) {
        console.log("The deserialized data is empty");
        expect(true).assertEqual(false);
        return;
      }
      const decodeData = largeData;
      const encodeAverage = await measureBatch(() => {
        largeDateArraybuffer = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.encode(decodeData);
      }, round);
      if (!largeDateArraybuffer) {
        console.log("Data is empty");
        expect(true).assertEqual(false);
        return;
      }
      largeRes.push(encodeAverage);
      PrintOnePerformanceResult('TurboTrans', 'large', largeRes);
      ArkTools.hintGC();
    });

    it('smallPerformanceUsingPbjs', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAllTypesByCount(10, 0);
      if (!data) {
        console.log("The randomly generated data is empty");
        expect(true).assertEqual(false);
        return;
      }
      const round = 10;
      const smallRes: Array<number> = new Array();
      let smallData: pbjs.proto_perf_test.DataSet | undefined;
      let uint8Data = new Uint8Array(data);
      let decodeAverage = await measureBatch(() => {
        smallData = pbjs.proto_perf_test.DataSet.decode(uint8Data);
      }, round);
      smallRes.push(decodeAverage);

      let smallDateArraybuffer: Uint8Array | undefined;
      const encodeAverage = await measureBatch(() => {
        smallDateArraybuffer = pbjs.proto_perf_test.DataSet.encode(smallData).finish();
      }, round);
      smallRes.push(encodeAverage);
      PrintOnePerformanceResult('pbjs', 'media', smallRes);
      ArkTools.hintGC();
    });

    it('mediumPerformanceUsingPbjs', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAllTypesByCount(500, 1);
      if (!data) {
        console.log("The randomly generated data is empty");
        expect(true).assertEqual(false);
        return;
      }
      const round = 3;
      const smallRes: Array<number> = new Array();
      let smallData: pbjs.proto_perf_test.DataSet | undefined;
      let uint8Data = new Uint8Array(data);
      let decodeAverage = await measureBatch(() => {
        smallData = pbjs.proto_perf_test.DataSet.decode(uint8Data);
      }, round);
      smallRes.push(decodeAverage);

      let smallDateArraybuffer: Uint8Array | undefined;
      const encodeAverage = await measureBatch(() => {
        smallDateArraybuffer = pbjs.proto_perf_test.DataSet.encode(smallData).finish();
      }, round);
      smallRes.push(encodeAverage);
      PrintOnePerformanceResult('pbjs', 'medium', smallRes);
      ArkTools.hintGC();
    });

    it('latgePerformanceUsingPbjs', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAllTypesByCount(2500, 2);
      if (!data) {
        console.log("The randomly generated data is empty");
        expect(true).assertEqual(false);
        return;
      }
      const round = 1;
      const smallRes: Array<number> = new Array();
      let smallData: pbjs.proto_perf_test.DataSet | undefined;
      let uint8Data = new Uint8Array(data);
      let decodeAverage = await measureBatch(() => {
        smallData = pbjs.proto_perf_test.DataSet.decode(uint8Data);
      }, round);
      smallRes.push(decodeAverage);

      let smallDateArraybuffer: Uint8Array | undefined;
      const encodeAverage = await measureBatch(() => {
        smallDateArraybuffer = pbjs.proto_perf_test.DataSet.encode(smallData).finish();
      }, round);
      smallRes.push(encodeAverage);
      PrintOnePerformanceResult('pbjs', 'large', smallRes);
      ArkTools.hintGC();
    });
  });
}