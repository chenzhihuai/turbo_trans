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
import { BuiltInTypeKey, ClassKey, TypeKey } from '../interface/TypeKey';
import { ArrayList, collections, Decimal, HashMap, HashSet, List } from '@kit.ArkTS';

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
   * Check if a value is an object.
   * @param value The value.
   * @returns true if the value is an object, false otherwise.
   */
  export function isObject(value: ESObject): boolean {
    return value !== null && typeof value === 'object';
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
    if (typeKey.genericTypes.length === 0) {
      return getDisplayName<T>(typeKey.classKey);
    }
    return `${getDisplayName<T>(typeKey.classKey)}<${typeKey.genericTypes.map(getDisplayName).join(', ')}>`;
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

  /**
   * Check if a type key is a primitive type key.
   * @param typeKey The type key.
   * @returns true if the type key is a primitive type key, false otherwise.
   */
  export function isPrimitiveType(typeKey: TypeKey<ESObject>): boolean {
    return typeKey === BuiltInTypeKey.UNDEFINED ||
      typeKey === BuiltInTypeKey.NULL ||
      typeKey === BuiltInTypeKey.BOOLEAN ||
      typeKey === BuiltInTypeKey.NUMBER ||
      typeKey === BuiltInTypeKey.STRING ||
      typeKey === BuiltInTypeKey.BIGINT;
  }

  /**
   * Check if a type key is a class key.
   * @param typeKey The type key.
   * @returns true if the type key is a class key, false otherwise.
   */
  export function isClassKey(typeKey: TypeKey<ESObject>): boolean {
    return typeof typeKey === 'function' ||
      typeKey === BuiltInTypeKey.ARRAY ||
      typeKey === BuiltInTypeKey.TUPLE ||
      typeKey === BuiltInTypeKey.SET ||
      typeKey === BuiltInTypeKey.MAP ||
      typeKey === BuiltInTypeKey.RECORD ||
      typeKey === BuiltInTypeKey.COLLECTIONS_ARRAY ||
      typeKey === BuiltInTypeKey.COLLECTIONS_SET ||
      typeKey === BuiltInTypeKey.COLLECTIONS_MAP ||
      typeKey === BuiltInTypeKey.DECIMAL ||
      typeKey === BuiltInTypeKey.DATE ||
      typeKey === BuiltInTypeKey.ARRAY_LIST ||
      typeKey === BuiltInTypeKey.HASH_MAP ||
      typeKey === BuiltInTypeKey.HASH_SET ||
      typeKey === BuiltInTypeKey.LIST;
  }

  /**
   * Get the class key of an object value.
   * @param value The object value.
   * @returns The class key of the object value.
   */
  export function getClassKey<T>(value: object): ClassKey<T> {
    const valueConstructor: Function = value.constructor;
    switch (valueConstructor) {
      case Array:
        return BuiltInTypeKey.ARRAY;
      case Set:
        return BuiltInTypeKey.SET;
      case Map:
        return BuiltInTypeKey.MAP;
      case collections.Array:
        return BuiltInTypeKey.COLLECTIONS_ARRAY;
      case collections.Set:
        return BuiltInTypeKey.COLLECTIONS_SET;
      case collections.Map:
        return BuiltInTypeKey.COLLECTIONS_MAP;
      case Decimal:
        return BuiltInTypeKey.DECIMAL;
      case Date:
        return BuiltInTypeKey.DATE;
      case ArrayList:
        return BuiltInTypeKey.ARRAY_LIST;
      case HashMap:
        return BuiltInTypeKey.HASH_MAP;
      case HashSet:
        return BuiltInTypeKey.HASH_SET;
      case List:
        return BuiltInTypeKey.LIST;
      default:
        return valueConstructor;
    }
  }

}