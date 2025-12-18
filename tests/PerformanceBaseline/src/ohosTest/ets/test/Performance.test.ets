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

import { QuickTransformer } from '@kwai_harmony/quick-transformer';
import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it, TestType } from '@ohos/hypium';
import { loadDataToString } from '../utils/DataLoaderUtil';
import { measureBatch } from '../utils/PerformanceUtil';
import { waitForGC } from '../utils/SleepUtil';
import {
  ClassTransCustomGeo,
  ClassTransSmall,
  CustomGeoTransformer,
  GSocProject,
  HugeTransformer,
  PerfTestRounds,
  SmallTransformer
} from 'performancetestsharedstuff';

/**
 * 手动触发GC
 */
declare class ArkTools {
  static hintGC(): void;
}

let g_performance: Map<string, Array<number>> = new Map([
  ['small', new Array<number>(6)],
  ['huge', new Array<number>(6)],
  ['location1', new Array<number>(6)],
  ['location2', new Array<number>(6)],
]);

function PrintPerformanceResult(): void {
  console.log('------------------------------Performance Result------------------------------');
  console.log('\t\t\t\t\t\tohos.util.json\t\tclass-transformer\t\tquick-transformer');
  for (let keyValue of g_performance.entries()) {
    const key = keyValue[0].padEnd(8, ' ');
    const value = keyValue[1];
    console.log(`${key}序列化\t\t\t` +
      `${value[1] === undefined ? 'NA\t' : value[1].toFixed(3)}\t\t\t\t\t` +
      `${value[3] === undefined ? 'NA\t' : value[3].toFixed(3)}\t\t\t\t\t` +
      `${value[5] === undefined ? 'NA\t' : value[5].toFixed(3)}`);
    console.log(`${key}反序列化\t\t\t` +
      `${value[0] === undefined ? 'NA\t' : value[0].toFixed(3)}\t\t\t\t\t` +
      `${value[2] === undefined ? 'NA\t' : value[2].toFixed(3)}\t\t\t\t\t` +
      `${value[4] === undefined ? 'NA\t' : value[4].toFixed(3)}`);
  }
  console.log('-------------------------------------------------------------------------------');
}

function printPerformanceResult(funcName: string, dataName: string, res: Array<number>) {
  console.log('------------Performance Result------------');
  console.log('\t\t\t\t\t\t' + funcName);
  const name = dataName.padEnd(8, ' ');
  console.log(name + '序列化\t\t\t' +
    `${res[1] === undefined ? 'NA\t' : res[1].toFixed(3)}`);
  console.log(name + '反序列化\t\t\t' +
    `${res[0] === undefined ? 'NA\t' : res[0].toFixed(3)}`);
  console.log('-------------------------------------------');
}

export default function PerformanceTest() {
  describe('PerformanceTest', () => {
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

    it('SmallPerformanceUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      let SmallRound = PerfTestRounds.SMALL;
      const filename = 'small.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let smallRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureBatch(() => {
        esObj = SmallTransformer.parse(data);
      }, SmallRound);
      smallRes.push(result);
      g_performance.get('small')![0] = result;
      result = await measureBatch(() => {
        jsonStr = SmallTransformer.stringify(esObj);
      }, SmallRound);
      smallRes.push(result);
      g_performance.get('small')![1] = result;

      expect(esObj['v0000']).assertEqual("2001-07-01 01:02:03");
      expect(esObj['v0010']).assertEqual(420910.192);
      expect(esObj['v0014']).assertEqual(9007199254740995n);

      printPerformanceResult('OhosUtilJson', 'small', smallRes);

      ArkTools.hintGC();
    });

    it('SmallPerformanceUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let SmallRound = 1000;
      const filename = 'small.json';
      let data: string;
      let small: ClassTransSmall;
      let jsonStr: string;
      let result: number;
      let smallRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        small = SmallTransformer.classParse(data);
      }, SmallRound);
      smallRes.push(result);
      g_performance.get('small')![2] = result;
      result = await measureBatch(() => {
        jsonStr = SmallTransformer.classStringify(small);
      }, SmallRound);
      smallRes.push(result);
      g_performance.get('small')![3] = result;

      expect(small!.v0000).assertEqual("2001-07-01 01:02:03");
      expect(small!.v0010).assertEqual(420910.192);
      expect(small!.v0014).assertEqual(9007199254740995n);

      printPerformanceResult('ClassTrans', 'small', smallRes);

      ArkTools.hintGC();
    });

    it('SmallPerformanceUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let SmallRound = PerfTestRounds.SMALL;
      const filename = 'small.json';
      let data: string;
      let small: ClassTransSmall;
      let jsonStr: string;
      let result: number;
      let smallRes: Array<number> = new Array();

      // quick-transfomer
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        small = SmallTransformer.classParse(data);
      }, SmallRound);
      smallRes.push(result);
      g_performance.get('small')![4] = result;

      expect(small!.v0000).assertEqual("2001-07-01 01:02:03");
      expect(small!.v0010).assertEqual(420910.192);
      expect(small!.v0014).assertEqual(9007199254740995n);

      printPerformanceResult('QuickTrans', 'small', smallRes);

      ArkTools.hintGC();
    });

    it('HugePerformanceUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      let HugeRound = PerfTestRounds.HUGE;
      const filename = 'huge.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let hugeRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureBatch(() => {
        esObj = HugeTransformer.parse(data);
      }, HugeRound);
      hugeRes.push(result);
      g_performance.get('huge')![0] = result;
      result = await measureBatch(() => {
        jsonStr = HugeTransformer.stringify(esObj);
      }, HugeRound);
      hugeRes.push(result);
      g_performance.get('huge')![1] = result;

      expect(esObj[0]['@context']).assertEqual("http://schema.org");
      expect(esObj[1]['sponsor']['@type']).assertEqual("Organization");
      expect(esObj[1263]['author']['name']).assertEqual("OlegSerikov");

      printPerformanceResult('OhosUtilJson', 'huge', hugeRes);

      ArkTools.hintGC();
    });

    it('HugePerformanceUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let HugeRound = 5;
      const filename = 'huge.json';
      let data: string;
      let gSocData: GSocProject[];
      let jsonStr: string;
      let result: number;
      let hugeRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        gSocData = HugeTransformer.classParse(data);
      }, HugeRound);
      hugeRes.push(result);
      g_performance.get('huge')![2] = result;
      result = await measureBatch(() => {
        jsonStr = HugeTransformer.classStringify(gSocData);
      }, HugeRound);
      hugeRes.push(result);
      g_performance.get('huge')![3] = result;

      expect(gSocData![0].context).assertEqual("http://schema.org");
      expect(gSocData![1].sponsor.type).assertEqual("Organization");
      expect(gSocData![1263].author.name).assertEqual("OlegSerikov");

      printPerformanceResult('ClassTrans', 'huge', hugeRes);

      ArkTools.hintGC();
    });

    it('HugePerformanceUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let HugeRound = PerfTestRounds.HUGE;
      const filename = 'huge.json';
      let data: string;
      let gSocData: GSocProject[];
      let jsonStr: string;
      let result: number;
      let hugeRes: Array<number> = new Array();

      // quick-transfomers
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        gSocData = HugeTransformer.classParse(data);
      }, HugeRound);
      hugeRes.push(result);
      g_performance.get('huge')![4] = result;

      expect(gSocData![0].context).assertEqual("http://schema.org");
      expect(gSocData![1].sponsor.type).assertEqual("Organization");
      expect(gSocData![1263].author.name).assertEqual("OlegSerikov");

      printPerformanceResult('QuickTrans', 'huge', hugeRes);

      ArkTools.hintGC();
    });

    it('Location1PerformanceUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      let location1Round: number = PerfTestRounds.LOCATION1;
      const filename = 'location1.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let len: number;
      let location1Res: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureBatch(() => {
        esObj = CustomGeoTransformer.parse(data);
      }, location1Round);
      location1Res.push(result);
      g_performance.get('location1')![0] = result;
      result = await measureBatch(() => {
        jsonStr = CustomGeoTransformer.stringify(esObj);
      }, location1Round);
      location1Res.push(result);
      g_performance.get('location1')![1] = result;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(123.31329345703125);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(53.563151688426984);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(112.42446899414062);

      printPerformanceResult('OhosUtilJson', 'location1', location1Res);

      ArkTools.hintGC();
    });

    it('Location1PerformanceUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let location1Round: number = 5;
      const filename = 'location1.json';
      let data: string;
      let customGeo: ClassTransCustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let location1Res: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        customGeo = CustomGeoTransformer.classParse(data);
      }, location1Round);
      location1Res.push(result);
      g_performance.get('location1')![2] = result;
      result = await measureBatch(() => {
        jsonStr = CustomGeoTransformer.classStringify(customGeo);
      }, location1Round);
      location1Res.push(result);
      g_performance.get('location1')![3] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(123.31329345703125);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(53.563151688426984);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(112.42446899414062);

      printPerformanceResult('ClassTrans', 'location1', location1Res);

      ArkTools.hintGC();
    });

    it('Location1PerformanceUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let location1Round: number = PerfTestRounds.LOCATION1;
      const filename = 'location1.json';
      let data: string;
      let customGeo: ClassTransCustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let location1Res: Array<number> = new Array();

      // quick-transfomers
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        customGeo = CustomGeoTransformer.classParse(data);
      }, location1Round);
      location1Res.push(result);
      g_performance.get('location1')![4] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(123.31329345703125);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(53.563151688426984);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(112.42446899414062);

      printPerformanceResult('QuickTrans', 'location1', location1Res);

      ArkTools.hintGC();
    });

    it('Location2PerformanceUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      let location2Round: number = PerfTestRounds.LOCATION2;
      const filename = 'location2.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let len: number;
      let location2Res: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureBatch(() => {
        esObj = CustomGeoTransformer.parse(data);
      }, location2Round);
      location2Res.push(result);
      g_performance.get('location2')![0] = result;
      result = await measureBatch(() => {
        jsonStr = CustomGeoTransformer.stringify(esObj);
      }, location2Round);
      location2Res.push(result);
      g_performance.get('location2')![1] = result;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(104.24377441406244);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(77.74894634700438);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(36.749267578125);

      printPerformanceResult('OhosUtilJson', 'location2', location2Res);

      ArkTools.hintGC();
    });

    it('Location2PerformanceUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let location2Round: number = 5;
      const filename = 'location2.json';
      let data: string;
      let customGeo: ClassTransCustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let location2Res: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        customGeo = CustomGeoTransformer.classParse(data);
      }, location2Round);
      location2Res.push(result);
      g_performance.get('location2')![2] = result;
      result = await measureBatch(() => {
        jsonStr = CustomGeoTransformer.classStringify(customGeo);
      }, location2Round);
      location2Res.push(result);
      g_performance.get('location2')![3] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(104.24377441406244);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(77.74894634700438);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(36.749267578125);

      printPerformanceResult('ClassTrans', 'location2', location2Res);

      ArkTools.hintGC();
    });

    it('Location2PerformanceUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let location2Round: number = PerfTestRounds.LOCATION2;
      const filename = 'location2.json';
      let data: string;
      let customGeo: ClassTransCustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let location2Res: Array<number> = new Array();

      // quick-transfomers
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        customGeo = CustomGeoTransformer.classParse(data);
      }, location2Round);
      location2Res.push(result);
      g_performance.get('location2')![4] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(104.24377441406244);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(77.74894634700438);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(36.749267578125);

      printPerformanceResult('QuickTrans', 'location2', location2Res);

      ArkTools.hintGC();
    });

    it('PrintPerformance', TestType.FUNCTION, () => {
      PrintPerformanceResult();
    });
  });
}