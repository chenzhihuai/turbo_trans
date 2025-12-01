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
import { PerfMetric, PerfTest, PerfTestStrategy } from '@kit.TestKit';

/**
 * 普通性能测试，包括预热和正式测试阶段
 * @param fn
 * @param rounds
 * @returns
 */
export async function measureBatch(fn: () => void, rounds: number): Promise<number> {
  let warmUpRound = 5;
  if (rounds < warmUpRound) {
    warmUpRound = rounds;
  }

  // 预热阶段
  for (let i = 0; i < warmUpRound; i++) {
    try {
      fn();
    } catch (error) {
      throw new Error(`数据转换失败: ${error.stack}`);
    }
  }

  let metrics: Array<PerfMetric> = [PerfMetric.DURATION];

  let actionCode = async (finish: Callback<boolean>) => {
    // 正式测试阶段
    for (let i = 0; i < rounds; i++) {
      try {
        fn();
      } catch (error) {
        throw new Error(`数据转换失败: ${error.stack}`);
      }
    }
    finish(true);
  };

  let perfTestStrategy: PerfTestStrategy = {
    metrics: metrics,
    actionCode: actionCode,
    iterations: 1,
  };

  let perfTest: PerfTest = PerfTest.create(perfTestStrategy);

  await perfTest.run();

  return perfTest.getMeasureResult(PerfMetric.DURATION).average / rounds;
}

/**
 * 大文件性能测试，只包含正式测试阶段
 * @param fn
 * @returns
 */
export async function measureBigFile(fn: () => void): Promise<number> {
  let metrics: Array<PerfMetric> = [PerfMetric.DURATION];

  let actionCode = async (finish: Callback<boolean>) => {
    try {
      fn();
    } catch (error) {
      throw new Error(`数据转换失败: ${error.stack}`);
    }
    finish(true);
  };

  let perfTestStrategy: PerfTestStrategy = {
    metrics: metrics,
    actionCode: actionCode,
    iterations: 1,
  };

  let perfTest: PerfTest = PerfTest.create(perfTestStrategy);

  await perfTest.run();

  return perfTest.getMeasureResult(PerfMetric.DURATION).average;
}

/**
 * 内存占用测试
 * @param fn
 * @returns
 */
export async function measureMem(fn: () => void): Promise<number> {
  let metrics: Array<PerfMetric> = [PerfMetric.MEMORY_PSS];

  let actionCode = async (finish: Callback<boolean>) => {
    try {
      fn();
    } catch (error) {
      throw new Error(`数据转换失败: ${error.stack}`);
    }
    finish(true);
  };

  let perfTestStrategy: PerfTestStrategy = {
    metrics: metrics,
    actionCode: actionCode,
  };

  let perfTest: PerfTest = PerfTest.create(perfTestStrategy);

  await perfTest.run();

  return perfTest.getMeasureResult(PerfMetric.MEMORY_PSS).average;
}