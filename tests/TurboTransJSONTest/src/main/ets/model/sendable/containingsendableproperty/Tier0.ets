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
import { Tier1 } from './Tier1';

/**
 * @brief A set of combo classes demonstrating behavior of @Serializable root class owns multi-layered @Sendable type:
 * - Tier0 IS a generate sendable @Serializable class and owns Tier1.
 * - Tier1 IS a @Sendable class and owns Tier2.
 * - Tier2 IS a @Sendable class.
 */
@Serializable({ generateSendable: true })
export class Tier0 {
  public name: string;
  public tier1: Tier1;

  constructor(name: string, tier1: Tier1) {
    this.name = name;
    this.tier1 = tier1;
  }
}