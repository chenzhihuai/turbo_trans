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
import {
  AllSendableTypes, ITSendable, PropertyConfig, SerializationConfig
} from '@hadss/turbo-trans-core';
import { ArkTSUtils } from '@kit.ArkTS';
import {
  PureSendableClass1,
  PureSendableClass2,
  PureSendableInterface1Impl,
  PureSendableInterface2Impl,
  PureSendableInterface3Impl,
  PureSendableInterface4Impl,
  PureSendableInterface5Impl
} from './ExternalSendableModels';

/**
 * @brief Valid `ITSendable` model #1.
 * No generic parameter、property is simple、no config.
 */
@Sendable
export class ValidITSendableModel1 implements ITSendable {
  public name: string;
  public age: number;
  public gender: boolean;

  constructor(name: string, age: number, gender: boolean) {
    this.name = name;
    this.age = age;
    this.gender = gender;
  }
}

/**
 * @brief A model that extends valid `ITSendable` model #1.
 * **DOES NOT IMPLEMENT `ITSendable` directly**
 */
@Sendable
export class ValidITSendableSubClassModel1 extends ValidITSendableModel1 {
  public money: bigint;

  constructor(name: string, age: number, gender: boolean, money: bigint) {
    super(name, age, gender);
    this.money = money;
  }
}

/**
 * @brief A model that extends valid `ITSendable` model #2.
 * **IMPLEMENTS `ITSendable` directly**
 */
@Sendable
export class ValidITSendableSubClassModel2 extends ValidITSendableModel1 implements ITSendable {
  public money: bigint;

  constructor(name: string, age: number, gender: boolean, money: bigint) {
    super(name, age, gender);
    this.money = money;
  }
}

/**
 * @brief Valid `ITSendable` model #2.
 * No generic parameter、property is simple、**has standard config**.
 * @see { ValidITSendableModel2SerializationConfig }
 */
@Sendable
export class ValidITSendableModel2 implements ITSendable {
  public name: string;
  public age: number = 22.5;
  public gender: boolean;

  constructor(name: string, gender: boolean) {
    this.name = name;
    this.gender = gender;
  }
}

/**
 * Standard serialization config for `ValidITSendableModel2`.
 * @see { ValidITSendableModel2 }
 */
const ValidITSendableModel2SerializationConfig: SerializationConfig<ValidITSendableModel2> = {
  cls: { serialName: 'Hello World 2', deserializationMode: 'strict' },
  properties: [
    ['name', { serialName: 'prop_name' }],
    ['age', { serialName: 'prop_age', isRequired: true, isPlainValue: true }]
    // gender has no config.
  ]
};

/**
 * Non-standard serialization config for `ValidITSendableModel3`.
 * Note:
 * - The export status of the configuration has no impact on its functionality.
 * - The configuration can be declared in the same statement as other declarations
 *   (though this practice is not recommended).
 * - The type declaration of the configuration is not validated;
 *   configuration values are parsed and applied based on the expected structure only.
 *   (It is recommended to declare the configuration type in accordance with standard configuration practices to
 *   reduce the risk of misconfiguration.)
 * - The position of the configuration declaration in the file has no impact,
 *   whether it is defined before or after the class.
 * @see { ValidITSendableModel3 }
 */
export const foo = 3;
export const ValidITSendableModel3SerializationConfig = new Object({
  cls: new Object({
    serialName: 'Hello World 3', deserializationMode: 'strict'
  }),
  properties: [
    ['name', new Object({ serialName: 'prop_name' })],
    ['age', new Object({ serialName: 'prop_age', isRequired: true, isPlainValue: true })],
    // This configuration is ineffective due to a property name mismatch.
    ['sex', new Object({ serialName: 'prop_sex' })]
  ]
});
export const bar = 4;

/**
 * @brief Valid `ITSendable` model #3.
 * No generic parameter、property is simple、**has ABNORMAL BUT VALID config**.
 * @see { ValidITSendableModel3SerializationConfig }
 */
@Sendable
export class ValidITSendableModel3 implements ITSendable {
  public name: string;
  public age: number = 22.5;
  public gender: boolean;

  constructor(name: string, gender: boolean) {
    this.name = name;
    this.gender = gender;
  }
}

/**
 * @brief Valid `ITSendable` model #4.
 * No generic parameter、property is simple、**has INVALID config**.
 * @see { validITSendableModel4SerializationConfig }
 */
@Sendable
export class ValidITSendableModel4 implements ITSendable {
  public name: string;
  public age: number;
  public gender: boolean;

  constructor(name: string, age: number, gender: boolean) {
    this.name = name;
    this.age = age;
    this.gender = gender;
  }
}

/**
 * Invalid serialization config for `ValidITSendableModel4`.
 * Invalid reason: Declaration name pattern mismatch (case sensitivity).
 * @see { ValidITSendableModel4 }
 */
const validITSendableModel4SerializationConfig: SerializationConfig<ValidITSendableModel4> = {
  cls: { serialName: 'Good' }
};

/**
 * @brief Valid `ITSendable` model #5.
 * No generic parameter、**property is complicated**、has standard config.
 * @see { ValidITSendableModel5SerializationConfig }
 */
@Sendable
export class ValidITSendableModel5 implements ITSendable {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ValidITSendableModel5 | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<boolean>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1Impl;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2Impl;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3Impl<number>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4Impl<string, bigint>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5Impl<undefined, null>;
  /**
   * Note: This type is supported by @Sendable, but cannot be recognized by TurboTransJSON.
   */
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ValidITSendableModel5 | undefined,
    ofExternalPureSendableClass1: PureSendableClass1,
    ofExternalPureSendableClass2: PureSendableClass2<boolean>,
    ofExternalPureSendableInterface1: PureSendableInterface1Impl,
    ofExternalPureSendableInterface2: PureSendableInterface2Impl,
    ofExternalPureSendableInterface3: PureSendableInterface3Impl<number>,
    ofExternalPureSendableInterface4: PureSendableInterface4Impl<string, bigint>,
    ofExternalPureSendableInterface5: PureSendableInterface5Impl<undefined, null>
  ) {
    this.name = name;
    this.age = age;
    this.gender = gender;
    this.ofSelfClass = ofSelfClass;
    this.ofExternalPureSendableClass1 = ofExternalPureSendableClass1;
    this.ofExternalPureSendableClass2 = ofExternalPureSendableClass2;
    this.ofExternalPureSendableInterface1 = ofExternalPureSendableInterface1;
    this.ofExternalPureSendableInterface2 = ofExternalPureSendableInterface2;
    this.ofExternalPureSendableInterface3 = ofExternalPureSendableInterface3;
    this.ofExternalPureSendableInterface4 = ofExternalPureSendableInterface4;
    this.ofExternalPureSendableInterface5 = ofExternalPureSendableInterface5;
  }

  async getAge(): Promise<number> {
    return this.lock.lockAsync<number>(() => this.age);
  }

  async incrementAndGetAge(): Promise<number> {
    return this.lock.lockAsync<number>(() => ++this.age);
  }
}

/**
 * Standard serialization config for ValidITSendableModel5.
 * @see { ValidITSendableModel5 }
 */
const ValidITSendableModel5SerializationConfig: SerializationConfig<ValidITSendableModel5> = {
  properties: [
    // Important note: non-public properties (e.g. `lock`) require type assertion to bypass compile errors
    // (keyof T does not include non-public members).
    ['lock', { isTransient: true }] as [ESObject, PropertyConfig]
  ]
};

/**
 * @brief Valid `ITSendable` model #6.
 * **Has generic parameter**、property is complicated、has standard config.
 * @see { ValidITSendableModel6SerializationConfig }
 */
@Sendable
export class ValidITSendableModel6<T, U extends string | number> implements ITSendable {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ValidITSendableModel6<T, U> | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<T>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1Impl;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2Impl;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>;
  /**
   * Note: This type is supported by @Sendable, but cannot be recognized by TurboTransJSON.
   */
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ValidITSendableModel6<T, U> | undefined,
    ofExternalPureSendableClass1: PureSendableClass1, ofExternalPureSendableClass2: PureSendableClass2<T>,
    ofExternalPureSendableInterface1: PureSendableInterface1Impl,
    ofExternalPureSendableInterface2: PureSendableInterface2Impl,
    ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>,
    ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>,
    ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>
  ) {
    this.name = name;
    this.age = age;
    this.gender = gender;
    this.ofSelfClass = ofSelfClass;
    this.ofExternalPureSendableClass1 = ofExternalPureSendableClass1;
    this.ofExternalPureSendableClass2 = ofExternalPureSendableClass2;
    this.ofExternalPureSendableInterface1 = ofExternalPureSendableInterface1;
    this.ofExternalPureSendableInterface2 = ofExternalPureSendableInterface2;
    this.ofExternalPureSendableInterface3 = ofExternalPureSendableInterface3;
    this.ofExternalPureSendableInterface4 = ofExternalPureSendableInterface4;
    this.ofExternalPureSendableInterface5 = ofExternalPureSendableInterface5;
  }

  async getAge(): Promise<number> {
    return this.lock.lockAsync<number>(() => this.age);
  }

  async incrementAndGetAge(): Promise<number> {
    return this.lock.lockAsync<number>(() => ++this.age);
  }
}

/**
 * Standard serialization config for `ValidITSendableModel6`.
 * @see { ValidITSendableModel6 }
 */
const ValidITSendableModel6SerializationConfig:
  SerializationConfig<ValidITSendableModel6<AllSendableTypes, string | number>> = {
  properties: [
    // Important note: non-public properties (e.g. `lock`) require type assertion to bypass compile errors
    // (keyof T does not include non-public members).

    // Note: This property config is verbose but valid,
    // integrating all supported decorative operators: as, satisfies, (), and !, which are all supported.
    (
      ['lock', { isTransient: true }] satisfies [ESObject, PropertyConfig] as
      [ESObject, PropertyConfig] satisfies [ESObject, PropertyConfig]
    )!
  ]
};