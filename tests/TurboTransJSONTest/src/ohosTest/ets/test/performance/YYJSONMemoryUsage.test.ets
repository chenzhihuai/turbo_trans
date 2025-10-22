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

import { afterAll, afterEach, beforeAll, beforeEach, describe, it, TestType } from '@ohos/hypium';
import { parse, stringify } from '@hadss/turbo-trans-json/src/main/ets/napi/Index';
import { waitForGC } from '../../utils/SleepUtil';
import { loadDataToString } from '../../utils/DataLoaderUtil';
import { measureMem } from '../../utils/PerformanceUtil';

/**
 * 手动触发GC
 */
declare class ArkTools {
  static hintGC(): void;
}

let g_memory: Map<string, Array<number>> = new Map([
  ['small', new Array<number>(2)],
  ['medium', new Array<number>(2)],
  ['large', new Array<number>(2)],
  ['huge', new Array<number>(2)],
  ['china', new Array<number>(2)],
  ['russia', new Array<number>(2)],
]);

function PrintMemoryResult(): void {
  console.log('---------------Memory Result---------------');
  console.log('\t\t\t\t\t\tYYJSON');
  for (let keyValue of g_memory.entries()) {
    const key = keyValue[0].padEnd(8, ' ');
    const value = keyValue[1];
    console.log(`${key}序列化\t\t` + `${value[1] === undefined ? 'NA\t' : value[1]}KB`);
    console.log(`${key}反序列化\t\t` + `${value[0] === undefined ? 'NA\t' : value[0]}KB`);
  }
  console.log('-------------------------------------------');
}

function printMemResult(funcName: string, dataName: string, res: Array<number>) {
  console.log('---------------Memory Result---------------');
  console.log('\t\t\t\t\t\t' + funcName);
  const name = dataName.padEnd(8, ' ');
  console.log(name + '序列化\t\t' + `${res[1] === undefined ? 'NA\t' : res[1]}KB`);
  console.log(name + '反序列化\t\t' + `${res[0] === undefined ? 'NA\t' : res[0]}KB`);
  console.log('-------------------------------------------');
}

export default function YYJSONMemoryUsageTest() {
  describe('YYJSONMemoryUsageTest', () => {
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

    it('SmallMemUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'small.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let smallRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => {
        esObj = parse(data);
      });
      smallRes.push(result);
      g_memory.get('small')![0] = result;
      result = await measureMem(() => {
        jsonStr = stringify(esObj);
      });
      smallRes.push(result);
      g_memory.get('small')![1] = result;

      printMemResult('YYJSON', 'small', smallRes);

      ArkTools.hintGC();
    });

    it('MediumMemUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'github_events.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let mediumRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => {
        esObj = parse(data);
      });
      mediumRes.push(result);
      g_memory.get('medium')![0] = result;
      result = await measureMem(() => {
        jsonStr = stringify(esObj);
      });
      mediumRes.push(result);
      g_memory.get('medium')![1] = result;

      printMemResult('YYJSON', 'medium', mediumRes);

      ArkTools.hintGC();
    });

    it('LargeMemUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'twitter.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let largeRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => {
        esObj = parse(data);
      });
      largeRes.push(result);
      g_memory.get('large')![0] = result;
      result = await measureMem(() => {
        jsonStr = stringify(esObj);
      });
      largeRes.push(result);
      g_memory.get('large')![1] = result;

      printMemResult('YYJSON', 'large', largeRes);

      ArkTools.hintGC();
    });

    it('HugeMemUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'huge.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let hugeRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => {
        esObj = parse(data);
      });
      hugeRes.push(result);
      g_memory.get('huge')![0] = result;
      result = await measureMem(() => {
        jsonStr = stringify(esObj);
      });
      hugeRes.push(result);
      g_memory.get('huge')![1] = result;

      printMemResult('YYJSON', 'huge', hugeRes);

      ArkTools.hintGC();
    });

    it('ChinaMemUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'china.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let chinaRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => {
        esObj = parse(data);
      });
      chinaRes.push(result);
      g_memory.get('china')![0] = result;
      result = await measureMem(() => {
        jsonStr = stringify(esObj);
      });
      chinaRes.push(result);
      g_memory.get('china')![1] = result;

      printMemResult('YYJSON', 'china', chinaRes);

      ArkTools.hintGC();
    });

    it('RussiaMemUsingYYJSON', TestType.PERFORMANCE, async () => {
      waitForGC();

      const filename = 'russia.json';
      let data: string;
      let esObj: ESObject;
      let jsonStr: string;
      let result: number;
      let russiaRes: Array<number> = new Array();

      data = loadDataToString(filename);
      result = await measureMem(() => {
        esObj = parse(data);
      });
      russiaRes.push(result);
      g_memory.get('russia')![0] = result;
      result = await measureMem(() => {
        jsonStr = stringify(esObj);
      });
      russiaRes.push(result);
      g_memory.get('russia')![1] = result;

      printMemResult('YYJSON', 'russia', russiaRes);

      ArkTools.hintGC();
    });

    it('PrintMemResult', 0, () => {
      PrintMemoryResult();
    });
  });
}