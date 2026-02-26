/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
import {
  EnumSerializer,
  ITSendable,
  PlainValue,
  Serializable,
  SerialName,
  Transient
} from '@hadss/turbo-trans-core';

/**
 * @brief Extension `ITSendable` model.
 * No generic parameter、property is simple、**has decorator config (will be ignored)**.
 */
@SerialName({ name: 'Hello World7' })
@Sendable
export class ExtensionITSendableModel implements ITSendable {
  @SerialName({ name: 'prop_name' })
  public name: string;
  @SerialName({ name: 'prop_age' })
  public age: number;
  @SerialName({ name: 'prop_gender' })
  public gender: boolean;
  @PlainValue()
  public prop1: bigint = 18n;
  @Transient()
  public prop2: number = 66.6;
  @Serializable({ with: new EnumSerializer<string>('foo', [['prop', 'prop']]) })
  public prop3: string;

  constructor(name: string, age: number, gender: boolean, prop3: string) {
    this.name = name;
    this.age = age;
    this.gender = gender;
    this.prop3 = prop3;
  }
}