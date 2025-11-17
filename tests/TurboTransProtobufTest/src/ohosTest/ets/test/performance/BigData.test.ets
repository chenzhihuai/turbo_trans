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
import {
  defaultPatternAndNoSendable_bigdata,
  pbjs } from '@hadss/turbotransprotobufcommon';
import { measureBatch } from '../../utils/PerformanceUtil';
import { getUint8ArrayChecksum } from '../../utils/Compare';
import { common } from '@kit.AbilityKit';
import { loadData } from '../../utils/convert';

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

export default function BigdataPerformanceTest() {


  describe('BigdataPerformanceTest', () => {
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
     * 小数据，20条，种子使用1（种子保证数据可以复现）
     */
    it('bigdataTest-turbo-trans-protobuf-2000', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = loadData(getContext() as common.UIAbilityContext, "BigDataTest-2000.bin");
      if (!data) {
        console.log("随机生成的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const round = 1;
      const smallRes: Array<number> = new Array();
      let smallData: defaultPatternAndNoSendable_bigdata.com.example.Resp | undefined;
      let decodeAverage = await measureBatch(() => {
        smallData = defaultPatternAndNoSendable_bigdata.com.example.Resp.decode(data);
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
        smallDateArraybuffer = defaultPatternAndNoSendable_bigdata.com.example.Resp.encode(decodeData);
      }, round);
      if (!smallDateArraybuffer) {
        console.log("data 为空");
        expect(true).assertEqual(false);
        return;
      }
      smallRes.push(encodeAverage);
      // expect(smallData.items.length).assertEqual(10);
      // expect(smallData.items[0].doubleVal).assertEqual(31105169911891280000);
      // expect(smallData.items[0].fixed32Val).assertEqual(69919023);
      // expect(smallData.items[0].fixed64Val).assertEqual(7813497161378842344n);
      // expect(smallData.items[0].int32Val).assertEqual(-884876226);
      // expect(smallData.items[0].int64Val).assertEqual(-144895307711186549n);
      // expect(smallData.items[0].sfixed32Val).assertEqual(1868579686);
      // expect(smallData.items[0].sfixed64Val).assertEqual(-1728434241028535783n);
      // expect(smallData.items[0].sint32Val).assertEqual(990324140);
      // expect(smallData.items[0].sint64Val).assertEqual(1054412044467431918n);
      // expect(smallData.items[0].stringVal).assertEqual("4bZj1Cp");
      // expect(smallData.items[0].uint32Val).assertEqual(4029868217);
      // expect(smallData.items[0].uint64Val).assertEqual(11021831128136023278n);
      expect(getUint8ArrayChecksum(new Uint8Array(data))).assertEqual(getUint8ArrayChecksum(new Uint8Array(smallDateArraybuffer)));
      PrintOnePerformanceResult('TurboTrans', '2000', smallRes);
      ArkTools.hintGC();
    });


    it('bigdataTest-protobufjs-2000', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = loadData(getContext() as common.UIAbilityContext, "BigDataTest-2000.bin");
      if (!data) {
        console.log("随机生成的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const round = 10;
      const smallRes: Array<number> = new Array();
      let smallData: pbjs.com.example.Resp | undefined;
      let uint8Data = new Uint8Array(data);
      let decodeAverage = await measureBatch(() => {
        smallData = pbjs.com.example.Resp.decode(uint8Data);
      }, round);
      smallRes.push(decodeAverage);

      let smallDateArraybuffer: Uint8Array | undefined;
      const encodeAverage = await measureBatch(() => {
        smallDateArraybuffer = pbjs.com.example.Resp.encode(smallData).finish();
      }, round);
      smallRes.push(encodeAverage);
      PrintOnePerformanceResult('pbjs', '2000', smallRes);
      ArkTools.hintGC();
    });

  });
}