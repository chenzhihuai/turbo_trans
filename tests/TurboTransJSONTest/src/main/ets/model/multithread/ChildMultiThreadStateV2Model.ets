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
 * @brief A subclass of `MultiThreadValidStateV2Model`
 * for demonstrating polymorphic serialization in multi-thread scenarios.
 */
@ObservedV2
@Serializable({ generateSendable: true })
export class ChildMultiThreadStateV2Model extends MultiThreadValidStateV2Model {
  public money: bigint;

  constructor(name: string, age: number, money: bigint) {
    super(name, age);
    this.money = money;
  }
}