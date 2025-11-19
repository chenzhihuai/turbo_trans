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

    it('MediumPerformanceUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      let MediumRound = PerfTestRounds.MEDIUM;
      const filename = 'github_events.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      yyjsonPerformanceRes.set('medium', new Array<number>(2));
      let mediumRes: Array<Number> = new Array();

      data = loadSharedRawFileToString(testDelegatorContext, filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, MediumRound);
      mediumRes.push(average);
      yyjsonPerformanceRes.get('medium')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, MediumRound);
      mediumRes.push(average);
      yyjsonPerformanceRes.get('medium')![1] = average;

      expect(esObj[0]['actor']['gravatar_id']).assertEqual("a7cec1f75a06a5f8ab53139515da5d99");
      expect(esObj[1]['actor']['avatar_url']).assertEqual("https://secure.gravatar.com/avatar/51c8c8adbe8abff73c" +
        "622a734afae4b0?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png");
      expect(esObj[esObj.length - 1]['payload']['forkee']['owner']['id']).assertEqual(1354081);

      PrintOnePerformanceResult('yyjson', 'medium', mediumRes);

      ArkTools.hintGC();
    });

    it('LargePerformanceUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      let LargeRound = PerfTestRounds.LARGE;
      const filename = 'twitter.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      yyjsonPerformanceRes.set('large', new Array<number>(2));
      let largeRes: Array<Number> = new Array();

      data = loadSharedRawFileToString(testDelegatorContext, filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, LargeRound);
      largeRes.push(average);
      yyjsonPerformanceRes.get('large')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, LargeRound);
      largeRes.push(average);
      yyjsonPerformanceRes.get('large')![1] = average;

      expect(esObj['statuses'][0]['source'])
        .assertEqual("<ahref=\"http://twitter.com/download/iphone\"rel=\"nofollow\">TwitterforiPhone</a>");
      expect(esObj['statuses'][esObj['statuses'].length - 1]['id']).assertEqual(505874847260352513n);
      expect(esObj['search_metadata']['max_id']).assertEqual(505874924095815700n);

      PrintOnePerformanceResult('yyjson', 'large', largeRes);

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

    it('ChinaPerformanceUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      let ChinaRound = PerfTestRounds.CHINA;
      const filename = 'china.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      let len: number;
      yyjsonPerformanceRes.set('china', new Array<number>(2));
      let chinaRes: Array<Number> = new Array();

      data = loadSharedRawFileToString(testDelegatorContext, filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, ChinaRound);
      chinaRes.push(average);
      yyjsonPerformanceRes.get('china')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, ChinaRound);
      chinaRes.push(average);
      yyjsonPerformanceRes.get('china')![1] = average;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(123.31329345703125);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(53.563151688426984);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(112.42446899414062);

      PrintOnePerformanceResult('yyjson', 'china', chinaRes);

      ArkTools.hintGC();
    });

    it('RussiaPerformanceUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      let RussiaRound = PerfTestRounds.RUSSIA;
      const filename = 'russia.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let average: number;
      let len: number;
      yyjsonPerformanceRes.set('russia', new Array<number>(2));
      let russiaRes: Array<Number> = new Array();

      data = loadSharedRawFileToString(testDelegatorContext, filename);
      average = await measureBatch(() => {
        esObj = parse(data);
      }, RussiaRound);
      russiaRes.push(average);
      yyjsonPerformanceRes.get('russia')![0] = average;

      average = await measureBatch(() => {
        jsonStr = stringify(esObj);
      }, RussiaRound);
      russiaRes.push(average);
      yyjsonPerformanceRes.get('russia')![1] = average;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(104.24377441406244);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(77.74894634700438);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(36.749267578125);

      PrintOnePerformanceResult('yyjson', 'russia', russiaRes);

      ArkTools.hintGC();
    });

    it('PrintPerformance', 0, () => {
      expect(yyjsonPerformanceRes.size !== 0).assertEqual(true);
      PrintPerformanceResult('yyjson', yyjsonPerformanceRes);
    });
  });
}