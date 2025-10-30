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
import { collections } from '@kit.ArkTS';
import { Serializable } from '@hadss/turbo-trans-core';

/**
 * @brief A simple data class for demonstrating @SerialName annotation.
 */

@Serializable({generateSendable:true})
@ObservedV2
export class SerializableTestClass {
  @Trace public name: string;
  @Trace public age: number;
  @Trace public sex: string;
  @Trace public arr: Array<number>;

  constructor(name: string, age: number, sex: string, arr: Array<number>) {
    this.name = name;
    this.age = age;
    this.sex = sex;
    this.arr = arr;
  }
}
