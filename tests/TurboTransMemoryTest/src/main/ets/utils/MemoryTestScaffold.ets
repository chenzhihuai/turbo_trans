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
import { loadSharedRawFileToString } from 'performancetestsharedstuff';

export interface MemoryTestCase<T> {
  name: string,
  beforeTest?: () => void,
  fileName: string,
  encodeBlock: (obj: T) => string,
  encodeRounds?: number,
  decodeBlock: (jsonString: string) => T,
  decodeRounds?: number,
  afterTest?: () => void
}

export function prepareEncodeTest<T>(context: Context, testCase: MemoryTestCase<T>): T {
  const jsonString = loadSharedRawFileToString(context, testCase.fileName);
  return testCase.decodeBlock(jsonString);
}

export function encodeTest<T>(testCase: MemoryTestCase<T>, decodedObject: T): void {
  const rounds = testCase.encodeRounds ?? 5;
  for (let i = 0; i < rounds; i++) {
    testCase.encodeBlock(decodedObject);
  }
}

export function decodeTest<T>(context: Context, testCase: MemoryTestCase<T>): void {
  const jsonString = loadSharedRawFileToString(context, testCase.fileName);
  const rounds = testCase.decodeRounds ?? 5;
  for (let i = 0; i < rounds; i++) {
    testCase.decodeBlock(jsonString);
  }
}