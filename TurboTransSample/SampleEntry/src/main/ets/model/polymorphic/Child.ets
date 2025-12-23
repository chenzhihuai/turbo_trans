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
import { Root } from './Root';

/**
 * @brief A derived class of root class and has no additional generic parameter.
 */
@SerialName({ name: 'Child' })
@Serializable({ deserializationMode: 'performance' })
export class Child extends Root {
  /**
   * A child property.
   */
  public childProperty: number;

  constructor(rootProperty: boolean, childProperty: number) {
    super(rootProperty);
    this.childProperty = childProperty;
  }
}
