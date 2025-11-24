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
   * @deprecated This method may be too expensive to be used in performance-sensitive scenarios, use with caution.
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

  /**
   * Performs a shallow copy of an object's own enumerable properties with string keys.
   *
   * Key differences from Object.assign():
   * 1. Does NOT copy properties with Symbol keys (only handles string keys).
   * 2. Behavior is otherwise similar for string-keyed enumerable own properties.
   *
   * @param source - The source object to copy properties from.
   * @param target - Optional target object to copy properties into (defaults to a new object).
   * @returns The target object with copied properties.
   */
  export function shallowCopy(source: object, target: object = new Object()): object {
    const sourceEntries: readonly [string, ESObject][] = Object.entries(source);
    const length = sourceEntries.length;
    // Explicitly typed loop to avoid any type.
    for (let i = 0; i < length; i++) {
      const entry: readonly [string, ESObject] = sourceEntries[i];
      const key: string = entry[0];
      const value: ESObject = entry[1];
      target[key] = value;
    }
    return target;
  }

  /**
   * Retrieves a property from an object by its key and returns it with the specified type.
   *
   * @param { object } obj - The object to retrieve the property from.
   * @param { string } key - The key of the property to retrieve.
   * @returns { T } The value of the specified property, cast to type T.
   */
  export function getProp<T>(obj: object, key: string): T {
    return obj[key] as T;
  }

  /**
   * Set a property to an object by its key.
   *
   * @param { object } obj - The object to set the property to.
   * @param { string } key - The key of the property to set.
   * @param { T } value - The value of the property to set.
   */
  export function setProp<T>(obj: object, key: string, value: T): void {
    obj[key] = value;
  }

}

