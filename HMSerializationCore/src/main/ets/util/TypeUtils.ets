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
import { TypeKey } from '../interface/TypeKey';

/**
 * @brief Utilities namespace for type.
 */
export namespace TypeUtils {

  /**
   * Define JS types.
   */
  export type JsType = 'null' | 'undefined' | 'boolean' | 'number' | 'string' | 'bigint' | 'symbol' |
  'object' | 'function';

  /**
   * Get JS type of the value.
   * Solving problem that the typeof operator returns 'object' for null value.
   * @param value The value.
   * @returns The JS type of value.
   */
  export function getJsTypeCompat(value: ESObject): JsType {
    if (value === null) {
      // notice that typeof null is 'object' in JS.
      return 'null';
    }
    return typeof value;
  }

  /**
   * Get the name of a type key for display.
   * @param typeKey The type key.
   * @returns The name for display.
   */
  export function getDisplayName<T>(typeKey: TypeKey<T>): string {
    if (Array.isArray(typeKey)) {
      return `(${typeKey.map(getDisplayName).join(' | ')})`;
    }
    if (typeof typeKey === 'string') {
      return typeKey;
    }
    if (typeof typeKey === 'function') {
      return typeKey.name;
    }
    return `${typeKey.classKey.name}<${typeKey.genericTypes.map(getDisplayName).join(', ')}>`;
  }

  /**
   * Get the name of a value for display.
   * @param value The value.
   * @returns The name for display.
   */
  export function getDisplayNameOfValue(value: ESObject): string {
    const jsType = getJsTypeCompat(value);
    switch (jsType) {
      case 'undefined':
      case 'null':
      case 'boolean':
      case 'number':
      case 'string':
      case 'bigint':
      case 'symbol':
        return jsType;
      case 'object':
        return value.constructor.name;
      case 'function':
        return jsType;
    }
  }

}