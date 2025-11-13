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
  CustomGeoTransformer,
  GitHubTransformer,
  HugeTransformer,
  SmallTransformer,
  TwitterTransformer
} from 'performancetestsharedstuff';
import { MemoryTestCase } from '../utils/MemoryTestScaffold';

export const smallUsingOhosUtilJson: MemoryTestCase<ESObject> = {
  name: 'small using ohos.util.json',
  fileName: 'small.json',
  encodeBlock: (obj: ESObject) => {
    return SmallTransformer.stringify(obj);
  },
  decodeBlock: (jsonString: string): ESObject => {
    const decoded: ESObject = SmallTransformer.parse(jsonString);
    return decoded;
  }
};

export const mediumUsingOhosUtilJson: MemoryTestCase<ESObject> = {
  name: 'medium using ohos.util.json',
  fileName: 'github_events.json',
  encodeBlock: (obj: ESObject) => {
    return GitHubTransformer.stringify(obj);
  },
  decodeBlock: (jsonString: string): ESObject => {
    return GitHubTransformer.parse(jsonString);
  }
};

export const largeUsingOhosUtilJson: MemoryTestCase<ESObject> = {
  name: 'large using ohos.util.json',
  fileName: 'twitter.json',
  encodeBlock: (obj: ESObject) => {
    return TwitterTransformer.stringify(obj);
  },
  decodeBlock: (jsonString: string): ESObject => {
    return TwitterTransformer.parse(jsonString);
  }
};

export const hugeUsingOhosUtilJson: MemoryTestCase<ESObject> = {
  name: 'huge using ohos.util.json',
  fileName: 'huge.json',
  encodeBlock: (obj: ESObject) => {
    return HugeTransformer.stringify(obj);
  },
  decodeBlock: (jsonString: string): ESObject => {
    return HugeTransformer.parse(jsonString);
  }
};

export const chinaUsingOhosUtilJson: MemoryTestCase<ESObject> = {
  name: 'china using ohos.util.json',
  fileName: 'china.json',
  encodeBlock: (obj: ESObject) => {
    return CustomGeoTransformer.stringify(obj);
  },
  decodeBlock: (jsonString: string): ESObject => {
    return CustomGeoTransformer.parse(jsonString);
  }
};

export const russiaUsingOhosUtilJson: MemoryTestCase<ESObject> = {
  name: 'russia using ohos.util.json',
  fileName: 'russia.json',
  encodeBlock: (obj: ESObject) => {
    return CustomGeoTransformer.stringify(obj);
  },
  decodeBlock: (jsonString: string): ESObject => {
    return CustomGeoTransformer.parse(jsonString);
  }
};