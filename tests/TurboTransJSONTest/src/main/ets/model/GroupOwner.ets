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
import { Person } from './Person';
import { Place } from './Place';

/**
 * @brief An abstract model: an owner and its group elements.
 *
 * @param <T> The type of the owner.
 * @param <U> The type of the group element.
 */
@Serializable({ deserializationMode: 'performance' })
export class GroupOwner<T, U> {
  /**
   * The owner of the group.
   */
  public owner: T;
  /**
   * The group elements.
   */
  public group: Array<U>;
  /**
   * The group elements too, but in another array type form.
   * This property is designed only for demonstration purpose.
   */
  public group2: U[];
  /**
   * Some property for demonstration purpose, has no real meaning.
   */
  public bar: Set<Person>;
  /**
   * Some property for demonstration purpose, has no real meaning.
   */
  public foo: Map<string, Place>;

  constructor(owner: T, group: Array<U>, group2: U[], bar: Set<Person>, foo: Map<string, Place>) {
    this.owner = owner;
    this.group = group;
    this.group2 = group2;
    this.bar = bar;
    this.foo = foo;
  }
}
