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

import { HMJSON } from '@hadss/hmserialization-json';
import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it, TestType } from '@ohos/hypium';
import { CustomGeo } from 'turbotransjsontest/ets/model/JsonFileModel/china/CustomGeo';
import { loadDataToArrayBuffer } from '../../utils/DataLoaderUtil';

declare class ArkTools {
  static hintGC(): void;
}

export default function IHMJSONTest() {
  describe('IHMJSONTest', () => {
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

    it('decodeFromBufferTest', TestType.FUNCTION, () => {
      const fileName = 'china.json';
      const buffer = loadDataToArrayBuffer(fileName);

      let decoded = HMJSON.decodeFromBuffer<CustomGeo>(buffer, CustomGeo);

      const china = decoded!;
      expect(china.type).assertEqual('FeatureCollection');
      expect(china.features.length).assertEqual(208);

      const feature = china.features[9];
      expect(feature.type).assertEqual('Feature');
      expect(feature.properties.size).assertEqual(0);

      const geometry = feature.geometry;
      expect(geometry.type).assertEqual('Polygon');
      expect(geometry.coordinates.length).assertEqual(1);
      expect(geometry.coordinates[0].length).assertEqual(8);

      const coordinate = geometry.coordinates[0][3];
      expect(coordinate.length).assertEqual(2);
      expect(coordinate[0]).assertEqual(121.17782592773432);
      expect(coordinate[1]).assertEqual(39.08370518740625);

      ArkTools.hintGC();
    });

    it('decodeFromBufferAsyncTest', TestType.FUNCTION, async () => {
      const fileName = 'china.json';
      const buffer = loadDataToArrayBuffer(fileName);

      let decoded = await HMJSON.decodeFromBufferAsync<CustomGeo>(buffer, CustomGeo);

      const china = decoded!;
      expect(china.type).assertEqual('FeatureCollection');
      expect(china.features.length).assertEqual(208);

      const feature = china.features[9];
      expect(feature.type).assertEqual('Feature');
      expect(feature.properties.size).assertEqual(0);

      const geometry = feature.geometry;
      expect(geometry.type).assertEqual('Polygon');
      expect(geometry.coordinates.length).assertEqual(1);
      expect(geometry.coordinates[0].length).assertEqual(8);

      const coordinate = geometry.coordinates[0][3];
      expect(coordinate.length).assertEqual(2);
      expect(coordinate[0]).assertEqual(121.17782592773432);
      expect(coordinate[1]).assertEqual(39.08370518740625);

      ArkTools.hintGC();
    });

    it('decodeFromJsonNodeTest', TestType.FUNCTION, () => {
      const fileName = 'china.json';
      const buffer = loadDataToArrayBuffer(fileName);

      let jsonNode = HMJSON.parseToJsonNodeFromBuffer(buffer);
      let decoded = HMJSON.decodeFromJsonNode<CustomGeo>(jsonNode, CustomGeo);

      const china = decoded!;
      expect(china.type).assertEqual('FeatureCollection');
      expect(china.features.length).assertEqual(208);

      const feature = china.features[9];
      expect(feature.type).assertEqual('Feature');
      expect(feature.properties.size).assertEqual(0);

      const geometry = feature.geometry;
      expect(geometry.type).assertEqual('Polygon');
      expect(geometry.coordinates.length).assertEqual(1);
      expect(geometry.coordinates[0].length).assertEqual(8);

      const coordinate = geometry.coordinates[0][3];
      expect(coordinate.length).assertEqual(2);
      expect(coordinate[0]).assertEqual(121.17782592773432);
      expect(coordinate[1]).assertEqual(39.08370518740625);

      ArkTools.hintGC();
    });
  });
}