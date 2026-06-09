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
 * @brief A class that owns some enum properties.
 */
@Serializable({ deserializationMode: 'performance' })
export class EnumOwner {
  /**
   * The habit of the owner.
   */
  public habit: Habit;
  /**
   * The sport of the owner.
   */
  public sport: Sport;

  constructor(habit: Habit, sport: Sport) {
    this.habit = habit;
    this.sport = sport;
  }
}

/**
 * @brief Habit enum.
 */
export enum Habit {
  /**
   * Have fun.
   */
  HAVE_FUN,
  /**
   * Reading.
   */
  READING,
  /**
   * Sport.
   */
  SPORT
}

/**
 * @brief Sport enum.
 */
export enum Sport {
  /**
   * Football.
   */
  FOOTBALL = 'football',
  /**
   * Basketball.
   */
  BASKETBALL = 'basketball',
  /**
   * Tennis.
   */
  TENNIS = 'tennis'
}
