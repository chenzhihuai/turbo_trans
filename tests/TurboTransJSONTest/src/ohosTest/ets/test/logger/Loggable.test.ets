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
import { beforeEach, describe, expect, it } from '@ohos/hypium';
import { TurboTransLogger, TurboTransLoggerLevel } from '@hadss/turbo-trans-core';

export default function LoggableTest() {
  describe('LoggableTest', () => {
    beforeEach(() => {
      TurboTransLogger.addTestFlag(TurboTransLogger.TEST_FLAG_LET_HILOG_IS_LOGGABLE_ALWAYS_RETURN_TRUE);
    });

    it('placeholder', 0, () => {
      expect().not().assertFail();
    });

    const defaultLevelCases: [TurboTransLoggerLevel, boolean][] = [
      [TurboTransLoggerLevel.DEBUG, false],
      [TurboTransLoggerLevel.INFO, true],
      [TurboTransLoggerLevel.WARN, true],
      [TurboTransLoggerLevel.ERROR, true],
    ];

    defaultLevelCases.forEach(testCase => {
      defaultScaffold(testCase);
    });

    const debugLevelCases: [TurboTransLoggerLevel, boolean][] = [
      [TurboTransLoggerLevel.DEBUG, true],
      [TurboTransLoggerLevel.INFO, true],
      [TurboTransLoggerLevel.WARN, true],
      [TurboTransLoggerLevel.ERROR, true],
    ];

    debugLevelCases.forEach(testCase => {
      scaffold(TurboTransLoggerLevel.DEBUG, testCase);
    });

    const infoLevelCases: [TurboTransLoggerLevel, boolean][] = [
      [TurboTransLoggerLevel.DEBUG, false],
      [TurboTransLoggerLevel.INFO, true],
      [TurboTransLoggerLevel.WARN, true],
      [TurboTransLoggerLevel.ERROR, true],
    ];

    infoLevelCases.forEach(testCase => {
      scaffold(TurboTransLoggerLevel.INFO, testCase);
    });

    const warnLevelCases: [TurboTransLoggerLevel, boolean][] = [
      [TurboTransLoggerLevel.DEBUG, false],
      [TurboTransLoggerLevel.INFO, false],
      [TurboTransLoggerLevel.WARN, true],
      [TurboTransLoggerLevel.ERROR, true],
    ];

    warnLevelCases.forEach(testCase => {
      scaffold(TurboTransLoggerLevel.WARN, testCase);
    });

    const errorLevelCases: [TurboTransLoggerLevel, boolean][] = [
      [TurboTransLoggerLevel.DEBUG, false],
      [TurboTransLoggerLevel.INFO, false],
      [TurboTransLoggerLevel.WARN, false],
      [TurboTransLoggerLevel.ERROR, true],
    ];

    errorLevelCases.forEach(testCase => {
      scaffold(TurboTransLoggerLevel.ERROR, testCase);
    });

  });
}

function defaultScaffold(testCase: [TurboTransLoggerLevel, boolean]): void {
  const logLevel = testCase[0];
  const assertLoggable = testCase[1];
  it(`log\`${logLevel}\`Level_with\`Default\`LoggerLevel_${assertLoggable ? 'is' : 'isNot'}Loggable`, 0, () => {
    TurboTransLogger.resetMinLogLevelInternal();
    const loggable = TurboTransLogger.isLoggable(logLevel);
    expect(loggable).assertEqual(assertLoggable);
  });
}

function scaffold(loggerLevel: TurboTransLoggerLevel, testCase: [TurboTransLoggerLevel, boolean]): void {
  const logLevel = testCase[0];
  const assertLoggable = testCase[1];
  it(`log\`${logLevel}\`Level_with\`${loggerLevel}\`LoggerLevel_${assertLoggable ? 'is' : 'isNot'}Loggable`, 0, () => {
    TurboTransLogger.setMinLogLevel(loggerLevel);
    const loggable = TurboTransLogger.isLoggable(logLevel);
    expect(loggable).assertEqual(assertLoggable);
  });
}