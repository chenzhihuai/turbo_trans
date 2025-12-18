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
import {
  ClassTransCustomGeo,
  ClassTransSmall,
  CustomGeoTransformer,
  GSocProject,
  HugeTransformer,
  SmallTransformer
} from 'performancetestsharedstuff';
import { MemoryTestCase } from '../utils/MemoryTestScaffold';

export const smallUsingQuickTrans: MemoryTestCase<ClassTransSmall> = {
  name: 'small using quick-transformer',
  beforeTest: (): void => {
    QuickTransformer.installHook;
  },
  fileName: 'small.json',
  encodeBlock: (obj: ClassTransSmall) => {
    return SmallTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): ClassTransSmall => {
    return SmallTransformer.classParse(jsonString);
  },
  afterTest: () => {
    QuickTransformer.uninstallHook;
  }
};

export const hugeUsingQuickTrans: MemoryTestCase<GSocProject[]> = {
  name: 'huge using quick-transformer',
  beforeTest: () => {
    QuickTransformer.installHook();
  },
  fileName: 'huge.json',
  encodeBlock: (obj: GSocProject[]) => {
    return HugeTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): GSocProject[] => {
    return HugeTransformer.classParse(jsonString);
  },
  afterTest: () => {
    QuickTransformer.uninstallHook();
  }
};

export const location1UsingQuickTrans: MemoryTestCase<ClassTransCustomGeo> = {
  name: 'location1 using quick-transformer',
  beforeTest: () => {
    QuickTransformer.installHook();
  },
  fileName: 'location1.json',
  encodeBlock: (obj: ClassTransCustomGeo) => {
    return CustomGeoTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): ClassTransCustomGeo => {
    return CustomGeoTransformer.classParse(jsonString);
  },
  afterTest: () => {
    QuickTransformer.uninstallHook();
  }
};

export const location2UsingQuickTrans: MemoryTestCase<ClassTransCustomGeo> = {
  name: 'location2 using quick-transformer',
  beforeTest: () => {
    QuickTransformer.installHook();
  },
  fileName: 'location2.json',
  encodeBlock: (obj: ClassTransCustomGeo) => {
    return CustomGeoTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): ClassTransCustomGeo => {
    return CustomGeoTransformer.classParse(jsonString);
  },
  afterTest: () => {
    QuickTransformer.uninstallHook();
  }
};