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
import { camelCaseAndNoSendable_addressbook_tutorial, pbjs_tutorial } from '@hadss/turbotransprotobufcommon';
import {
  getAddressBookByCount, getAddressBookDecodeStr
} from 'libturbotransprotobuftest.so';
import { measureBatch } from '../../utils/PerformanceUtil';
import { getUint8ArrayChecksum } from '../../utils/Compare';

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

export default function AddressBookPerformanceTest() {


  describe('AddressBookPerformanceTest', () => {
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
     * 小数据，10条，种子使用1（种子保证数据可以复现）
     */
    it('smallPerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const count = 10;
      const data = getAddressBookByCount(count, 0);
      if (!data) {
        console.log("随机生成的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const round = 10;
      const smallRes: Array<number> = new Array();
      let smallData: camelCaseAndNoSendable_addressbook_tutorial.AddressBook | undefined;
      let decodeAverage = await measureBatch(() => {
        smallData = camelCaseAndNoSendable_addressbook_tutorial.AddressBook.decode(data);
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
        smallDateArraybuffer = camelCaseAndNoSendable_addressbook_tutorial.AddressBook.encode(decodeData);
      }, round);
      if (!smallDateArraybuffer) {
        console.log("data 为空");
        expect(true).assertEqual(false);
        return;
      }
      smallRes.push(encodeAverage);
      const decodeStr = getAddressBookDecodeStr(data);
      const obj: ESObject = JSON.parse(decodeStr);
      expect(smallData.people.length).assertEqual(count);
      for (let i = 0; i < smallData.people.length; i++) {
        expect(smallData.people[i].name).assertEqual(obj["people"][i]["name"]);
        expect(smallData.people[i].email).assertEqual(obj["people"][i]["email"]);
        expect(smallData.people[i].insertTime).assertEqual(obj["people"][i]["insertTime"]);
        expect(smallData.people[i].id).assertEqual(obj["people"][i]["id"]);
        for (let j = 0; j < smallData.people[i].historyCallTime.length; j++) {
          const element = smallData.people[i].historyCallTime[j];
          expect(element).assertEqual(obj["people"][i]["historyCallTime"][j]);
        }
        for (let j = 0; j < smallData.people[i].phones.length; j++) {
          const element = smallData.people[i].phones[j];
          expect(element.number).assertEqual(obj["people"][i]["phones"][j]["number"]);
          expect(element.type).assertEqual(obj["people"][i]["phones"][j]["type"]);
        }
      }
      expect(getUint8ArrayChecksum(new Uint8Array(data))).assertEqual(getUint8ArrayChecksum(new Uint8Array(smallDateArraybuffer)));

      PrintOnePerformanceResult('TurboTrans', 'small', smallRes);
      ArkTools.hintGC();
    });

    /**
     * 中数据，50条，种子使用2（种子保证数据可以复现）
     */
    it('mediumPerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const count = 50;
      const data = getAddressBookByCount(count, 1);
      if (!data) {
        console.log("随机生成的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const round = 1;
      const mediumRes: Array<number> = new Array();
      let mediumData: camelCaseAndNoSendable_addressbook_tutorial.AddressBook | undefined;
      let decodeAverage = await measureBatch(() => {
        mediumData = camelCaseAndNoSendable_addressbook_tutorial.AddressBook.decode(data);
      }, round);
      mediumRes.push(decodeAverage);

      let mediumDateArraybuffer: ArrayBuffer | undefined;
      if (!mediumData) {
        console.log("反序列化的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const decodeData = mediumData;
      const encodeAverage = await measureBatch(() => {
        mediumDateArraybuffer = camelCaseAndNoSendable_addressbook_tutorial.AddressBook.encode(decodeData);
      }, round);

      if (!mediumDateArraybuffer) {
        console.log("data 为空");
        expect(true).assertEqual(false);
        return;
      }
      mediumRes.push(encodeAverage);
      const decodeStr = getAddressBookDecodeStr(data);
      const obj: ESObject = JSON.parse(decodeStr);
      expect(mediumData.people.length).assertEqual(count);
      for (let i = 0; i < mediumData.people.length; i++) {
        expect(mediumData.people[i].name).assertEqual(obj["people"][i]["name"]);
        expect(mediumData.people[i].email).assertEqual(obj["people"][i]["email"]);
        expect(mediumData.people[i].insertTime).assertEqual(obj["people"][i]["insertTime"]);
        expect(mediumData.people[i].id).assertEqual(obj["people"][i]["id"]);
        for (let j = 0; j < mediumData.people[i].historyCallTime.length; j++) {
          const element = mediumData.people[i].historyCallTime[j];
          expect(element).assertEqual(obj["people"][i]["historyCallTime"][j]);
        }
        for (let j = 0; j < mediumData.people[i].phones.length; j++) {
          const element = mediumData.people[i].phones[j];
          expect(element.number).assertEqual(obj["people"][i]["phones"][j]["number"]);
          expect(element.type).assertEqual(obj["people"][i]["phones"][j]["type"]);
        }
      }
      expect(getUint8ArrayChecksum(new Uint8Array(data))).assertEqual(getUint8ArrayChecksum(new Uint8Array(mediumDateArraybuffer)));
      PrintOnePerformanceResult('TurboTrans', 'medium', mediumRes);
      ArkTools.hintGC();
    });

    /**
     * 大数据，100条，种子使用3（种子保证数据可以复现）
     */
    it('largePerformanceUsingTurboTrans', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const count = 100;
      const data = getAddressBookByCount(count, 2);
      if (!data) {
        console.log("随机生成的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const round = 1;
      const largeRes: Array<number> = new Array();
      let largeData: camelCaseAndNoSendable_addressbook_tutorial.AddressBook | undefined;
      let decodeAverage = await measureBatch(() => {
        largeData = camelCaseAndNoSendable_addressbook_tutorial.AddressBook.decode(data);
      }, round);
      largeRes.push(decodeAverage);

      let largeDateArraybuffer: ArrayBuffer | undefined;
      if (!largeData) {
        console.log("反序列化的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const decodeData = largeData;
      const encodeAverage = await measureBatch(() => {
        largeDateArraybuffer = camelCaseAndNoSendable_addressbook_tutorial.AddressBook.encode(decodeData);
      }, round);
      if (!largeDateArraybuffer) {
        console.log("data 为空");
        expect(true).assertEqual(false);
        return;
      }
      largeRes.push(encodeAverage);
      const decodeStr = getAddressBookDecodeStr(data);
      const obj: ESObject = JSON.parse(decodeStr);
      expect(largeData.people.length).assertEqual(count);
      for (let i = 0; i < largeData.people.length; i++) {
        expect(largeData.people[i].name).assertEqual(obj["people"][i]["name"]);
        expect(largeData.people[i].email).assertEqual(obj["people"][i]["email"]);
        expect(largeData.people[i].insertTime).assertEqual(obj["people"][i]["insertTime"]);
        expect(largeData.people[i].id).assertEqual(obj["people"][i]["id"]);
        for (let j = 0; j < largeData.people[i].historyCallTime.length; j++) {
          const element = largeData.people[i].historyCallTime[j];
          expect(element).assertEqual(obj["people"][i]["historyCallTime"][j]);
        }
        for (let j = 0; j < largeData.people[i].phones.length; j++) {
          const element = largeData.people[i].phones[j];
          expect(element.number).assertEqual(obj["people"][i]["phones"][j]["number"]);
          expect(element.type).assertEqual(obj["people"][i]["phones"][j]["type"]);
        }
      }
      expect(getUint8ArrayChecksum(new Uint8Array(data)))
        .assertEqual(getUint8ArrayChecksum(new Uint8Array(largeDateArraybuffer)));
      PrintOnePerformanceResult('TurboTrans', 'large', largeRes);
      ArkTools.hintGC();
    });

    it('smallPerformanceUsingPbjs', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAddressBookByCount(10, 0);
      if (!data) {
        console.log("随机生成的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const round = 10;
      const smallRes: Array<number> = new Array();
      let smallData: pbjs_tutorial.AddressBook | undefined;
      let uint8Data = new Uint8Array(data);
      let decodeAverage = await measureBatch(() => {
        smallData = pbjs_tutorial.AddressBook.decode(uint8Data);
      }, round);
      smallRes.push(decodeAverage);

      let smallDateArraybuffer: Uint8Array | undefined;
      const encodeAverage = await measureBatch(() => {
        smallDateArraybuffer = pbjs_tutorial.AddressBook.encode(smallData).finish();
      }, round);
      smallRes.push(encodeAverage);
      PrintOnePerformanceResult('pbjs', 'media', smallRes);
      ArkTools.hintGC();
    });

    it('mediumPerformanceUsingPbjs', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAddressBookByCount(50, 1);
      if (!data) {
        console.log("随机生成的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const round = 1;
      const smallRes: Array<number> = new Array();
      let smallData: pbjs_tutorial.AddressBook | undefined;
      let uint8Data = new Uint8Array(data);
      let decodeAverage = await measureBatch(() => {
        smallData = pbjs_tutorial.AddressBook.decode(uint8Data);
      }, round);
      smallRes.push(decodeAverage);

      let smallDateArraybuffer: Uint8Array | undefined;
      const encodeAverage = await measureBatch(() => {
        smallDateArraybuffer = pbjs_tutorial.AddressBook.encode(smallData).finish();
      }, round);
      smallRes.push(encodeAverage);
      PrintOnePerformanceResult('pbjs', 'medium', smallRes);
      ArkTools.hintGC();
    });

    it('latgePerformanceUsingPbjs', TestType.PERFORMANCE, async () => {
      ArkTools.hintGC();
      const data = getAddressBookByCount(100, 2);
      if (!data) {
        console.log("随机生成的数据为空");
        expect(true).assertEqual(false);
        return;
      }
      const round = 1;
      const smallRes: Array<number> = new Array();
      let smallData: pbjs_tutorial.AddressBook | undefined;
      let uint8Data = new Uint8Array(data);
      let decodeAverage = await measureBatch(() => {
        smallData = pbjs_tutorial.AddressBook.decode(uint8Data);
      }, round);
      smallRes.push(decodeAverage);

      let smallDateArraybuffer: Uint8Array | undefined;
      const encodeAverage = await measureBatch(() => {
        smallDateArraybuffer = pbjs_tutorial.AddressBook.encode(smallData).finish();
      }, round);
      smallRes.push(encodeAverage);
      PrintOnePerformanceResult('pbjs', 'large', smallRes);
      ArkTools.hintGC();
    });
  });
}