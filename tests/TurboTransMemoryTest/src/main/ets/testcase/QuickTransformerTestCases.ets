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
  GitHubEvent,
  GitHubTransformer,
  GSocProject,
  HugeTransformer,
  SmallTransformer,
  TwitterData,
  TwitterTransformer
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

export const mediumUsingQuickTrans: MemoryTestCase<GitHubEvent[]> = {
  name: 'medium using quick-transformer',
  beforeTest: () => {
    QuickTransformer.installHook();
  },
  fileName: 'github_events.json',
  encodeBlock: (obj: GitHubEvent[]) => {
    return GitHubTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): GitHubEvent[] => {
    return GitHubTransformer.classParse(jsonString);
  },
  afterTest: () => {
    QuickTransformer.uninstallHook();
  },
};

export const largeUsingQuickTrans: MemoryTestCase<TwitterData> = {
  name: 'large using quick-transformer',
  beforeTest: () => {
    QuickTransformer.installHook();
  },
  fileName: 'twitter.json',
  encodeBlock: (obj: TwitterData) => {
    return TwitterTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): TwitterData => {
    return TwitterTransformer.classParse(jsonString);
  },
  afterTest: () => {
    QuickTransformer.uninstallHook();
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

export const chinaUsingQuickTrans: MemoryTestCase<ClassTransCustomGeo> = {
  name: 'china using quick-transformer',
  beforeTest: () => {
    QuickTransformer.installHook();
  },
  fileName: 'china.json',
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

export const russiaUsingQuickTrans: MemoryTestCase<ClassTransCustomGeo> = {
  name: 'russia using quick-transformer',
  beforeTest: () => {
    QuickTransformer.installHook();
  },
  fileName: 'russia.json',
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