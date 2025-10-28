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
import { MultiThreadValidStateV2Model } from './MultiThreadStateV2Model';

/**
 * @brief A @ObservedV2 class for multi-thread serialization that depends on a cross-file @ObservedV2 class.
 *
 * This class references `MultiThreadValidStateV2Model` (a @ObservedV2 class from another file) as a property type.
 * It demonstrates valid cross-file dependency of @ObservedV2 classes in multi-thread scenarios,
 * avoiding the same-file sequential definition issue that causes child thread initialization failures.
 */
@ObservedV2
@Serializable({ generateSendable: true })
export class CrossFileMultiThreadStateV2Model {
  public name: string;
  public age: number;
  public friend: MultiThreadValidStateV2Model;

  constructor(name: string, age: number, friend: MultiThreadValidStateV2Model) {
    this.name = name;
    this.age = age;
    this.friend = friend;
  }
}