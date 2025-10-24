/*
 * Copyright (c) 2024 Huawei Device Co., Ltd.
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

import { hilog, hiTraceMeter } from '@kit.PerformanceAnalysisKit';
import { DEFINED_ERROR, TurboTransError } from './TurboTransError';
import { deviceInfo } from '@kit.BasicServicesKit';

/**
 * TurboTrans logger level.
 */
export enum TurboTransLoggerLevel {
  /**
   * Debug level.
   */
  DEBUG = 'DEBUG',
  /**
   * Info level.
   */
  INFO = 'INFO',
  /**
   * Warning level.
   */
  WARN = 'WARN',
  /**
   * Error level.
   */
  ERROR = 'ERROR'
}

/**
 * @brief Custom log interface.
 */
export interface ITurboTransLog {
  /**
   * Log a debug level message.
   * @param format Log format.
   * @param args Log arguments.
   */
  debug(format: string, ...args: (string | number)[]): void;

  /**
   * Log an info level message.
   * @param format Log format.
   * @param args Log arguments.
   */
  info(format: string, ...args: (string | number)[]): void;

  /**
   * Log an warning level message.
   * @param format Log format.
   * @param args Log arguments.
   */
  warn(format: string, ...args: (string | number)[]): void;

  /**
   * Log an error level message.
   * @param format Log format.
   * @param args Log arguments.
   */
  error(format: string, ...args: (string | number)[]): void;
}

/**
 * @brief TurboTrans logger entry.
 */
export class TurboTransLogger {
  /**
   * Test flag: let `hilog.isLoggable` method always return true.
   */
  public static readonly TEST_FLAG_LET_HILOG_IS_LOGGABLE_ALWAYS_RETURN_TRUE = 1;
  private static readonly DOMAIN = 0xFEBB;
  private static readonly TAG = 'TurboTrans Logger';
  private static readonly DEFAULT_MIN_LEVEL = TurboTransLoggerLevel.INFO;
  private static readonly LEVEL_HEIGHTS: ReadonlyMap<TurboTransLoggerLevel, number> =
    new Map<TurboTransLoggerLevel, number>([
      [TurboTransLoggerLevel.DEBUG, 0],
      [TurboTransLoggerLevel.INFO, 1],
      [TurboTransLoggerLevel.WARN, 3],
      [TurboTransLoggerLevel.ERROR, 4],
    ]);
  private static minLevel: TurboTransLoggerLevel;
  private static minLevelHeight: number;
  private static customLog?: ITurboTransLog;
  private static testFlag = 0;
  static {
    TurboTransLogger.setMinLogLevel(TurboTransLogger.DEFAULT_MIN_LEVEL);
  }

  private constructor() {

  }

  /**
   * Add test flag to the logger (for test use only).
   */
  public static addTestFlag(flag: number): void {
    TurboTransLogger.testFlag |= flag;
  }

  /**
   * Remove test flag from the logger (for test use only).
   */
  public static removeTestFlag(flag: number): void {
    TurboTransLogger.testFlag &= ~flag;
  }

  /**
   * Sets the minimum log level for the logger.
   * Only log messages with a level greater than or equal to the specified level will be displayed.
   * (e.g., if set to `INFO`, only `INFO`, `WARN`, and `ERROR` logs will be shown).
   * @param level - The minimum log level.
   */
  public static setMinLogLevel(level: TurboTransLoggerLevel): void {
    TurboTransLogger.minLevel = level;
    TurboTransLogger.minLevelHeight = TurboTransLogger.LEVEL_HEIGHTS.get(level)!;
  }

  /**
   * Reset minimum log level for the logger (for test use only).
   * The default minimum log level is {@link DEFAULT_MIN_LEVEL}.
   */
  public static resetMinLogLevelInternal(): void {
    TurboTransLogger.setMinLogLevel(TurboTransLogger.DEFAULT_MIN_LEVEL);
  }

  /**
   * Determines if a log message with the specified level will be displayed,
   * based on the current minimum log level setting.
   * @param level Log level of the message to check.
   * @returns `true` if the message will be displayed, `false` otherwise.
   */
  public static isLoggable(level: TurboTransLoggerLevel): boolean {
    if (!TurboTransLogger.isHilogLoggable(level)) {
      return false;
    }
    const levelHeight = TurboTransLogger.LEVEL_HEIGHTS.get(level)!;
    return levelHeight >= TurboTransLogger.minLevelHeight;
  }

  private static isHilogLoggable(level: TurboTransLoggerLevel): boolean {
    const flag = TurboTransLogger.TEST_FLAG_LET_HILOG_IS_LOGGABLE_ALWAYS_RETURN_TRUE;
    if ((TurboTransLogger.testFlag & flag) === flag) {
      return true;
    }
    return hilog.isLoggable(TurboTransLogger.DOMAIN, TurboTransLogger.TAG, hilog.LogLevel[level]);
  }

  /**
   * Sets custom log.
   * @param log Custom log.
   */
  public static setCustomLog(log: ITurboTransLog): void {
    TurboTransLogger.customLog = log;
  }

  /**
   * Log a debug level message (with {@link isLoggable} check).
   * @param format Log format.
   * @param args Log arguments.
   */
  public static debug(format: string, ...args: (string | number)[]): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.DEBUG)) {
      return;
    }
    const publicFormat = TurboTransLogger.toPublicFormat(format, TurboTransLoggerLevel.DEBUG);
    TurboTransLogger.customLog?.debug(publicFormat, ...args);
    hilog.debug(TurboTransLogger.DOMAIN, TurboTransLogger.TAG, publicFormat, ...args);
  }

  private static toPublicFormat(format: string, level: TurboTransLoggerLevel): string {
    return `[TurboTrans ${level}]${format.replaceAll('%s', '%{public}s')
      .replaceAll('%d', '%{public}d')
      .replaceAll('%i', '%{public}i')}`;
  }

  /**
   * Logs a debug level message with deferred evaluation of the log content.
   * Similar to {@link debug}, but only executes the provider function after confirming the message is loggable
   * (via {@link isLoggable} check), which is useful for expensive log content generation.
   * @param provider - A function that returns the log format string and arguments (only called if loggable).
   */
  public static debugDeferred(provider: () => [format: string, ...args: (string | number)[]]): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.DEBUG)) {
      return;
    }
    const inputParams = provider();
    const format = inputParams[0];
    const args = inputParams.slice(1);
    const publicFormat = TurboTransLogger.toPublicFormat(format, TurboTransLoggerLevel.DEBUG);
    TurboTransLogger.customLog?.debug(publicFormat, ...args);
    hilog.debug(TurboTransLogger.DOMAIN, TurboTransLogger.TAG, publicFormat, ...args);
  }

  /**
   * Log a info level message (with {@link isLoggable} check).
   * @param format Log format.
   * @param args Log arguments.
   */
  public static info(format: string, ...args: (string | number)[]): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.INFO)) {
      return;
    }
    const publicFormat = TurboTransLogger.toPublicFormat(format, TurboTransLoggerLevel.INFO);
    TurboTransLogger.customLog?.info(publicFormat, ...args);
    hilog.info(TurboTransLogger.DOMAIN, TurboTransLogger.TAG, publicFormat, ...args);
  }

  /**
   * Logs a info level message with deferred evaluation of the log content.
   * Similar to {@link info}, but only executes the provider function after confirming the message is loggable
   * (via {@link isLoggable} check), which is useful for expensive log content generation.
   * @param provider - A function that returns the log format string and arguments (only called if loggable).
   */
  public static infoDeferred(provider: () => [format: string, ...args: (string | number)[]]): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.INFO)) {
      return;
    }
    const inputParams = provider();
    const format = inputParams[0];
    const args = inputParams.slice(1);
    const publicFormat = TurboTransLogger.toPublicFormat(format, TurboTransLoggerLevel.INFO);
    TurboTransLogger.customLog?.info(publicFormat, ...args);
    hilog.info(TurboTransLogger.DOMAIN, TurboTransLogger.TAG, publicFormat, ...args);
  }

  /**
   * Log a warning level message (with {@link isLoggable} check).
   * @param format Log format.
   * @param args Log arguments.
   */
  public static warn(format: string, ...args: (string | number)[]): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.WARN)) {
      return;
    }
    const publicFormat = TurboTransLogger.toPublicFormat(format, TurboTransLoggerLevel.WARN);
    TurboTransLogger.customLog?.warn(publicFormat, ...args);
    hilog.warn(TurboTransLogger.DOMAIN, TurboTransLogger.TAG, publicFormat, ...args);
  }

  /**
   * Logs a warning level message with deferred evaluation of the log content.
   * Similar to {@link warn}, but only executes the provider function after confirming the message is loggable
   * (via {@link isLoggable} check), which is useful for expensive log content generation.
   * @param provider - A function that returns the log format string and arguments (only called if loggable).
   */
  public static warnDeferred(provider: () => [format: string, ...args: (string | number)[]]): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.WARN)) {
      return;
    }
    const inputParams = provider();
    const format = inputParams[0];
    const args = inputParams.slice(1);
    const publicFormat = TurboTransLogger.toPublicFormat(format, TurboTransLoggerLevel.WARN);
    TurboTransLogger.customLog?.warn(publicFormat, ...args);
    hilog.warn(TurboTransLogger.DOMAIN, TurboTransLogger.TAG, publicFormat, ...args);
  }

  /**
   * Log a error level message (with {@link isLoggable} check).
   * - Special handling: If the format string corresponds to a `TurboTransError` enum member,
   * an additional formatting fix will be applied to ensure proper error message rendering.
   * @param format Log format.
   * @param args Log arguments.
   */
  public static error(format: string, ...args: (string | number)[]): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.ERROR)) {
      return;
    }
    const fixedFormat = TurboTransLogger.fixErrorFormat(format);
    const publicFormat = TurboTransLogger.toPublicFormat(fixedFormat, TurboTransLoggerLevel.ERROR);
    TurboTransLogger.customLog?.error(publicFormat, ...args);
    hilog.error(TurboTransLogger.DOMAIN, TurboTransLogger.TAG, publicFormat, ...args);
  }

  private static fixErrorFormat(format: string): string {
    if (!DEFINED_ERROR.has(format)) {
      return format;
    }
    return `${format} ${DEFINED_ERROR.get(format)!.errorCode} ${DEFINED_ERROR.get(format)!.errorMsg}`;
  }

  /**
   * Logs a error level message with deferred evaluation of the log content.
   * Similar to {@link error}, but only executes the provider function after confirming the message is loggable
   * (via {@link isLoggable} check), which is useful for expensive log content generation.
   * @param provider - A function that returns the log format string and arguments (only called if loggable).
   */
  public static errorDeferred(provider: () => [format: string, ...args: (string | number)[]]): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.ERROR)) {
      return;
    }
    const inputParams = provider();
    const format = inputParams[0];
    const args = inputParams.slice(1);
    const fixedFormat = TurboTransLogger.fixErrorFormat(format);
    const publicFormat = TurboTransLogger.toPublicFormat(fixedFormat, TurboTransLoggerLevel.ERROR);
    TurboTransLogger.customLog?.error(publicFormat, ...args);
    hilog.error(TurboTransLogger.DOMAIN, TurboTransLogger.TAG, publicFormat, ...args);
  }

  /**
   * Logs an error level message associated with the `INTERNAL_ERROR` error enum.
   *
   * This method is used for unified handling of various internal exceptions,
   * automatically attaching error details (message) and stack trace to facilitate debugging.
   *
   * @param { Error } e - The internal error.
   * @see { TurboTransError.INTERNAL_ERROR } - The error enum value associated with this log.
   * @see { error } - The underlying logging method used to record the error.
   */
  public static internalError(e: Error): void {
    TurboTransLogger.error(TurboTransError.INTERNAL_ERROR, `${e.message}\n${e.stack}`);
  }

  /**
   * Starts an asynchronous `hiTraceMeter` trace with version compatibility handling,
   * but only when debug level logging is enabled.
   *
   * This method dynamically chooses the appropriate `hiTraceMeter` API based on the device's SDK version:
   * - Uses `startAsyncTrace` for SDK API version 19 and above.
   * - Falls back to `startTrace` for older versions (SDK API version < 19).
   *
   * No trace will be started if debug level logging is disabled (controlled by `TurboTransLogger.isLoggable`).
   *
   * @param { string } name - Indicates the task name.
   * @param { number } taskId - The unique id used to distinguish the tasks and match with the id in follow finishTrace.
   * @see { isLoggable }
   * @see { hiTraceMeter.startAsyncTrace }
   * @see { hiTraceMeter.startTrace }
   */
  public static startAsyncTraceCompat(name: string, taskId: number): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.DEBUG)) {
      return;
    }
    if (deviceInfo.sdkApiVersion >= 19) {
      hiTraceMeter.startAsyncTrace(hiTraceMeter.HiTraceOutputLevel.COMMERCIAL, name, taskId, '', '');
    } else {
      hiTraceMeter.startTrace(name, taskId);
    }
  }

  /**
   * Finishes an asynchronous `hiTraceMeter` trace with version compatibility handling,
   * but only when debug level logging is enabled.
   *
   * This method dynamically chooses the appropriate `hiTraceMeter` API based on the device's SDK version:
   * - Uses `finishAsyncTrace` for SDK API version 19 and above.
   * - Falls back to `finishTrace` for older versions (SDK API version < 19).
   *
   * Must be called with the same `name` and `taskId` used in the corresponding `startAsyncTraceCompat` call
   * to properly complete the trace.
   * No action is taken if debug level logging is disabled.
   *
   * @param name - Indicates the task name. It must be the same with the {@code name} of startAsyncTraceCompat.
   * @param taskId - The unique id used to distinguish the tasks and must be the same with the
   * {@code taskId} of startAsyncTraceCompat.
   * @see { isLoggable }
   * @see { hiTraceMeter.finishAsyncTrace }
   * @see { hiTraceMeter.finishTrace }
   */
  public static finishAsyncTraceCompat(name: string, taskId: number): void {
    if (!TurboTransLogger.isLoggable(TurboTransLoggerLevel.DEBUG)) {
      return;
    }
    if (deviceInfo.sdkApiVersion >= 19) {
      hiTraceMeter.finishAsyncTrace(hiTraceMeter.HiTraceOutputLevel.COMMERCIAL, name, taskId);
    } else {
      hiTraceMeter.finishTrace(name, taskId);
    }
  }
}