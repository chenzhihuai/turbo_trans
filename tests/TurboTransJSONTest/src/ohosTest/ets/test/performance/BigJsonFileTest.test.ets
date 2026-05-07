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
import { parseInc } from '@hadss/turbo-trans-json/src/main/ets/napi/Index';
import { loadDataToArrayBuffer } from '../../utils/DataLoaderUtil';
import { measureBigFile } from '../../utils/PerformanceUtil';

/**
 * 手动触发GC
 */
declare class ArkTools {
  static hintGC(): void;
}

export default function BigJsonFileTest() {
  describe('BigJsonFileTest', () => {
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

    it('Location3Test', TestType.PERFORMANCE, async () => {
      const filename = 'location3.json';
      let esObj: ESObject;
      let average: number;
      let len = 0;

      const rawFileData = loadDataToArrayBuffer(filename);
      average = await measureBigFile(() => {
        esObj = parseInc(rawFileData);
      });

      expect(esObj['features'][0]['geometry']['coordinates'][0][0][0]).assertEqual(-122.422003528252475);
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][0][0][0])
        .assertEqual(-122.424075168366173);
      len = esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'].length;
      expect(esObj['features'][esObj['features'].length - 1]['geometry']['coordinates'][len - 1][0][1])
        .assertEqual(37.782909438426415);

      console.log('Location3反序列化\t\t\t' + (average).toFixed(3));

      ArkTools.hintGC();
    });
  });
}