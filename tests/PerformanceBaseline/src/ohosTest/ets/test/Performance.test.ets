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
  GitHubEvent,
  GitHubTransformer,
  GSocProject,
  HugeTransformer,
  PerfTestRounds,
  SmallTransformer,
  TwitterData,
  TwitterTransformer
} from 'performancetestsharedstuff';

/**
 * 手动触发GC
 */
declare class ArkTools {
  static hintGC(): void;
}

let g_performance: Map<string, Array<number>> = new Map([
  ['small', new Array<number>(6)],
  ['medium', new Array<number>(6)],
  ['large', new Array<number>(6)],
  ['huge', new Array<number>(6)],
  ['china', new Array<number>(6)],
  ['russia', new Array<number>(6)],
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

    it('MediumPerformanceUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      let MediumRound = PerfTestRounds.MEDIUM;
      const filename = 'github_events.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let mediumRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureBatch(() => {
        esObj = GitHubTransformer.parse(data);
      }, MediumRound);
      mediumRes.push(result);
      g_performance.get('medium')![0] = result;
      result = await measureBatch(() => {
        jsonStr = GitHubTransformer.stringify(esObj);
      }, MediumRound);
      mediumRes.push(result);
      g_performance.get('medium')![1] = result;

      expect(esObj[0]['actor']['gravatar_id']).assertEqual("a7cec1f75a06a5f8ab53139515da5d99");
      expect(esObj[1]['actor']['avatar_url']).assertEqual("https://secure.gravatar.com/avatar/51c8c8adbe8abff73c" +
        "622a734afae4b0?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png");
      expect(esObj[esObj.length - 1]['payload']['forkee']['owner']['id']).assertEqual(1354081);

      printPerformanceResult('OhosUtilJson', 'medium', mediumRes);

      ArkTools.hintGC();
    });

    it('MediumPerformanceUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let MediumRound = 100;
      const filename = 'github_events.json';
      let data: string;
      let gitHubEvents: GitHubEvent[];
      let jsonStr: string;
      let result: number;
      let mediumRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        gitHubEvents = GitHubTransformer.classParse(data);
      }, MediumRound);
      mediumRes.push(result);
      g_performance.get('medium')![2] = result;
      result = await measureBatch(() => {
        jsonStr = GitHubTransformer.classStringify(gitHubEvents);
      }, MediumRound);
      mediumRes.push(result);
      g_performance.get('medium')![3] = result;

      expect(gitHubEvents![0].actor.gravatarId).assertEqual("a7cec1f75a06a5f8ab53139515da5d99");
      expect(gitHubEvents![1].actor.avatarUrl).assertEqual("https://secure.gravatar.com/avatar/51c8c8adbe8abff73c" +
        "622a734afae4b0?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png");
      expect(gitHubEvents![gitHubEvents!.length - 1].payload.forkee!.owner.id).assertEqual(1354081);

      printPerformanceResult('ClassTrans', 'medium', mediumRes);

      ArkTools.hintGC();
    });

    it('MediumPerformanceUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let MediumRound = PerfTestRounds.MEDIUM;
      const filename = 'github_events.json';
      let data: string;
      let gitHubEvents: GitHubEvent[];
      let jsonStr: string;
      let result: number;
      let len = 0;
      let mediumRes: Array<number> = new Array();

      // quick-transfomer
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        gitHubEvents = GitHubTransformer.classParse(data);
      }, MediumRound);
      mediumRes.push(result);
      g_performance.get('medium')![4] = result;

      expect(gitHubEvents![0].actor.gravatarId).assertEqual("a7cec1f75a06a5f8ab53139515da5d99");
      expect(gitHubEvents![1].actor.avatarUrl).assertEqual("https://secure.gravatar.com/avatar/51c8c8adbe8abff73c" +
        "622a734afae4b0?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png");
      expect(gitHubEvents![gitHubEvents!.length - 1].payload.forkee!.owner.id).assertEqual(1354081);

      printPerformanceResult('QuickTrans', 'medium', mediumRes);

      ArkTools.hintGC();
    });

    it('LargePerformanceUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      let LargeRound = PerfTestRounds.LARGE;
      const filename = 'twitter.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let largeRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureBatch(() => {
        esObj = TwitterTransformer.parse(data);
      }, LargeRound);
      largeRes.push(result);
      g_performance.get('large')![0] = result;
      result = await measureBatch(() => {
        jsonStr = TwitterTransformer.stringify(esObj);
      }, LargeRound);
      largeRes.push(result);
      g_performance.get('large')![1] = result;

      expect(esObj['statuses'][0]['source']).assertEqual(
        "<ahref=\"http://twitter.com/download/iphone\"rel=\"nofollow\">TwitterforiPhone</a>");
      expect(esObj['statuses'][esObj['statuses'].length - 1]['id']).assertEqual(505874847260352513n);
      expect(esObj['search_metadata']['max_id']).assertEqual(505874924095815700n);

      printPerformanceResult('OhosUtilJson', 'large', largeRes);

      ArkTools.hintGC();
    });

    it('LargePerformanceUsingClassTrans', 0, async () => {
      waitForGC();

      let LargeRound = 10;
      const filename = 'twitter.json';
      let data: string;
      let twitterData: TwitterData;
      let jsonStr: string;
      let result: number;
      let largeRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        twitterData = TwitterTransformer.classParse(data);
      }, LargeRound);
      largeRes.push(result);
      g_performance.get('large')![2] = result;
      result = await measureBatch(() => {
        jsonStr = TwitterTransformer.classStringify(twitterData);
      }, LargeRound);
      largeRes.push(result);
      g_performance.get('large')![3] = result;

      expect(twitterData!.statuses[0].source).assertEqual(
        "<ahref=\"http://twitter.com/download/iphone\"rel=\"nofollow\">TwitterforiPhone</a>");
      expect(twitterData!.statuses[twitterData!.statuses.length - 1].id).assertEqual(505874847260352513n);
      expect(twitterData!.searchMetadata.maxId).assertEqual(505874924095815700n);

      printPerformanceResult('ClassTrans', 'large', largeRes);

      ArkTools.hintGC();
    });

    it('LargePerformanceUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let LargeRound = PerfTestRounds.LARGE;
      const filename = 'twitter.json';
      let data: string;
      let twitterData: TwitterData;
      let jsonStr: string;
      let result: number;
      let largeRes: Array<number> = new Array();

      // quick-transfomer
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        twitterData = TwitterTransformer.classParse(data);
      }, LargeRound);
      largeRes.push(result);
      g_performance.get('large')![4] = result;

      expect(twitterData!.statuses[0].source).assertEqual(
        "<ahref=\"http://twitter.com/download/iphone\"rel=\"nofollow\">TwitterforiPhone</a>");
      expect(twitterData!.statuses[twitterData!.statuses.length - 1].id).assertEqual(505874847260352513n);
      expect(twitterData!.searchMetadata.maxId).assertEqual(505874924095815700n);

      printPerformanceResult('QuickTrans', 'large', largeRes);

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

    it('ChinaPerformanceUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      let ChinaRound: number = PerfTestRounds.CHINA;
      const filename = 'china.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let len: number;
      let chinaRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureBatch(() => {
        esObj = CustomGeoTransformer.parse(data);
      }, ChinaRound);
      chinaRes.push(result);
      g_performance.get('china')![0] = result;
      result = await measureBatch(() => {
        jsonStr = CustomGeoTransformer.stringify(esObj);
      }, ChinaRound);
      chinaRes.push(result);
      g_performance.get('china')![1] = result;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(123.31329345703125);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(53.563151688426984);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(112.42446899414062);

      printPerformanceResult('OhosUtilJson', 'china', chinaRes);

      ArkTools.hintGC();
    });

    it('ChinaPerformanceUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let ChinaRound: number = 5;
      const filename = 'china.json';
      let data: string;
      let customGeo: ClassTransCustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let chinaRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        customGeo = CustomGeoTransformer.classParse(data);
      }, ChinaRound);
      chinaRes.push(result);
      g_performance.get('china')![2] = result;
      result = await measureBatch(() => {
        jsonStr = CustomGeoTransformer.classStringify(customGeo);
      }, ChinaRound);
      chinaRes.push(result);
      g_performance.get('china')![3] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(123.31329345703125);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(53.563151688426984);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(112.42446899414062);

      printPerformanceResult('ClassTrans', 'china', chinaRes);

      ArkTools.hintGC();
    });

    it('ChinaPerformanceUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let ChinaRound: number = PerfTestRounds.CHINA;
      const filename = 'china.json';
      let data: string;
      let customGeo: ClassTransCustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let chinaRes: Array<number> = new Array();

      // quick-transfomers
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        customGeo = CustomGeoTransformer.classParse(data);
      }, ChinaRound);
      chinaRes.push(result);
      g_performance.get('china')![4] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(123.31329345703125);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(53.563151688426984);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(112.42446899414062);

      printPerformanceResult('QuickTrans', 'china', chinaRes);

      ArkTools.hintGC();
    });

    it('RussiaPerformanceUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      let RussiaRound: number = PerfTestRounds.RUSSIA;
      const filename = 'russia.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let len: number;
      let russiaRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureBatch(() => {
        esObj = CustomGeoTransformer.parse(data);
      }, RussiaRound);
      russiaRes.push(result);
      g_performance.get('russia')![0] = result;
      result = await measureBatch(() => {
        jsonStr = CustomGeoTransformer.stringify(esObj);
      }, RussiaRound);
      russiaRes.push(result);
      g_performance.get('russia')![1] = result;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(104.24377441406244);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(77.74894634700438);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(36.749267578125);

      printPerformanceResult('OhosUtilJson', 'russia', russiaRes);

      ArkTools.hintGC();
    });

    it('RussiaPerformanceUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let RussiaRound: number = 5;
      const filename = 'russia.json';
      let data: string;
      let customGeo: ClassTransCustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let russiaRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        customGeo = CustomGeoTransformer.classParse(data);
      }, RussiaRound);
      russiaRes.push(result);
      g_performance.get('russia')![2] = result;
      result = await measureBatch(() => {
        jsonStr = CustomGeoTransformer.classStringify(customGeo);
      }, RussiaRound);
      russiaRes.push(result);
      g_performance.get('russia')![3] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(104.24377441406244);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(77.74894634700438);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(36.749267578125);

      printPerformanceResult('ClassTrans', 'russia', russiaRes);

      ArkTools.hintGC();
    });

    it('RussiaPerformanceUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      let RussiaRound: number = PerfTestRounds.RUSSIA;
      const filename = 'russia.json';
      let data: string;
      let customGeo: ClassTransCustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let russiaRes: Array<number> = new Array();

      // quick-transfomers
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureBatch(() => {
        customGeo = CustomGeoTransformer.classParse(data);
      }, RussiaRound);
      russiaRes.push(result);
      g_performance.get('russia')![4] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(104.24377441406244);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(77.74894634700438);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(36.749267578125);

      printPerformanceResult('QuickTrans', 'russia', russiaRes);

      ArkTools.hintGC();
    });

    it('PrintPerformance', TestType.FUNCTION, () => {
      PrintPerformanceResult();
    });
  });
}