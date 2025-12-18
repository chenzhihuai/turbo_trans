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
import {
  ClassTransCustomGeo,
  ClassTransSmall,
  CustomGeoTransformer,
  GSocProject,
  HugeTransformer,
  SmallTransformer
} from 'performancetestsharedstuff';
import { MemoryTestCase } from '../utils/MemoryTestScaffold';

export const smallUsingClassTrans: MemoryTestCase<ClassTransSmall> = {
  name: 'small using class-transformer',
  fileName: 'small.json',
  encodeBlock: (obj: ClassTransSmall) => {
    return SmallTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): ClassTransSmall => {
    return SmallTransformer.classParse(jsonString);
  }
};

export const hugeUsingClassTrans: MemoryTestCase<GSocProject[]> = {
  name: 'huge using class-transformer',
  fileName: 'huge.json',
  encodeBlock: (obj: GSocProject[]) => {
    return HugeTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): GSocProject[] => {
    return HugeTransformer.classParse(jsonString);
  }
};

export const location1UsingClassTrans: MemoryTestCase<ClassTransCustomGeo> = {
  name: 'location1 using class-transformer',
  fileName: 'location1.json',
  encodeBlock: (obj: ClassTransCustomGeo) => {
    return CustomGeoTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): ClassTransCustomGeo => {
    return CustomGeoTransformer.classParse(jsonString);
  }
};

export const location2UsingClassTrans: MemoryTestCase<ClassTransCustomGeo> = {
  name: 'location2 using class-transformer',
  fileName: 'location2.json',
  encodeBlock: (obj: ClassTransCustomGeo) => {
    return CustomGeoTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): ClassTransCustomGeo => {
    return CustomGeoTransformer.classParse(jsonString);
  }
};