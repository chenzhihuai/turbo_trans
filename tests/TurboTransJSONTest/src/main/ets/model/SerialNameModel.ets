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
import { Serializable, SerialName } from '@hadss/turbo-trans-core';
import { Person } from './Person';

/**
 * @brief A simple data class for demonstrating @SerialName annotation.
 */
@Serializable({ deserializationMode: 'performance' })
@SerialName({ name: 'SerialNameModel' })
export class SerialNameModel extends Person {
  @SerialName({ name: 'reserved_prop_1' })
  public award: string;
  @SerialName({ name: 'reserved_prop_2' })
  public punish: string;

  constructor(gender: boolean, age: number, name: string, money: bigint, award: string, punish: string) {
    super(gender, age, name, money);
    this.award = award;
    this.punish = punish;
  }
}
