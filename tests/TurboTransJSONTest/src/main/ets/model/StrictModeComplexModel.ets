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
import { Required, Serializable, Transient } from '@hadss/turbo-trans-core';

/**
 * @brief A complex class designed to demonstrate explictNulls and ignoreUnknownKeys.
 */
@Serializable({ deserializationMode: 'strict' })
export class StrictModeComplexModel {
  public name: string;
  public age: number;
  public optionalProperty1: string = 'default value';
  public optionalProperty2: string | undefined;
  public optionalProperty3: string | null = null;
  @Transient()
  public transientProperty1: string = 'default value';
  @Transient()
  public transientProperty2: string | undefined;
  @Transient()
  public transientProperty3: string | null = null;
  @Required()
  public requiredProperty1: string = 'default value';
  @Required()
  public requiredProperty2: string | undefined;
  @Required()
  public requiredProperty3: string | null = null;

  constructor(name: string, age: number) {
    this.name = name;
    this.age = age;
  }
}
