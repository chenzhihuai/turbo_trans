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

import {
  Serializable
} from '@hadss/turbo-trans-core';
import { Trophy } from '../Trophy';
import { GenericParameterHolder, GenericParameterHolderCustomSerializerFactory } from './GenericParameterHolder';

/**
 * @brief A demo model for custom serializer factory on property.
 */
@Serializable({ deserializationMode: 'performance' })
export class CustomPropertySerializerFactoryDemoModel<T> {
  /**
   * This property uses a custom serializer factory, and the generic parameter in its type is definite.
   */
  @Serializable({ with: new GenericParameterHolderCustomSerializerFactory() })
  public myTrophy: GenericParameterHolder<Trophy>;
  /**
   * This property uses a custom serializer factory, but the generic parameter in its type is indefinite.
   */
  @Serializable({ with: new GenericParameterHolderCustomSerializerFactory() })
  public myAttachment: GenericParameterHolder<T>;

  constructor(myTrophy: GenericParameterHolder<Trophy>, myAttachment: GenericParameterHolder<T>) {
    this.myTrophy = myTrophy;
    this.myAttachment = myAttachment;
  }
}