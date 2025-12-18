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
import { json } from '@hadss/turbo-trans-json';
import { CustomGeo, SmallData, X0 } from 'performancetestsharedstuff';
import { MemoryTestCase } from '../utils/MemoryTestScaffold';

const withoutVerifyTypeTjson = json({
  verifyEncodingType: false,
  verifyDecodingType: false
});

export const smallUsingTurboTransWithoutVerifyType: MemoryTestCase<SmallData> = {
  name: 'small using TurboTrans without verify type',
  fileName: 'small.json',
  encodeBlock: obj => withoutVerifyTypeTjson.toString<SmallData>(obj, SmallData),
  decodeBlock: jsonString => withoutVerifyTypeTjson.fromString<SmallData>(jsonString, SmallData)
};

export const hugeUsingTurboTransWithoutVerifyType: MemoryTestCase<X0[]> = {
  name: 'huge using TurboTrans without verify type',
  fileName: 'huge.json',
  encodeBlock: obj => {
    return withoutVerifyTypeTjson.toString<X0[]>(obj, { classKey: 'Array', genericTypes: [X0] });
  },
  decodeBlock: jsonString => {
    return withoutVerifyTypeTjson.fromString<X0[]>(jsonString, { classKey: 'Array', genericTypes: [X0] });
  }
};

export const location1UsingTurboTransWithoutVerifyType: MemoryTestCase<CustomGeo> = {
  name: 'location1 using TurboTrans without verify type',
  fileName: 'location1.json',
  encodeBlock: obj => withoutVerifyTypeTjson.toString<CustomGeo>(obj, CustomGeo),
  decodeBlock: jsonString => withoutVerifyTypeTjson.fromString<CustomGeo>(jsonString, CustomGeo)
};

export const location2UsingTurboTransWithoutVerifyType: MemoryTestCase<CustomGeo> = {
  name: 'location2 using TurboTrans without verify type',
  fileName: 'location2.json',
  encodeBlock: obj => withoutVerifyTypeTjson.toString<CustomGeo>(obj, CustomGeo),
  decodeBlock: jsonString => withoutVerifyTypeTjson.fromString<CustomGeo>(jsonString, CustomGeo)
};