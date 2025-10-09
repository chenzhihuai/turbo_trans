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
import {
  CustomClassSerializerFactoryDemoModelSerializerFactory as CustomClassSerializerFactoryDemoModelSerializerFactory
} from './CustomClassSerializerFactoryDemoModelSerializerFactory';

/**
 * @brief Demo model for custom serializer factory on class.
 */
@Serializable({
  with: new CustomClassSerializerFactoryDemoModelSerializerFactory(),
  deserializationMode: 'coarse'
})
export class CustomClassSerializerFactoryDemoModel<T> {
  /**
   * A concrete type property.
   */
  concreteTypeProperty: string;
  /**
   * A generic type property.
   */
  genericTypeProperty: T;

  constructor(concreteTypeProperty: string, genericTypeProperty: T) {
    this.concreteTypeProperty = concreteTypeProperty;
    this.genericTypeProperty = genericTypeProperty;
  }
}

// Note here we don't auto-generate serializer entry any longer,
// we just register the developer specified entry.