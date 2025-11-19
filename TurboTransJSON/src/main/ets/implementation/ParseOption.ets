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
 * @brief Options for the `parse` functions provided by NAPI.
 */
export namespace ParseOption {
  /**
   * Reads the raw content of input data directly,
   * allowing the reader to modify and use the input data for storing string values.
   * May slightly improve reading speed.
   */
  export const INSITU = 1 << 0;

  /**
   * Stops parsing after completing a full parse operation, regardless of whether subsequent data is invalid.
   */
  export const STOP_WHEN_DONE = 1 << 1;

  /**
   * Allows trailing commas at the end of objects and arrays.
   * Enabled by default.
   */
  export const ALLOW_TRAILING_COMMAS = 1 << 2;

  /**
   * Allows C-style single-line and multi-line comments (non-standard).
   */
  export const ALLOW_COMMENTS = 1 << 3;

  /**
   * Allows non-finite numbers such as NaN, inf, -Infinity (non-standard).
   * Enabled by default.
   */
  export const ALLOW_INF_AND_NAN = 1 << 4;

  /**
   * Reads all numbers as their original string representations.
   */
  export const NUMBER_AS_RAW = 1 << 5;

  /**
   * Allows reading invalid Unicode in parsed strings (non-standard).
   */
  export const ALLOW_INVALID_UNICODE = 1 << 6;

  /**
   * Reads large numeric values as their original string representations.
   * These include integers that cannot be represented by `int64_t` or `uint64_t`,
   * and floating-point numbers that cannot be represented by a valid `double`.
   * Enabled by default.
   */
  export const BIGNUM_AS_RAW = 1 << 7;

  /**
   * Allows non-UTF-8 string byte order marks (BOM) and ignores them before parsing (non-standard).
   */
  export const ALLOW_BOM = 1 << 8;

  /**
   * Allows extended numeric formats (non-standard):
   * - Hexadecimal numbers (e.g., `0x7B`).
   * - Numbers with leading or trailing decimal points (e.g., `.123`, `123.`).
   * - Numbers with leading positive signs (e.g., `+123`).
   */
  export const ALLOW_EXT_NUMBER = 1 << 9;

  /**
   * Allows extended escape sequences in strings (non-standard):
   * - Additional escape characters: `\a`, `\e`, `\v`, `\'`, `\?`, `\0`.
   * - Hexadecimal escapes: `\xNN` (e.g., `\x7B`).
   * - Line continuation: Backslash followed by a newline sequence.
   * - Unsupported escape characters: If a backslash is followed by an unsupported character,
   *   the backslash is removed and the character remains unchanged.
   * - `\1` to `\9` will still throw errors.
   */
  export const ALLOW_EXT_ESCAPE = 1 << 10;

  /**
   * Allows extended whitespace characters (non-standard):
   * - Vertical tab (`\v`) and form feed (`\f`).
   * - Line separator (`\u2028`) and paragraph separator (`\u2029`).
   * - Non-breaking space (`\xA0`).
   * - Byte order mark: `\uFEFF`.
   * - Other Unicode characters in the Zs (Separator, Space) category.
   */
  export const ALLOW_EXT_WHITESPACE = 1 << 11;

  /**
   * Allows strings enclosed in single quotes (non-standard).
   */
  export const ALLOW_SINGLE_QUOTED_STR = 1 << 12;

  /**
   * Allows object keys to be unquoted.
   */
  export const ALLOW_UNQUOTED_KEY = 1 << 13;

  /**
   * Allow JSON5 format, see: <a href="https://json5.org.">https://json5.org.</a>
   *
   * This flag supports all JSON5 features with some additional extensions:
   * Accepts more escape sequences than JSON5 (e.g. \a, \e).
   * Unquoted keys are and not limited to ECMAScript IdentifierName.
   * Allow case-insensitive NaN, Inf and Infinity literals.
   */
  export const READ_JSON5 = ALLOW_TRAILING_COMMAS | ALLOW_COMMENTS | ALLOW_INF_AND_NAN | ALLOW_EXT_NUMBER |
    ALLOW_EXT_ESCAPE | ALLOW_EXT_WHITESPACE | ALLOW_SINGLE_QUOTED_STR | ALLOW_UNQUOTED_KEY;
}