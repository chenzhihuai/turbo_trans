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
import { GenericParameterHolder } from '../customserializer/GenericParameterHolder';
import { Person } from '../Person';
import { NonTurboTransClassModel } from './NonTurboTransClassModel';
import { NonTurboTransGenericClassModel } from './NonTurboTransGenericClassModel';

/**
 * @brief A set of demo TurboTrans models that interact with non-TurboTrans models in all possible ways.
 */
@Serializable()
export class InteractWithNonTurboTransClassModel1 extends NonTurboTransClassModel {
  public extensionProp1: NonTurboTransClassModel;
  public extensionProp2: NonTurboTransGenericClassModel<Person>;
  public extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>;
  public extensionProp4: GenericParameterHolder<NonTurboTransClassModel>;

  constructor(
    gender: boolean,
    age: number,
    name: string,
    money: bigint,
    extensionProp1: NonTurboTransClassModel,
    extensionProp2: NonTurboTransGenericClassModel<Person>,
    extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>,
    extensionProp4: GenericParameterHolder<NonTurboTransClassModel>
  ) {
    super(gender, age, name, money);
    this.extensionProp1 = extensionProp1;
    this.extensionProp2 = extensionProp2;
    this.extensionProp3 = extensionProp3;
    this.extensionProp4 = extensionProp4;
  }
}

@Serializable()
export class InteractWithNonTurboTransClassModel2 extends NonTurboTransGenericClassModel<Person> {
  public extensionProp1: NonTurboTransClassModel;
  public extensionProp2: NonTurboTransGenericClassModel<Person>;
  public extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>;
  public extensionProp4: GenericParameterHolder<NonTurboTransClassModel>;

  constructor(
    gender: boolean,
    age: number,
    name: string,
    money: bigint,
    genericProp: Person,
    extensionProp1: NonTurboTransClassModel,
    extensionProp2: NonTurboTransGenericClassModel<Person>,
    extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>,
    extensionProp4: GenericParameterHolder<NonTurboTransClassModel>
  ) {
    super(gender, age, name, money, genericProp);
    this.extensionProp1 = extensionProp1;
    this.extensionProp2 = extensionProp2;
    this.extensionProp3 = extensionProp3;
    this.extensionProp4 = extensionProp4;
  }
}

@Serializable()
export class InteractWithNonTurboTransClassModel3 extends NonTurboTransGenericClassModel<NonTurboTransClassModel> {
  public extensionProp1: NonTurboTransClassModel;
  public extensionProp2: NonTurboTransGenericClassModel<Person>;
  public extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>;
  public extensionProp4: GenericParameterHolder<NonTurboTransClassModel>;

  constructor(
    gender: boolean,
    age: number,
    name: string,
    money: bigint,
    genericProp: NonTurboTransClassModel,
    extensionProp1: NonTurboTransClassModel,
    extensionProp2: NonTurboTransGenericClassModel<Person>,
    extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>,
    extensionProp4: GenericParameterHolder<NonTurboTransClassModel>
  ) {
    super(gender, age, name, money, genericProp);
    this.extensionProp1 = extensionProp1;
    this.extensionProp2 = extensionProp2;
    this.extensionProp3 = extensionProp3;
    this.extensionProp4 = extensionProp4;
  }
}

@Serializable()
export class InteractWithNonTurboTransClassModel4<T> extends NonTurboTransGenericClassModel<T> {
  public extensionProp1: NonTurboTransClassModel;
  public extensionProp2: NonTurboTransGenericClassModel<Person>;
  public extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>;
  public extensionProp4: GenericParameterHolder<NonTurboTransClassModel>;
  public extensionProp5: NonTurboTransGenericClassModel<T>;

  constructor(
    gender: boolean,
    age: number,
    name: string,
    money: bigint,
    genericProp: T,
    extensionProp1: NonTurboTransClassModel,
    extensionProp2: NonTurboTransGenericClassModel<Person>,
    extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>,
    extensionProp4: GenericParameterHolder<NonTurboTransClassModel>,
    extensionProp5: NonTurboTransGenericClassModel<T>
  ) {
    super(gender, age, name, money, genericProp);
    this.extensionProp1 = extensionProp1;
    this.extensionProp2 = extensionProp2;
    this.extensionProp3 = extensionProp3;
    this.extensionProp4 = extensionProp4;
    this.extensionProp5 = extensionProp5;
  }
}

@Serializable()
export class InteractWithNonTurboTransClassModel5<T> extends NonTurboTransClassModel {
  public extensionProp1: NonTurboTransClassModel;
  public extensionProp2: NonTurboTransGenericClassModel<Person>;
  public extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>;
  public extensionProp4: GenericParameterHolder<NonTurboTransClassModel>;
  public extensionProp5: NonTurboTransGenericClassModel<T>;
  public extensionProp6: GenericParameterHolder<T>;

  constructor(
    gender: boolean,
    age: number,
    name: string,
    money: bigint,
    extensionProp1: NonTurboTransClassModel,
    extensionProp2: NonTurboTransGenericClassModel<Person>,
    extensionProp3: NonTurboTransGenericClassModel<NonTurboTransClassModel>,
    extensionProp4: GenericParameterHolder<NonTurboTransClassModel>,
    extensionProp5: NonTurboTransGenericClassModel<T>,
    extensionProp6: GenericParameterHolder<T>
  ) {
    super(gender, age, name, money);
    this.extensionProp1 = extensionProp1;
    this.extensionProp2 = extensionProp2;
    this.extensionProp3 = extensionProp3;
    this.extensionProp4 = extensionProp4;
    this.extensionProp5 = extensionProp5;
    this.extensionProp6 = extensionProp6;
  }
}