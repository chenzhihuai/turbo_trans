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
import { Required, Serializable, Transient } from '@hadss/hmserialization-core';

/**
 * @brief A complex class intent to demonstrate explictNulls and ignoreUnknownKeys.
 */
@Serializable({ deserializationMode: 'precise' })
export class StrictModeComplexModel {
  name: string;
  age: number;
  optionalProperty1: string = 'default value';
  optionalProperty2: string | undefined;
  optionalProperty3: string | null = null;
  @Transient()
  transientProperty1: string = 'default value';
  @Transient()
  transientProperty2: string | undefined;
  @Transient()
  transientProperty3: string | null = null;
  @Required()
  requiredProperty1: string = 'default value';
  @Required()
  requiredProperty2: string | undefined;
  @Required()
  requiredProperty3: string | null = null;

  constructor(name: string, age: number) {
    this.name = name;
    this.age = age;
  }
}
