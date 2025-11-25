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

/**
 * @brief Decoding big json file result.
 */
export type BigJsonFileDecodingResult = BigJsonFileDecodingSuccess | BigJsonFileDecodingFailure;

/**
 * @brief Decoding big json file success.
 */
export interface BigJsonFileDecodingSuccess {
  /**
   * Decoding Success.
   */
  type: 'success',

  /**
   * Time cost in milliseconds.
   */
  milliTimeCost: number,

  /**
   * Result content.
   */
  resultContent: string,

  /**
   * Log content.
   */
  logContent: string
}

/**
 * @brief Decoding big json file failure.
 */
export interface BigJsonFileDecodingFailure {
  /**
   * Decoding failure.
   */
  type: 'failure',

  /**
   * Result content.
   */
  resultContent: string,

  /**
   * Log content.
   */
  logContent: string
}