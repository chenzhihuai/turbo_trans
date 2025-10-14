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
import { beforeAll, beforeEach, describe, expect, it } from '@ohos/hypium';
import { ITurboTransLog, TurboTransLogger, TurboTransLoggerLevel } from '@hadss/turbo-trans-core';

class SpyLog implements ITurboTransLog {
  debugMessage: [string, ...(string | number)[]] | undefined;
  infoMessage: [string, ...(string | number)[]] | undefined;
  warnMessage: [string, ...(string | number)[]] | undefined;
  errorMessage: [string, ...(string | number)[]] | undefined;

  debug(format: string, ...args: (string | number)[]): void {
    this.debugMessage = [format, ...args];
  }

  info(format: string, ...args: (string | number)[]): void {
    this.infoMessage = [format, ...args];
  }

  warn(format: string, ...args: (string | number)[]): void {
    this.warnMessage = [format, ...args];
  }

  error(format: string, ...args: (string | number)[]): void {
    this.errorMessage = [format, ...args];
  }

  clear(): void {
    this.debugMessage = undefined;
    this.infoMessage = undefined;
    this.warnMessage = undefined;
    this.errorMessage = undefined;
  }
}

export default function CustomLogTest() {
  describe('CustomLogTest', () => {

    const spyLog = new SpyLog();

    beforeAll(() => {
      TurboTransLogger.setCustomLog(spyLog);
    });

    beforeEach(() => {
      spyLog.clear();
      TurboTransLogger.setMinLogLevel(TurboTransLoggerLevel.DEBUG);
    });

    it('placeholder', 0, () => {
      expect().not().assertFail();
    });

    it('logDebug_checkSpyLog', 0, () => {
      TurboTransLogger.debug('format1');
      expect(spyLog.debugMessage!.length).assertEqual(1);
      expect(spyLog.debugMessage![0]).assertEqual('[TurboTrans DEBUG]format1');
      expect(spyLog.infoMessage).assertEqual(undefined);
      expect(spyLog.warnMessage).assertEqual(undefined);
      expect(spyLog.errorMessage).assertEqual(undefined);
    });

    it('logInfo_checkSpyLog', 0, () => {
      TurboTransLogger.info('format2', 'arg1', 'arg2', 'arg3');
      expect(spyLog.debugMessage).assertEqual(undefined);
      expect(spyLog.infoMessage!.length).assertEqual(4);
      expect(spyLog.infoMessage![0]).assertEqual('[TurboTrans INFO]format2');
      expect(spyLog.infoMessage![1]).assertEqual('arg1');
      expect(spyLog.infoMessage![2]).assertEqual('arg2');
      expect(spyLog.infoMessage![3]).assertEqual('arg3');
      expect(spyLog.warnMessage).assertEqual(undefined);
      expect(spyLog.errorMessage).assertEqual(undefined);
    });

    it('logWarn_checkSpyLog', 0, () => {
      TurboTransLogger.warn('format3', 1, 2, 3);
      expect(spyLog.debugMessage).assertEqual(undefined);
      expect(spyLog.infoMessage).assertEqual(undefined);
      expect(spyLog.warnMessage!.length).assertEqual(4);
      expect(spyLog.warnMessage![0]).assertEqual('[TurboTrans WARN]format3');
      expect(spyLog.warnMessage![1]).assertEqual(1);
      expect(spyLog.warnMessage![2]).assertEqual(2);
      expect(spyLog.warnMessage![3]).assertEqual(3);
      expect(spyLog.errorMessage).assertEqual(undefined);
    });

    it('logError_checkSpyLog', 0, () => {
      TurboTransLogger.error('format4', 'arg1', 2, 'arg3', 4);
      expect(spyLog.debugMessage).assertEqual(undefined);
      expect(spyLog.infoMessage).assertEqual(undefined);
      expect(spyLog.warnMessage).assertEqual(undefined);
      expect(spyLog.errorMessage!.length).assertEqual(5);
      expect(spyLog.errorMessage![0]).assertEqual('[TurboTrans ERROR]format4');
      expect(spyLog.errorMessage![1]).assertEqual('arg1');
      expect(spyLog.errorMessage![2]).assertEqual(2);
      expect(spyLog.errorMessage![3]).assertEqual('arg3');
      expect(spyLog.errorMessage![4]).assertEqual(4);
    });

    it('logDebugDeferred_checkSpyLog', 0, () => {
      TurboTransLogger.debugDeferred(() => ['format1']);
      expect(spyLog.debugMessage!.length).assertEqual(1);
      expect(spyLog.debugMessage![0]).assertEqual('[TurboTrans DEBUG]format1');
      expect(spyLog.infoMessage).assertEqual(undefined);
      expect(spyLog.warnMessage).assertEqual(undefined);
      expect(spyLog.errorMessage).assertEqual(undefined);
    });

    it('logInfoDeferred_checkSpyLog', 0, () => {
      TurboTransLogger.infoDeferred(() => ['format2', 'arg1', 'arg2', 'arg3']);
      expect(spyLog.debugMessage).assertEqual(undefined);
      expect(spyLog.infoMessage!.length).assertEqual(4);
      expect(spyLog.infoMessage![0]).assertEqual('[TurboTrans INFO]format2');
      expect(spyLog.infoMessage![1]).assertEqual('arg1');
      expect(spyLog.infoMessage![2]).assertEqual('arg2');
      expect(spyLog.infoMessage![3]).assertEqual('arg3');
      expect(spyLog.warnMessage).assertEqual(undefined);
      expect(spyLog.errorMessage).assertEqual(undefined);
    });

    it('logWarnDeferred_checkSpyLog', 0, () => {
      TurboTransLogger.warnDeferred(() => ['format3', 1, 2, 3]);
      expect(spyLog.debugMessage).assertEqual(undefined);
      expect(spyLog.infoMessage).assertEqual(undefined);
      expect(spyLog.warnMessage!.length).assertEqual(4);
      expect(spyLog.warnMessage![0]).assertEqual('[TurboTrans WARN]format3');
      expect(spyLog.warnMessage![1]).assertEqual(1);
      expect(spyLog.warnMessage![2]).assertEqual(2);
      expect(spyLog.warnMessage![3]).assertEqual(3);
      expect(spyLog.errorMessage).assertEqual(undefined);
    });

    it('logErrorDeferred_checkSpyLog', 0, () => {
      TurboTransLogger.errorDeferred(() => ['format4', 'arg1', 2, 'arg3', 4]);
      expect(spyLog.debugMessage).assertEqual(undefined);
      expect(spyLog.infoMessage).assertEqual(undefined);
      expect(spyLog.warnMessage).assertEqual(undefined);
      expect(spyLog.errorMessage!.length).assertEqual(5);
      expect(spyLog.errorMessage![0]).assertEqual('[TurboTrans ERROR]format4');
      expect(spyLog.errorMessage![1]).assertEqual('arg1');
      expect(spyLog.errorMessage![2]).assertEqual(2);
      expect(spyLog.errorMessage![3]).assertEqual('arg3');
      expect(spyLog.errorMessage![4]).assertEqual(4);
    });

    it('logInternalError_checkSpyLog', 0, () => {
      const errorMessage = 'Some error message.';
      const error = new Error(errorMessage);
      TurboTransLogger.internalError(error);
      expect(spyLog.debugMessage).assertEqual(undefined);
      expect(spyLog.infoMessage).assertEqual(undefined);
      expect(spyLog.warnMessage).assertEqual(undefined);
      expect(spyLog.errorMessage!.length).assertEqual(2);
      expect(spyLog.errorMessage![0]).assertEqual('[TurboTrans ERROR]INTERNAL_ERROR 1000 Internal error: %{public}s.');
      expect(spyLog.errorMessage![1]).assertContain(errorMessage);
    });

  });
}