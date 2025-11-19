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
 * @brief A demo non-TurboTrans class model with generic parameter that is referenced by some TurboTrans class.
 */
export class NonTurboTransGenericClassModel<T> {
  public gender: boolean;
  public age: number;
  public name: string;
  public money: bigint;
  public genericProp: T;

  constructor(gender: boolean, age: number, name: string, money: bigint, genericProp: T) {
    this.gender = gender;
    this.age = age;
    this.name = name;
    this.money = money;
    this.genericProp = genericProp;
  }
}