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
export type TypeKey<T extends object> = SingleTypeKey<T> | UnionTypeKey<T>;

export type SingleTypeKey<T extends object> = ClassKey<T> | GenericClassKey<T>;

export type ClassKey<T extends object> = Function; // todo by 叶宁 看看有没有更具体一点的类型可以使用

export interface GenericClassKey<T extends object> {
  classKey: ClassKey<T>;
  genericTypes: TypeKey<object>[];
}

export type UnionTypeKey<T extends object> = SingleTypeKey<T>[];