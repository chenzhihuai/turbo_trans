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
import { ClassTransCustomGeo,
  ClassTransSmall,
  CustomGeoTransformer, GitHubEvent, GitHubTransformer,
  GSocProject,
  HugeTransformer,
  SmallTransformer,
  TwitterData,
  TwitterTransformer} from 'performancetestsharedstuff';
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

export const mediumUsingClassTrans: MemoryTestCase<GitHubEvent[]> = {
  name: 'medium using class-transformer',
  fileName: 'github_events.json',
  encodeBlock: (obj: GitHubEvent[]) => {
    return GitHubTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): GitHubEvent[] => {
    return GitHubTransformer.classParse(jsonString);
  }
};

export const largeUsingClassTrans: MemoryTestCase<TwitterData> = {
  name: 'large using class-transformer',
  fileName: 'twitter.json',
  encodeBlock: (obj: TwitterData) => {
    return TwitterTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): TwitterData => {
    return TwitterTransformer.classParse(jsonString);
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

export const chinaUsingClassTrans: MemoryTestCase<ClassTransCustomGeo> = {
  name: 'china using class-transformer',
  fileName: 'china.json',
  encodeBlock: (obj: ClassTransCustomGeo) => {
    return CustomGeoTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): ClassTransCustomGeo => {
    return CustomGeoTransformer.classParse(jsonString);
  }
};

export const russiaUsingClassTrans: MemoryTestCase<ClassTransCustomGeo> = {
  name: 'russia using class-transformer',
  fileName: 'russia.json',
  encodeBlock: (obj: ClassTransCustomGeo) => {
    return CustomGeoTransformer.classStringify(obj);
  },
  decodeBlock: (jsonString: string): ClassTransCustomGeo => {
    return CustomGeoTransformer.classParse(jsonString);
  }
};