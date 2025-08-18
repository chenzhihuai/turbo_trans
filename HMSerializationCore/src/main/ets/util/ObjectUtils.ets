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
 * @brief Provides utility function for object(not to be confused with the object type).
 */
export namespace ObjectUtils {
  /**
   * Deeply compare two value.
   * @param lh The left hand value.
   * @param rh The right hand value.
   * @returns true if two value are equal, false otherwise.
   */
  export function deepEquals(lh: ESObject, rh: ESObject): boolean {
    if (lh === rh) {
      return true;
    }
    if (!isObject(lh) || !isObject(rh)) {
      return false;
    }
    const lhKeys = Object.keys(lh);
    const rhKeys = Object.keys(rh);
    if (lhKeys.length !== rhKeys.length) {
      return false;
    }
    for (const key of lhKeys) {
      if (!rhKeys.includes(key) || !deepEquals(lh[key], rh[key])) {
        return false;
      }
    }
    return true;
  }

  /**
   * Verify if value is an object.
   * @param value to be verified.
   * @returns true if value is an object, false otherwise.
   */
  export function isObject(value: ESObject): boolean {
    return typeof value === 'object' && value !== null;
  }
}

