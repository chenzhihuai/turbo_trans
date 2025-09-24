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
import { describe, beforeAll, beforeEach, afterEach, afterAll, it, TestType, expect } from '@ohos/hypium';
import { Small, SmallTransformer } from '../../../main/ets/models/Small';
import { GitHubEvent, GitHubTransformer } from '../../../main/ets/models/GitHubModels';
import { TwitterData, TwitterTransformer } from '../../../main/ets/models/TwitterModels';
import { GSocProject, HugeTransformer } from '../../../main/ets/models/Huge';
import { CustomGeo, CustomGeoTransformer } from '../../../main/ets/models/CustomGeo';
import { waitForGC } from '../utils/SleepUtil';
import { loadDataToString } from '../utils/DataLoaderUtil';
import { measureMem } from '../utils/PerformanceUtil';

/**
 * 手动触发GC
 */
declare class ArkTools {
  static hintGC(): void;
}

let g_memory: Map<string, Array<number>> = new Map([
  ['small', new Array<number>(6)],
  ['medium', new Array<number>(6)],
  ['large', new Array<number>(6)],
  ['huge', new Array<number>(6)],
  ['china', new Array<number>(6)],
  ['russia', new Array<number>(6)],
]);

function PrintMemoryResult(): void {
  console.log('------------------------------Memory Result------------------------------');
  console.log('\t\t\t\t\t\tohos.util.json\t\tclass-transformer\t\tquick-transformer');
  for (let keyValue of g_memory.entries()) {
    const key = keyValue[0].padEnd(8, ' ');
    const value = keyValue[1];
    console.log(`${key}序列化\t\t\t` +
      `${value[1] === undefined ? 'NA\t' : value[1].toFixed(1) + 'KB'}\t\t\t\t` +
      `${value[3] === undefined ? 'NA\t' : value[3].toFixed(1) + 'KB'}\t\t\t\t` +
      `${value[5] === undefined ? 'NA\t' : value[5].toFixed(1) + 'KB'}`);
    console.log(`${key}反序列化\t\t\t` +
      `${value[0] === undefined ? 'NA\t' : value[0].toFixed(1) + 'KB'}\t\t\t\t` +
      `${value[2] === undefined ? 'NA\t' : value[2].toFixed(1) + 'KB'}\t\t\t\t` +
      `${value[4] === undefined ? 'NA\t' : value[4].toFixed(1) + 'KB'}`);
  }
  console.log('-------------------------------------------------------------------------');
}

function printMemResult(funcName: string, dataName: string, res: Array<number>) {
  console.log('------------Memory Result------------');
  console.log('\t\t\t\t\t\t' + funcName);
  const name = dataName.padEnd(8, ' ');
  console.log(name + '序列化\t\t\t' +
    `${res[1] === undefined ? 'NA\t' : res[1].toFixed(1) + 'KB'}`);
  console.log(name + '反序列化\t\t\t' +
    `${res[0] === undefined ? 'NA\t' : res[0].toFixed(1) + 'KB'}`);
  console.log('-------------------------------------');
}

export default function MemoryTest() {
  describe('MemoryTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    })
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    })
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    })
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    })

    it('SmallMemUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'small.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let smallRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => { esObj = SmallTransformer.parse(data) }, );
      smallRes.push(result);
      g_memory.get('small')![0] = result;
      result = await measureMem(() => { jsonStr = SmallTransformer.stringify(esObj) });
      smallRes.push(result);
      g_memory.get('small')![1] = result;

      expect(esObj['v0000']).assertEqual("2001-07-01 01:02:03");
      expect(esObj['v0010']).assertEqual(420910.192);
      expect(esObj['v0014']).assertEqual(9007199254740995n);

      printMemResult('OhosUtilJson', 'small', smallRes);

      ArkTools.hintGC();
    })

    it('SmallMemUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'small.json';
      let data: string;
      let small: Small;
      let jsonStr: string;
      let result: number;
      let smallRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { small = SmallTransformer.classParse(data) });
      smallRes.push(result);
      g_memory.get('small')![2] = result;
      result = await measureMem(() => { jsonStr = SmallTransformer.classStringify(small) });
      smallRes.push(result);
      g_memory.get('small')![3] = result;

      expect(small!.v0000).assertEqual("2001-07-01 01:02:03");
      expect(small!.v0010).assertEqual(420910.192);
      expect(small!.v0014).assertEqual(9007199254740995n);

      printMemResult('ClassTrans', 'small', smallRes);

      ArkTools.hintGC();
    })

    it('SmallMemUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'small.json';
      let data: string;
      let small: Small;
      let jsonStr: string;
      let result: number;
      let smallRes: Array<number> = new Array();

      // quick-transfomer
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { small = SmallTransformer.classParse(data) });
      smallRes.push(result);
      g_memory.get('small')![4] = result;

      expect(small!.v0000).assertEqual("2001-07-01 01:02:03");
      expect(small!.v0010).assertEqual(420910.192);
      expect(small!.v0014).assertEqual(9007199254740995n);

      printMemResult('QuickTrans', 'small', smallRes);

      ArkTools.hintGC();
    })

    it('MediumMemUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'github_events.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let mediumRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => { esObj = GitHubTransformer.parse(data) }, );
      mediumRes.push(result);
      g_memory.get('medium')![0] = result;
      result = await measureMem(() => { jsonStr = GitHubTransformer.stringify(esObj) });
      mediumRes.push(result);
      g_memory.get('medium')![1] = result;

      expect(esObj[0]['actor']['gravatar_id']).assertEqual("a7cec1f75a06a5f8ab53139515da5d99");
      expect(esObj[1]['actor']['avatar_url']).assertEqual("https://secure.gravatar.com/avatar/51c8c8adbe8abff73c" +
        "622a734afae4b0?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png");
      expect(esObj[esObj.length - 1]['payload']['forkee']['owner']['id']).assertEqual(1354081);

      printMemResult('OhosUtilJson', 'medium', mediumRes);

      ArkTools.hintGC();
    })

    it('MediumMemUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'github_events.json';
      let data: string;
      let gitHubEvents: GitHubEvent[];
      let jsonStr: string;
      let result: number;
      let mediumRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { gitHubEvents = GitHubTransformer.classParse(data) });
      mediumRes.push(result);
      g_memory.get('medium')![2] = result;
      result = await measureMem(() => { jsonStr = GitHubTransformer.classStringify(gitHubEvents) });
      mediumRes.push(result);
      g_memory.get('medium')![3] = result;

      expect(gitHubEvents![0].actor.gravatar_id).assertEqual("a7cec1f75a06a5f8ab53139515da5d99");
      expect(gitHubEvents![1].actor.avatar_url).assertEqual("https://secure.gravatar.com/avatar/51c8c8adbe8abff73c" +
        "622a734afae4b0?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png");
      expect(gitHubEvents![gitHubEvents!.length - 1].payload.forkee!.owner.id).assertEqual(1354081);

      printMemResult('ClassTrans', 'medium', mediumRes);

      ArkTools.hintGC();
    })

    it('MediumMemUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'github_events.json';
      let data: string;
      let gitHubEvents: GitHubEvent[];
      let jsonStr: string;
      let result: number;
      let mediumRes: Array<number> = new Array();

      // quick-transfomer
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { gitHubEvents = GitHubTransformer.classParse(data) });
      mediumRes.push(result);
      g_memory.get('medium')![4] = result;

      expect(gitHubEvents![0].actor.gravatar_id).assertEqual("a7cec1f75a06a5f8ab53139515da5d99");
      expect(gitHubEvents![1].actor.avatar_url).assertEqual("https://secure.gravatar.com/avatar/51c8c8adbe8abff73c" +
        "622a734afae4b0?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png");
      expect(gitHubEvents![gitHubEvents!.length - 1].payload.forkee!.owner.id).assertEqual(1354081);

      printMemResult('QuickTrans', 'medium', mediumRes);

      ArkTools.hintGC();
    })

    it('LargeMemUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'twitter.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let largeRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => { esObj = TwitterTransformer.parse(data) }, );
      largeRes.push(result);
      g_memory.get('large')![0] = result;
      result = await measureMem(() => { jsonStr = TwitterTransformer.stringify(esObj) });
      largeRes.push(result);
      g_memory.get('large')![1] = result;

      expect(esObj['statuses'][0]['source']).assertEqual(
        "<ahref=\"http://twitter.com/download/iphone\"rel=\"nofollow\">TwitterforiPhone</a>");
      expect(esObj['statuses'][esObj['statuses'].length - 1]['id']).assertEqual(505874847260352513n);
      expect(esObj['search_metadata']['max_id']).assertEqual(505874924095815700n);

      printMemResult('OhosUtilJson', 'large', largeRes);

      ArkTools.hintGC();
    })

    it('LargeMemUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'twitter.json';
      let data: string;
      let twitterData: TwitterData;
      let jsonStr: string;
      let result: number;
      let largeRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { twitterData = TwitterTransformer.classParse(data) });
      largeRes.push(result);
      g_memory.get('large')![2] = result;
      result = await measureMem(() => { jsonStr = TwitterTransformer.classStringify(twitterData) });
      largeRes.push(result);
      g_memory.get('large')![3] = result;

      expect(twitterData!.statuses[0].source).assertEqual(
        "<ahref=\"http://twitter.com/download/iphone\"rel=\"nofollow\">TwitterforiPhone</a>");
      expect(twitterData!.statuses[twitterData!.statuses.length - 1].id).assertEqual(505874847260352513n);
      expect(twitterData!.search_metadata.max_id).assertEqual(505874924095815700n);

      printMemResult('ClassTrans', 'large', largeRes);

      ArkTools.hintGC();
    })

    it('LargeMemUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'twitter.json';
      let data: string;
      let twitterData: TwitterData;
      let jsonStr: string;
      let result: number;
      let largeRes: Array<number> = new Array();

      // quick-transfomer
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { twitterData = TwitterTransformer.classParse(data) });
      largeRes.push(result);
      g_memory.get('large')![4] = result;

      expect(twitterData!.statuses[0].source).assertEqual(
        "<ahref=\"http://twitter.com/download/iphone\"rel=\"nofollow\">TwitterforiPhone</a>");
      expect(twitterData!.statuses[twitterData!.statuses.length - 1].id).assertEqual(505874847260352513n);
      expect(twitterData!.search_metadata.max_id).assertEqual(505874924095815700n);

      printMemResult('QuickTrans', 'large', largeRes);

      ArkTools.hintGC();
    })

    it('HugeMemUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'huge.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let hugeRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => { esObj = HugeTransformer.parse(data) }, );
      hugeRes.push(result);
      g_memory.get('huge')![0] = result;
      result = await measureMem(() => { jsonStr = HugeTransformer.stringify(esObj) });
      hugeRes.push(result);
      g_memory.get('huge')![1] = result;

      expect(esObj[0]['@context']).assertEqual("http://schema.org");
      expect(esObj[1]['sponsor']['@type']).assertEqual("Organization");
      expect(esObj[1263]['author']['name']).assertEqual("OlegSerikov");

      printMemResult('OhosUtilJson', 'huge', hugeRes);

      ArkTools.hintGC();
    })

    it('HugeMemUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'huge.json';
      let data: string;
      let gSocData: GSocProject[];
      let jsonStr: string;
      let result: number;
      let hugeRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { gSocData = HugeTransformer.classParse(data) });
      hugeRes.push(result);
      g_memory.get('huge')![2] = result;
      result = await measureMem(() => { jsonStr = HugeTransformer.classStringify(gSocData) });
      hugeRes.push(result);
      g_memory.get('huge')![3] = result;

      expect(gSocData![0].context).assertEqual("http://schema.org");
      expect(gSocData![1].sponsor.type).assertEqual("Organization");
      expect(gSocData![1263].author.name).assertEqual("OlegSerikov");

      printMemResult('ClassTrans', 'huge', hugeRes);

      ArkTools.hintGC();
    })

    it('HugeMemUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'huge.json';
      let data: string;
      let gSocData: GSocProject[];
      let jsonStr: string;
      let result: number;
      let hugeRes: Array<number> = new Array();

      // quick-transfomer
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { gSocData = HugeTransformer.classParse(data) });
      hugeRes.push(result);
      g_memory.get('huge')![4] = result;

      expect(gSocData![0].context).assertEqual("http://schema.org");
      expect(gSocData![1].sponsor.type).assertEqual("Organization");
      expect(gSocData![1263].author.name).assertEqual("OlegSerikov");

      printMemResult('QuickTrans', 'huge', hugeRes);

      ArkTools.hintGC();
    })

    it('ChinaMemUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'china.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let len: number;
      let chinaRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => { esObj = CustomGeoTransformer.parse(data) }, );
      chinaRes.push(result);
      g_memory.get('china')![0] = result;
      result = await measureMem(() => { jsonStr = CustomGeoTransformer.stringify(esObj) });
      chinaRes.push(result);
      g_memory.get('china')![1] = result;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(123.31329345703125);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(53.563151688426984);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(112.42446899414062);

      printMemResult('OhosUtilJson', 'china', chinaRes);

      ArkTools.hintGC();
    })

    it('ChinaMemUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'china.json';
      let data: string;
      let customGeo: CustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let chinaRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { customGeo = CustomGeoTransformer.classParse(data) });
      chinaRes.push(result);
      g_memory.get('china')![2] = result;
      result = await measureMem(() => { jsonStr = CustomGeoTransformer.classStringify(customGeo) });
      chinaRes.push(result);
      g_memory.get('china')![3] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(123.31329345703125);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(53.563151688426984);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(112.42446899414062);

      printMemResult('ClassTrans', 'china', chinaRes);

      ArkTools.hintGC();
    })

    it('ChinaMemUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'china.json';
      let data: string;
      let customGeo: CustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let chinaRes: Array<number> = new Array();

      // quick-transfomer
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { customGeo = CustomGeoTransformer.classParse(data) });
      chinaRes.push(result);
      g_memory.get('china')![4] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(123.31329345703125);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(53.563151688426984);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(112.42446899414062);

      printMemResult('QuickTrans', 'china', chinaRes);

      ArkTools.hintGC();
    })

    it('RussiaMemUsingOhosUtilJson', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'russia.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let len: number;
      let russiaRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => { esObj = CustomGeoTransformer.parse(data) }, );
      russiaRes.push(result);
      g_memory.get('russia')![0] = result;
      result = await measureMem(() => { jsonStr = CustomGeoTransformer.stringify(esObj) });
      russiaRes.push(result);
      g_memory.get('russia')![1] = result;

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(104.24377441406244);
      len = esObj['features'][0]['geometry']['coordinates'][0].length;
      expect(esObj['features'][0]['geometry']['coordinates'][0][len - 1][1]).assertEqual(77.74894634700438);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(36.749267578125);

      printMemResult('OhosUtilJson', 'russia', russiaRes);

      ArkTools.hintGC();
    })

    it('RussiaMemUsingClassTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'russia.json';
      let data: string;
      let customGeo: CustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let russiaRes: Array<number> = new Array();

      // class-transfomer
      QuickTransformer.uninstallHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { customGeo = CustomGeoTransformer.classParse(data) });
      russiaRes.push(result);
      g_memory.get('russia')![2] = result;
      result = await measureMem(() => { jsonStr = CustomGeoTransformer.classStringify(customGeo) });
      russiaRes.push(result);
      g_memory.get('russia')![3] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(104.24377441406244);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(77.74894634700438);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(36.749267578125);

      printMemResult('ClassTrans', 'russia', russiaRes);

      ArkTools.hintGC();
    })

    it('RussiaMemUsingQuickTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'russia.json';
      let data: string;
      let customGeo: CustomGeo;
      let jsonStr: string;
      let result: number;
      let len: number;
      let russiaRes: Array<number> = new Array();

      // quick-transfomer
      QuickTransformer.installHook();
      data = loadDataToString(filename);
      result = await measureMem(() => { customGeo = CustomGeoTransformer.classParse(data) });
      russiaRes.push(result);
      g_memory.get('russia')![4] = result;

      expect(customGeo!.features[0].geometry.coordinates[0][0][0]).assertEqual(104.24377441406244);
      len = customGeo!.features[0].geometry.coordinates[0].length;
      expect(customGeo!.features[0].geometry.coordinates[0][len - 1][1]).assertEqual(77.74894634700438);
      expect(customGeo!.features[customGeo!.features.length - 1].geometry.coordinates[0][0][0])
        .assertEqual(36.749267578125);

      printMemResult('QuickTrans', 'russia', russiaRes);

      ArkTools.hintGC();
    })

    it('PrintMemResult', TestType.FUNCTION, () => {
      PrintMemoryResult();
    })
  })
}