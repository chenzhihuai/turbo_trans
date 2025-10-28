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
import { Serializable } from '@hadss/turbo-trans-core';

/**
 * @brief A valid @ObservedV2 class for multi-thread serialization demonstration.
 *
 * This class is annotated with both @ObservedV2 and @Serializable(),
 * and works correctly in multi-thread scenarios (e.g., child threads can initialize and serialize/deserialize it).
 */
@ObservedV2
@Serializable({ generateSendable: true })
export class MultiThreadValidStateV2Model {
  public name: string;
  public age: number;

  constructor(name: string, age: number) {
    this.name = name;
    this.age = age;
  }
}

/**
 * @brief An invalid @ObservedV2 class for multi-thread serialization demonstration.
 *
 * This class is annotated with @ObservedV2 and @Serializable(),
 * but is defined immediately after another @ObservedV2 class in the same file.
 * This placement causes a multi-thread initialization issue: the class will fail to initialize in child threads,
 * leading to missing serialization entries or instantiation errors.
 */
@ObservedV2
@Serializable({ generateSendable: true })
export class MultiThreadInvalidStateV2Model {
  public name: string;
  public age: number;

  constructor(name: string, age: number) {
    this.name = name;
    this.age = age;
  }
}