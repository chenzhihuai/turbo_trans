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

import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it, TestType } from '@ohos/hypium';
import { parse, stringify } from '@hadss/turbo-trans-json/src/main/ets/napi/Index';
import { waitForGC } from '../../utils/SleepUtil';
import { measureBatch } from '../../utils/PerformanceUtil';
import { loadSharedRawFileToString, PerfTestRounds } from 'performancetestsharedstuff';
import { testDelegatorContext } from '../../utils/TestDelegatorContext';

/**
 * 手动触发GC
 */
declare class ArkTools {
  static hintGC(): void;
}

function PrintPerformanceResult(funcName: string, res: Map<string, Array<Number>>): void {
  console.log('------------Performance Result------------');
  console.log('\t\t\t\t\t\t' + funcName);
  for (let keyValue of res.entries()) {
    const key = keyValue[0].padEnd(8, ' ');
    const value = keyValue[1];
    console.log(`${key}序列化\t\t\t${(value[1]).toFixed(3)}`);
    console.log(`${key}反序列化\t\t\t${(value[0]).toFixed(3)}`);
  }
  console.log('-------------------------------------------');
}

function PrintOnePerformanceResult(funcName: string, dataName: string, res: Array<Number>) {
  console.log('------------Performance Result------------');
  console.log('\t\t\t\t\t\t' + funcName);
  const key = dataName.padEnd(8, ' ');
  console.log(`${key}序列化\t\t\t${(res[1]).toFixed(3)}`);
  console.log(`${key}反序列化\t\t\t${(res[0]).toFixed(3)}`);
  console.log('-------------------------------------------');
}

export default function YYJSONPerformanceTest() {
  let yyjsonPerformanceRes: Map<string, Array<Number>> = new Map([]);

  describe('YYJSONPerformanceTest', () => {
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

    it('SmallPerformanceUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      let SmallRound = PerfTestRounds.SMALL;
      const filename = 'small.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      let smallRes: Array<Number> = new Array();
      yyjsonPerformanceRes.set('small', new Array<number>(2));

      data = loadSharedRawFileToString(testDelegatorContext, filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, SmallRound);
      smallRes.push(average);
      yyjsonPerformanceRes.get('small')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, SmallRound);
      smallRes.push(average);
      yyjsonPerformanceRes.get('small')![1] = average;

      expect(esObj['v0000']).assertEqual("2001-07-01 01:02:03");
      expect(esObj['v0010']).assertEqual(420910.192);
      expect(esObj['v0014']).assertEqual(9007199254740995n);

      PrintOnePerformanceResult('yyjson', 'small', smallRes);

      ArkTools.hintGC();
    });

    it('HugePerformanceUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      let HugeRound = PerfTestRounds.HUGE;
      const filename = 'huge.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      yyjsonPerformanceRes.set('huge', new Array<number>(2));
      let hugeRes: Array<Number> = new Array();

      data = loadSharedRawFileToString(testDelegatorContext, filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, HugeRound);
      hugeRes.push(average);
      yyjsonPerformanceRes.get('huge')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, HugeRound);
      hugeRes.push(average);
      yyjsonPerformanceRes.get('huge')![1] = average;

      expect(esObj[0]['@context']).assertEqual("http://schema.org");
      expect(esObj[1]['sponsor']['@type']).assertEqual("Organization");
      expect(esObj[1263]['author']['name']).assertEqual("OlegSerikov");

      PrintOnePerformanceResult('yyjson', 'huge', hugeRes);

      ArkTools.hintGC();
    });

    it('Location1PerformanceUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      let location1Round = PerfTestRounds.LOCATION1;
      const filename = 'location1.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      let len: number;
      yyjsonPerformanceRes.set('location1', new Array<number>(2));
      let location1Res: Array<Number> = new Array();

      data = loadSharedRawFileToString(testDelegatorContext, filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, location1Round);
      location1Res.push(average);
      yyjsonPerformanceRes.get('location1')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, location1Round);
      location1Res.push(average);
      yyjsonPerformanceRes.get('location1')![1] = average;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(123.31329345703125);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(53.563151688426984);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(112.42446899414062);

      PrintOnePerformanceResult('yyjson', 'location1', location1Res);

      ArkTools.hintGC();
    });

    it('Location2PerformanceUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      let location2Round = PerfTestRounds.LOCATION2;
      const filename = 'location2.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      let len: number;
      yyjsonPerformanceRes.set('location2', new Array<number>(2));
      let location2Res: Array<Number> = new Array();

      data = loadSharedRawFileToString(testDelegatorContext, filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, location2Round);
      location2Res.push(average);
      yyjsonPerformanceRes.get('location2')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, location2Round);
      location2Res.push(average);
      yyjsonPerformanceRes.get('location2')![1] = average;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(104.24377441406244);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(77.74894634700438);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(36.749267578125);

      PrintOnePerformanceResult('yyjson', 'location2', location2Res);

      ArkTools.hintGC();
    });

    it('PrintPerformance', 0, () => {
      expect(yyjsonPerformanceRes.size !== 0).assertEqual(true);
      PrintPerformanceResult('yyjson', yyjsonPerformanceRes);
    });
  });
}