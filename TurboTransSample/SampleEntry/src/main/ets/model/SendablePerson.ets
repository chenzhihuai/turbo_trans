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
import { ITSendable, SerializationConfig } from '@hadss/turbo-trans-core';
import { collections } from '@kit.ArkTS';

/**
 * @brief A sendable class implementing `ITSendable` interface.
 */
@Sendable
export class SendablePerson implements ITSendable {
  public name: string;
  public age: number;
  public gender: boolean;
  public likes: collections.Array<string>;

  constructor(name: string, age: number, gender: boolean, likes: collections.Array<string>) {
    this.name = name;
    this.age = age;
    this.gender = gender;
    this.likes = likes;
  }
}

const SendablePersonSerializationConfig: SerializationConfig<SendablePerson> = {
  properties: [
    ['name', { serialName: 'prop_name' }],
    ['age', { serialName: 'prop_age' }]
  ]
};