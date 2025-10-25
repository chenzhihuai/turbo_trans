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
 * @brief Basic person information class.
 * A simple data class containing basic personal information for demonstration purposes.
 *
 * @note No generic parameters, referenced generic types, or class hierarchies.
 * @note Property descriptions are omitted as they are not essential for demonstration purposes.
 */
@Serializable({ deserializationMode: 'performance', generateSendable: true })
export class Person {
  public gender: boolean;
  public age: number;
  public name: string;
  public money: bigint;

  constructor(gender: boolean, age: number, name: string, money: bigint) {
    this.gender = gender;
    this.age = age;
    this.name = name;
    this.money = money;
  }
}
