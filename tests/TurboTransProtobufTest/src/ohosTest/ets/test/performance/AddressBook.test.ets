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
  console.log(`${key}序列化\t\t\t${(res[1]).toFixed(3)}`);
  console.log(`${key}反序列化\t\t\t${(res[0]).toFixed(3)}`);
  console.log('-------------------------------------------');
}

export default function AddressBookPerformanceTest() {


  describe('AddressBookPerformanceTest', () => {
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
        console.log("随机生成的数据为空");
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
        console.log("反序列化的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const decodeData = smallData;
      const encodeAverage = await measureBatch(() => {
        smallDateArraybuffer = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.encode(decodeData);
      }, round);
      if (!smallDateArraybuffer) {
        console.log("data 为空");
        expect(true).assertEqual(false);
        return;
      }
      smallRes.push(encodeAverage);
      expect(smallData.items.length).assertEqual(10);
      expect(smallData.items[0].doubleVal).assertEqual(31105169911891280000);
      expect(smallData.items[0].fixed32Val).assertEqual(69919023);
      expect(smallData.items[0].fixed64Val).assertEqual(7813497161378842344n);
      expect(smallData.items[0].int32Val).assertEqual(-884876226);
      expect(smallData.items[0].int64Val).assertEqual(-144895307711186549n);
      expect(smallData.items[0].sfixed32Val).assertEqual(1868579686);
      expect(smallData.items[0].sfixed64Val).assertEqual(-1728434241028535783n);
      expect(smallData.items[0].sint32Val).assertEqual(990324140);
      expect(smallData.items[0].sint64Val).assertEqual(1054412044467431918n);
      expect(smallData.items[0].stringVal).assertEqual("4bZj1Cp");
      expect(smallData.items[0].uint32Val).assertEqual(4029868217);
      expect(smallData.items[0].uint64Val).assertEqual(11021831128136023278n);
      expect(getUint8ArrayChecksum(new Uint8Array(data))).assertEqual(getUint8ArrayChecksum(new Uint8Array(smallDateArraybuffer)));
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
        console.log("随机生成的数据为空");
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
        console.log("反序列化的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const decodeData = mediumData;
      const encodeAverage = await measureBatch(() => {
        mediumDateArraybuffer = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.encode(decodeData);
      }, round);

      if (!mediumDateArraybuffer) {
        console.log("data 为空");
        expect(true).assertEqual(false);
        return;
      }
      mediumRes.push(encodeAverage);
      expect(mediumData.items.length).assertEqual(1000);
      expect(mediumData.items[0].doubleVal).assertEqual(11235779824475996000);
      expect(mediumData.items[0].fixed32Val).assertEqual(2438713780);
      expect(mediumData.items[0].fixed64Val).assertEqual(1372899666868390665n);
      expect(mediumData.items[0].int32Val).assertEqual(-1150783640);
      expect(mediumData.items[0].int64Val).assertEqual(2516265689700432462n);
      expect(mediumData.items[0].sfixed32Val).assertEqual(1693737216);
      expect(mediumData.items[0].sfixed64Val).assertEqual(-6728796361845342192n);
      expect(mediumData.items[0].sint32Val).assertEqual(-319002824);
      expect(mediumData.items[0].sint64Val).assertEqual(-1635155404376545207n);
      expect(mediumData.items[0].stringVal).assertEqual("Czb6JOpNeBJAlXykN1buU8stf8qWW97QVVs7KKHghRxwPBFCap1TpIki8t3pzftXAPTHmmQJmdt62FW0YOFGvImhEQU5mDtlFCtH");
      expect(mediumData.items[0].uint32Val).assertEqual(2061911450);
      expect(mediumData.items[0].uint64Val).assertEqual(387828560950575246n);
      expect(getUint8ArrayChecksum(new Uint8Array(data))).assertEqual(getUint8ArrayChecksum(new Uint8Array(mediumDateArraybuffer)));
      PrintOnePerformanceResult('TurboTrans', 'medium', mediumRes);
      ArkTools.hintGC();
    });

    /**
     * 大数据，5000条，种子使用3（种子保证数据可以复现）
     */
    it('largePerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAllTypesByCount(5000, 2);
      if (!data) {
        console.log("随机生成的数据为空");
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
        console.log("反序列化的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const decodeData = largeData;
      const encodeAverage = await measureBatch(() => {
        largeDateArraybuffer = camelCaseAndNoSendable_all_types.proto_perf_test.DataSet.encode(decodeData);
      }, round);
      if (!largeDateArraybuffer) {
        console.log("data 为空");
        expect(true).assertEqual(false);
        return;
      }
      largeRes.push(encodeAverage);
      expect(largeData.items.length).assertEqual(5000);
      expect(largeData.items[0].doubleVal).assertEqual(93679034510385450000);
      expect(largeData.items[0].fixed32Val).assertEqual(1382478937);
      expect(largeData.items[0].fixed64Val).assertEqual(1838224231312793315n);
      expect(largeData.items[0].int32Val).assertEqual(159484492);
      expect(largeData.items[0].int64Val).assertEqual(-2762655604735791271n);
      expect(largeData.items[0].sfixed32Val).assertEqual(994816478);
      expect(largeData.items[0].sfixed64Val).assertEqual(-5795176182457514810n);
      expect(largeData.items[0].sint32Val).assertEqual(-1427472996);
      expect(largeData.items[0].sint64Val).assertEqual(2506651028494935005n);
      expect(largeData.items[0].stringVal).assertEqual("aqUZf7PHgvzU54vmaZgRpi7CyMo77tri4X2RTYwIzEJz64lu1t4VllRCQHNqzPQWYGXehg3ESWUKBCKHJyo86a2vWrvEOmnjjatFHyhFfGO7afqpTxNamvhiTeqR08ibsu3ub");
      expect(largeData.items[0].uint32Val).assertEqual(3598004773);
      expect(largeData.items[0].uint64Val).assertEqual(17069087732856008243n);
      expect(getUint8ArrayChecksum(new Uint8Array(data))).assertEqual(getUint8ArrayChecksum(new Uint8Array(largeDateArraybuffer)));
      PrintOnePerformanceResult('TurboTrans', 'large', largeRes);
      ArkTools.hintGC();
    });

    it('smallPerformanceUsingPbjs', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAllTypesByCount(10, 0);
      if (!data) {
        console.log("随机生成的数据为空");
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
      const data = getAllTypesByCount(1000, 1);
      if (!data) {
        console.log("随机生成的数据为空");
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
      const data = getAllTypesByCount(5000, 2);
      if (!data) {
        console.log("随机生成的数据为空");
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