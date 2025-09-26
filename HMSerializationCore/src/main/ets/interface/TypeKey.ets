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
 * todo by 叶宁 补充该文件的注释
 */
export type TypeKey<T> = SingleTypeKey<T> | UnionTypeKey<T>;

export type SingleTypeKey<T> = FixedTypeKey<T> | GenericClassKey<T>;

export type FixedTypeKey<T> = PrimitiveKey<T> | ClassKey<T>;

export type PrimitiveKey<T> = 'undefined' | 'null' | 'boolean' | 'number' | 'string' | 'bigint';

export type ClassKey<T> = Function | 'Array' | 'Set' | 'Map' | 'Record' |
'collections.Array' | 'collections.Set' | 'collections.Map';

export interface GenericClassKey<T> {
  classKey: ClassKey<T>;
  genericTypes: readonly TypeKey<ESObject>[];
}

export type UnionTypeKey<T> = SingleTypeKey<T>[];

export namespace BuiltInTypeKey {

  export const UNDEFINED = 'undefined';

  export const NULL = 'null';

  export const BOOLEAN = 'boolean';

  export const NUMBER = 'number';

  export const STRING = 'string';

  export const BIGINT = 'bigint';

  export const ARRAY = 'Array';

  export const SET = 'Set';

  export const MAP = 'Map';

  export const RECORD = 'Record';

  export const COLLECTIONS_ARRAY = 'collections.Array';

  export const COLLECTIONS_SET = 'collections.Set';

  export const COLLECTIONS_MAP = 'collections.Map';
}