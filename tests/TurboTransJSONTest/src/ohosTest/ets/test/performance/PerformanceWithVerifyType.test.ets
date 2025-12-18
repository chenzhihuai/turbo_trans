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

import { describe, expect, it, TestType } from '@ohos/hypium';
import { json } from '@hadss/turbo-trans-json';
import { waitForGC } from '../../utils/SleepUtil';
import { measureBatch } from '../../utils/PerformanceUtil';
import {
  CustomGeo,
  loadSharedRawFileToString,
  PerfTestRounds,
  SmallData,
  X0
} from 'performancetestsharedstuff';
import { testDelegatorContext } from '../../utils/TestDelegatorContext';

/**
 * 手动触发GC
 */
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

export default function PerformanceTestWithVerifyDecodingType() {
  describe('PerformanceTestWithVerifyDecodingType', () => {

    const hmjson = json({ verifyEncodingType: true, verifyDecodingType: true });

    it('checkVerifyDecodingType', 0, () => {
      expect(hmjson.options.verifyEncodingType).assertEqual(true);
      expect(hmjson.options.verifyDecodingType).assertEqual(true);
    });

    it('SmallPerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const fileName = 'small.json';
      const round = PerfTestRounds.SMALL;
      const jsonString = loadSharedRawFileToString(testDelegatorContext, fileName);
      let smallRes: Array<Number> = new Array();

      let decoded: SmallData | undefined;
      const decodeAverage = await measureBatch(() => {
        decoded = hmjson.fromString<SmallData>(jsonString, SmallData);
      }, round);
      smallRes.push(decodeAverage);

      let encoded: string | undefined;
      const encodeAverage = await measureBatch(() => {
        encoded = hmjson.toString<SmallData>(decoded!, SmallData);
      }, round);
      smallRes.push(encodeAverage);

      expect(decoded!.v0000).assertEqual("2001-07-01 01:02:03");
      expect(decoded!.v0001).assertEqual(420910.191);
      expect(decoded!.v0002).assertEqual(0.10520);
      expect(decoded!.v0003).assertEqual(2108488986);
      expect(decoded!.v0004).assertEqual("Sayings of the Century");
      expect(decoded!.v0005).assertEqual(1033923723001);
      expect(decoded!.v0006).assertEqual(112233445566778899);
      expect(decoded!.v0007).assertEqual(112233445566778898);
      expect(decoded!.v0008)
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id1");
      expect(decoded!.v0009).assertEqual("2001-07-02 01:02:03");
      expect(decoded!.v0010).assertEqual(420910.192);
      expect(decoded!.v0011).assertEqual(0.10522);
      expect(decoded!.v0012).assertEqual(2108488983);
      expect(decoded!.v0013).assertEqual("Sayings of the Century");
      expect(decoded!.v0014).assertEqual(9007199254740995);
      expect(decoded!.v0015).assertEqual(9007199254740996);
      expect(decoded!.v0016).assertEqual(9007199254740997);
      expect(decoded!.v0017)
        .assertEqual("Sayings of the Century The Lord of the Rings Javaone Keynote ephemeral_idephemeral_idephemeral_idephemeral_id2");

      PrintOnePerformanceResult('TurboTrans', 'small', smallRes);

      ArkTools.hintGC();
    });
    it('hugePerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const fileName = 'huge.json';
      const round = PerfTestRounds.HUGE;
      const jsonString = loadSharedRawFileToString(testDelegatorContext, fileName);
      let hugeRes: Array<Number> = new Array();

      let decoded: X0[] | undefined;
      const decodeAverage = await measureBatch(() => {
        decoded = hmjson.fromString<X0[]>(jsonString, { classKey: 'Array', genericTypes: [X0] });
      }, round);
      hugeRes.push(decodeAverage);

      let encoded: string | undefined;
      const encodeAverage = await measureBatch(() => {
        encoded = hmjson.toString<X0[]>(decoded!, { classKey: 'Array', genericTypes: [X0] });
      }, round);
      hugeRes.push(encodeAverage);

      expect(decoded!.length).assertEqual(1264);
      expect(decoded![3].name).assertEqual('GeneralImprovements');
      expect(decoded![3].sponsor!.name).assertEqual('phpMyAdmin');
      expect(decoded![3].author.name).assertEqual('lakshya.arora');

      PrintOnePerformanceResult('TurboTrans', 'huge', hugeRes);

      ArkTools.hintGC();
    });
    it('Location1PerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const fileName = 'location1.json';
      const round = PerfTestRounds.LOCATION1;
      const jsonString = loadSharedRawFileToString(testDelegatorContext, fileName);
      let location1Res: Array<Number> = new Array();

      let decoded: CustomGeo | undefined;
      const decodeAverage = await measureBatch(() => {
        decoded = hmjson.fromString<CustomGeo>(jsonString, CustomGeo);
      }, round);
      location1Res.push(decodeAverage);

      let encoded: string | undefined;
      const encodeAverage = await measureBatch(() => {
        encoded = hmjson.toString<CustomGeo>(decoded!, CustomGeo);
      }, round);
      location1Res.push(encodeAverage);

      const data = decoded!;
      expect(data.type).assertEqual('FeatureCollection');
      expect(data.features.length).assertEqual(208);

      const feature = data.features[9];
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

      PrintOnePerformanceResult('TurboTrans', 'location1', location1Res);

      ArkTools.hintGC();
    });
    it('Location2PerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      waitForGC();

      const fileName = 'location2.json';
      const round = PerfTestRounds.LOCATION2;
      const jsonString = loadSharedRawFileToString(testDelegatorContext, fileName);
      let location2Res: Array<Number> = new Array();

      let decoded: CustomGeo | undefined;
      const decodeAverage = await measureBatch(() => {
        decoded = hmjson.fromString<CustomGeo>(jsonString, CustomGeo);
      }, round);
      location2Res.push(decodeAverage);

      let encoded: string | undefined;
      const encodeAverage = await measureBatch(() => {
        encoded = hmjson.toString<CustomGeo>(decoded!, CustomGeo);
      }, round);
      location2Res.push(encodeAverage);

      const data = decoded!;
      expect(data.type).assertEqual('FeatureCollection');
      expect(data.features.length).assertEqual(320);

      const feature = data.features[9];
      expect(feature.type).assertEqual('Feature');
      expect(feature.properties.size).assertEqual(0);

      const geometry = feature.geometry;
      expect(geometry.type).assertEqual('Polygon');
      expect(geometry.coordinates.length).assertEqual(1);
      expect(geometry.coordinates[0].length).assertEqual(10);

      const coordinate = geometry.coordinates[0][3];
      expect(coordinate.length).assertEqual(2);

      expect(coordinate[0]).assertEqual(59.08550262451172);
      expect(coordinate[1]).assertEqual(76.06528910119347);

      PrintOnePerformanceResult('TurboTrans', 'location2', location2Res);

      ArkTools.hintGC();
    });
  });
}