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
 * @brief Represents a key that identifies a type in the serialization system.
 *
 * This type can represent either a single type or a union of types.
 * @param { T } - The type identified by this key.
 */
export type TypeKey<T> = SingleTypeKey<T> | UnionTypeKey<T>;

/**
 * @brief Represents a key that identifies a single type (not a union).
 *
 * Can be either a fixed type (non-generic) or a generic class type with generic parameters.
 * @param { T } - The single type identified by this key.
 */
export type SingleTypeKey<T> = FixedTypeKey<T> | GenericClassKey<T>;

/**
 * @brief Represents a key for a fixed (non-generic) type.
 *
 * Combines primitive types and non-generic class types.
 * @param { T } - The fixed type identified by this key.
 */
export type FixedTypeKey<T> = PrimitiveKey<T> | ClassKey<T>;

/**
 * @brief Represents a key for primitive types.
 */
export type PrimitiveKey<T> =
  'undefined' |
  'null' |
  'boolean' |
  'number' |
  'string' |
  'bigint';

/**
 * @brief Represents a key for class/structured types.
 *
 * Includes built-in classes, collection types, and other structured types.
 * Can be either a constructor function (for custom classes) or a string identifier 
 * (for built-in types).
 */
export type ClassKey<T> =
  Function |
  'Array' |
  'Tuple' |
  'Set' |
  'Map' |
  'Record' |
  'collections.Array' |
  'collections.Set' |
  'collections.Map' |
  'Decimal' |
  'Date' |
  'ArrayList' |
  'HashMap' |
  'HashSet' |
  'List';

/**
 * @brief Represents a key for generic class types, including their generic parameters types.
 * @param { T } - The generic type identified by this key.
 */
export interface GenericClassKey<T> {
  /**
   * The base class key for the generic type.
   */
  classKey: ClassKey<T>;

  /**
   * The type keys for the generic parameters.
   */
  genericTypes: readonly TypeKey<ESObject>[];
}

/**
 * @brief Represents a key for union types, composed of multiple single type keys.
 *
 * A union type key is an array of the individual type keys that make up the union.
 * @param { T } - The union type identified by this key.
 */
export type UnionTypeKey<T> = SingleTypeKey<T>[];

/**
 * @brief Contains constant type keys for built-in types.
 *
 * Provides standardized identifiers for commonly used types in the serialization system.
 */
export namespace BuiltInTypeKey {

  /**
   * Type key for the `undefined` type.
   */
  export const UNDEFINED = 'undefined';

  /**
   * Type key for the `null` type.
   */
  export const NULL = 'null';

  /**
   * Type key for the `boolean` type.
   */
  export const BOOLEAN = 'boolean';

  /**
   * Type key for the `number` type.
   */
  export const NUMBER = 'number';

  /**
   * Type key for the string primitive type.
   */
  export const STRING = 'string';

  /**
   * Type key for the `bigint` type.
   */
  export const BIGINT = 'bigint';

  /**
   * Type key for the built-in `Array` type.
   */
  export const ARRAY = 'Array';

  /**
   * Type key for `tuple` types.
   */
  export const TUPLE = 'Tuple';

  /**
   * Type key for the built-in `Set` type.
   */
  export const SET = 'Set';

  /**
   * Type key for the built-in `Map` type.
   */
  export const MAP = 'Map';

  /**
   * Type key for `Record` types.
   */
  export const RECORD = 'Record';

  /**
   * Type key for the `collections.Array` type.
   */
  export const COLLECTIONS_ARRAY = 'collections.Array';

  /**
   * Type key for the `collections.Set` type.
   */
  export const COLLECTIONS_SET = 'collections.Set';

  /**
   * Type key for the `collections.Map` type.
   */
  export const COLLECTIONS_MAP = 'collections.Map';

  /**
   * Type key for the @kit.ArkTS.Decimal type.
   */
  export const DECIMAL = 'Decimal';

  /**
   * Type key for the `Date` type.
   */
  export const DATE = 'Date';

  /**
   * Type key for the @kit.ArkTS.ArrayList type.
   */
  export const ARRAY_LIST = 'ArrayList';

  /**
   * Type key for the @kit.ArkTS.HashMap type.
   */
  export const HASH_MAP = 'HashMap';

  /**
   * Type key for the @kit.ArkTS.HashSet type.
   */
  export const HASH_SET = 'HashSet';

  /**
   * Type key for the @kit.ArkTS.List type.
   */
  export const LIST = 'List';

}
