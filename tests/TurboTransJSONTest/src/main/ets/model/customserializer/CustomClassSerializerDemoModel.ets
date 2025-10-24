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
import { CustomClassSerializerDemoModelSerializer } from './CustomClassSerializerDemoModelSerializer';

/**
 * @brief Demo model for custom serializer on class.
 */
@Serializable({
  with: new CustomClassSerializerDemoModelSerializer(),
  deserializationMode: 'performance'
})
export class CustomClassSerializerDemoModel {
  public name: string;
  public age: number;
  public gender: boolean;

  constructor(name: string, age: number, gender: boolean) {
    this.name = name;
    this.age = age;
    this.gender = gender;
  }
}

// Note here we don't auto-generate serializer entry any longer,
// we just register the developer specified entry.