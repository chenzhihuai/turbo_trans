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
import { Required, Serializable } from '@hadss/turbo-trans-core';
import { Person } from './Person';
import { Trophy } from './Trophy';

/**
 * @brief A game champion information.
 */
@Serializable({ deserializationMode: 'strict' })
export class StrictModeChampion {
  /**
   * The winner.
   */
  public winner: Person;
  /**
   * The cash prize for the winner, maybe 0.
   */
  @Required()
  public cashPrize: bigint = 0n;
  /**
   * The trophy for the winner, maybe no trophy.
   */
  public trophy: Trophy = new Trophy('No trophy');

  constructor(winner: Person) {
    this.winner = winner;
  }
}
