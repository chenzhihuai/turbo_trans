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
 * @brief Options for the `stringify` functions provided by NAPI.
 */
export namespace StringifyOption {
  /**
   * Writes JSON content with 4-space indentation for formatting.
   */
  export const PRETTY = 1 << 0;

  /**
   * Converts Unicode characters to `uXXXX` format, ensuring output contains only ASCII characters.
   */
  export const ESCAPE_UNICODE = 1 << 1;

  /**
   * Escapes forward slashes (`/`) as `\/`.
   */
  export const ESCAPE_SLASHES = 1 << 2;

  /**
   * Represents `infinity` and `NaN` values as `Infinity` and `NaN` (non-standard).
   * Enabled by default.
   */
  export const ALLOW_INF_AND_NAN = 1 << 3;

  /**
   * Converts `infinity` and `NaN` values to `null`.
   */
  export const INF_AND_NAN_AS_NULL = 1 << 4;

  /**
   * Allows invalid Unicode characters in encoded string values (non-standard format).
   * Invalid characters in string values will be copied byte by byte.
   */
  export const ALLOW_INVALID_UNICODE = 1 << 5;

  /**
   * Writes JSON data with 2-space indentation.
   */
  export const PRETTY_TWO_SPACES = 1 << 6;

  /**
   * Adds a newline character (`\n`) at the end of the JSON string.
   */
  export const NEWLINE_AT_END = 1 << 7;
}