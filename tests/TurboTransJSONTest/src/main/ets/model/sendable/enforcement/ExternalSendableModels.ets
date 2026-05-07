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
import { collections } from '@kit.ArkTS';
import { lang as MyLang } from '@kit.ArkTS';

/**
 * @brief A non-generic pure sendable class.
 */
@Sendable
export class PureSendableClass1 {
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

/**
 * @brief A generic pure sendable class.
 */
@Sendable
export class PureSendableClass2<T> {
  public name: string;
  public age: number;
  public gender: boolean;
  public likes: collections.Array<T>;

  constructor(name: string, age: number, gender: boolean, likes: collections.Array<T>) {
    this.name = name;
    this.age = age;
    this.gender = gender;
    this.likes = likes;
  }
}

/**
 * @brief A non-generic pure sendable interface.
 */
export interface PureSendableInterface1 extends MyLang.ISendable {
  name: string;
  age: number;
  gender: boolean;
  likes: collections.Array<string>;
}

/**
 * @brief A standard implementation class of `PureSendableInterface1`.
 * @see { PureSendableInterface1 }
 */
@Sendable
export class PureSendableInterface1Impl implements PureSendableInterface1 {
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

/**
 * @brief A non-generic nested sendable interface.
 */
export interface PureSendableInterface2 extends PureSendableInterface1 {
  dislikes: collections.Array<string>;
}

/**
 * @brief A standard implementation class of `PureSendableInterface2`.
 * @see { PureSendableInterface2 }
 */
@Sendable
export class PureSendableInterface2Impl implements PureSendableInterface2 {
  public name: string;
  public age: number;
  public gender: boolean;
  public likes: collections.Array<string>;
  public dislikes: collections.Array<string>;

  constructor(
    name: string,
    age: number,
    gender: boolean,
    likes: collections.Array<string>,
    dislikes: collections.Array<string>
  ) {
    this.name = name;
    this.age = age;
    this.gender = gender;
    this.likes = likes;
    this.dislikes = dislikes;
  }
}

/**
 * @brief A generic pure sendable interface.
 */
export interface PureSendableInterface3<T> extends MyLang.ISendable {
  name: string;
  age: number;
  gender: boolean;
  likes: collections.Array<T>;
}

/**
 * @brief A standard implementation class of `PureSendableInterface3`.
 * @see { PureSendableInterface3 }
 */
@Sendable
export class PureSendableInterface3Impl<T> implements PureSendableInterface3<T> {
  public name: string;
  public age: number;
  public gender: boolean;
  public likes: collections.Array<T>;

  constructor(name: string, age: number, gender: boolean, likes: collections.Array<T>) {
    this.name = name;
    this.age = age;
    this.gender = gender;
    this.likes = likes;
  }
}

/**
 * @brief A generic pure nested sendable interface.
 */
export interface PureSendableInterface4<T, U> extends PureSendableInterface3<T> {
  dislikes: collections.Array<U>;
}

/**
 * @brief A standard implementation class of `PureSendableInterface4`.
 * @see { PureSendableInterface4 }
 */
@Sendable
export class PureSendableInterface4Impl<T, U> implements PureSendableInterface4<T, U> {
  public name: string;
  public age: number;
  public gender: boolean;
  public likes: collections.Array<T>;
  public dislikes: collections.Array<U>;

  constructor(
    name: string,
    age: number,
    gender: boolean,
    likes: collections.Array<T>,
    dislikes: collections.Array<U>
  ) {
    this.name = name;
    this.age = age;
    this.gender = gender;
    this.likes = likes;
    this.dislikes = dislikes;
  }
}

/**
 * @brief Another generic pure nested sendable interface.
 */
export interface PureSendableInterface5<T, U> extends PureSendableInterface3<string> {
  love: collections.Array<T>;
  hate: collections.Array<U>;
}

/**
 * @brief A standard implementation class of `PureSendableInterface5`.
 * @see { PureSendableInterface5 }
 */
@Sendable
export class PureSendableInterface5Impl<T, U> implements PureSendableInterface5<T, U> {
  public name: string;
  public age: number;
  public gender: boolean;
  public likes: collections.Array<string>;
  public love: collections.Array<T>;
  public hate: collections.Array<U>;

  constructor(
    name: string,
    age: number,
    gender: boolean,
    likes: collections.Array<string>,
    love: collections.Array<T>,
    hate: collections.Array<U>
  ) {
    this.name = name;
    this.age = age;
    this.gender = gender;
    this.likes = likes;
    this.love = love;
    this.hate = hate;
  }
}