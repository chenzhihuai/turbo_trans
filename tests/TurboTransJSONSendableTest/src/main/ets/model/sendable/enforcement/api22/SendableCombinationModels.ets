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
  Decoder,
  Encoder,
  NumberSerializer,
  PlainValue,
  PrimitiveKind,
  PrimitiveSerialDescriptor,
  Required,
  SerialDescriptor,
  Serializable,
  SerializationConfig,
  Serializer,
  SerialName,
  Transient
} from '@hadss/turbo-trans-core';
import { ArkTSUtils } from '@kit.ArkTS';
import {
  PureSendableClass1,
  PureSendableClass2,
  PureSendableInterface1,
  PureSendableInterface1Impl,
  PureSendableInterface2,
  PureSendableInterface2Impl,
  PureSendableInterface3,
  PureSendableInterface3Impl,
  PureSendableInterface4,
  PureSendableInterface4Impl,
  PureSendableInterface5,
  PureSendableInterface5Impl
} from './ExternalSendableModels';

/**
 * @brief Model combining `@Serializable` with `@Sendable` #1.
 * No generic parameter、property is simple、has no config.
 */
@Serializable({ deserializationMode: 'performance' })
@Sendable
export class ComboModel1 {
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
 * @brief Model combining `@Serializable` with `@Sendable` #2.
 * No generic parameter、property is simple、**has decorator config**.
 */
@SerialName({ name: 'Hello World2' })
@Serializable({ deserializationMode: 'strict' })
@Sendable
export class ComboModel2 {
  @SerialName({ name: 'prop_name' })
  public name: string;
  @SerialName({ name: 'prop_age' })
  @Required()
  @PlainValue()
  public age: number = 18;
  public gender: boolean;

  constructor(name: string, age: number, gender: boolean) {
    this.name = name;
    this.age = age;
    this.gender = gender;
  }
}

/**
 * @brief Model combining `@Serializable` with `@Sendable` #11.
 * No generic parameter、property is simple、has decorator config **(has class custom serializer entry)**.
 */
@SerialName({ name: 'Hello World11' })
@Serializable({ deserializationMode: 'strict', with: NumberSerializer.INSTANCE })
@Sendable
export class ComboModel11 {
  @SerialName({ name: 'prop_name' })
  public name: string;
  @SerialName({ name: 'prop_age' })
  @Required()
  @PlainValue()
  public age: number = 18;
  public gender: boolean;

  constructor(name: string, age: number, gender: boolean) {
    this.name = name;
    this.age = age;
    this.gender = gender;
  }
}

/**
 * @brief `boolean` as `number` serializer.
 */
class BooleanAsNumberSerializer extends Serializer<Boolean> {
  public static INSTANCE = new BooleanAsNumberSerializer();
  public readonly serialName: string;
  public readonly serialDescriptor: SerialDescriptor;

  private constructor() {
    super();
    this.serialName = 'BooleanAsNumber';
    this.serialDescriptor = new PrimitiveSerialDescriptor(this.serialName, PrimitiveKind.NUMBER);
  }

  serialize(encoder: Encoder, value: boolean): ESObject {
    const numberValue = value ? 1 : 0;
    return encoder.encodeNumber(numberValue);
  }

  deserialize(decoder: Decoder, plain: ESObject): boolean {
    const numberValue: number = plain;
    return decoder.decodeBoolean(numberValue === 1);
  }
}

/**
 * @brief Model combining `@Serializable` with `@Sendable` #12.
 * No generic parameter、property is simple、has decorator config **(has property custom serializer entry)**.
 */
@SerialName({ name: 'Hello World12' })
@Serializable({ deserializationMode: 'strict' })
@Sendable
export class ComboModel12 {
  @SerialName({ name: 'prop_name' })
  public name: string;
  @SerialName({ name: 'prop_age' })
  @Required()
  @PlainValue()
  public age: number = 18;
  @Serializable({ with: BooleanAsNumberSerializer.INSTANCE })
  public gender: boolean;

  constructor(name: string, age: number, gender: boolean) {
    this.name = name;
    this.age = age;
    this.gender = gender;
  }
}

/**
 * @brief Model combining `@Serializable` with `@Sendable` #3.
 * No generic parameter、property is simple、**has `ITSendable` standard configuration (will not be used)**.
 */
@Serializable({ deserializationMode: 'performance' })
@Sendable
export class ComboModel3 {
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
 * This is a standard serialization configuration for classes marked with `ITSendable`.
 * It would be highly suitable for `ComboModel3` if `ComboModel3` were marked with `ITSendable`-but it is not.
 */
const ComboModel3SerializationConfig: SerializationConfig<ComboModel3> = {
  cls: { serialName: 'Hello World 3', deserializationMode: 'strict' },
  properties: [
    ['name', { serialName: 'prop_name' }],
    ['age', { serialName: 'prop_age', isRequired: true, isPlainValue: true }]
  ]
};

/**
 * @brief Model combining `@Serializable` with `@Sendable` #4 (but not proper).
 * No generic parameter、**property is complicated**、has decorator config.
 *
 * Note:
 * Reason for abandoning this definition:
 * - Tests have verified that when properties are defined as sendable interface types,
 *   a type mismatch error is triggered during deserialization.
 *
 * Specific behavior:
 * - The temporary serializer for sendable interface types creates a simple JS object that
 *   only matches the type structure, which fails to meet the instantiation requirements of the host sendable class,
 *   ultimately throwing the error: `Cannot set sendable property with mismatched type`.
 *
 * Therefore, in subsequent test cases, the property definition method has been changed to
 * directly declare as sendable class types, and this class is only retained as an example of an improper definition.
 *
 * Note: not deprecated, retained as test counterexample.
 */
@Serializable({ deserializationMode: 'performance' })
@Sendable
export class ImproperComboModel4 {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ImproperComboModel4 | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<boolean>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3<number>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4<string, bigint>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5<undefined, null>;
  /**
   * Note: This type is supported by `@Sendable`, but cannot be recognized by TurboTransJSON.
   */
  @Transient()
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ImproperComboModel4 | undefined,
    ofExternalPureSendableClass1: PureSendableClass1,
    ofExternalPureSendableClass2: PureSendableClass2<boolean>,
    ofExternalPureSendableInterface1: PureSendableInterface1,
    ofExternalPureSendableInterface2: PureSendableInterface2,
    ofExternalPureSendableInterface3: PureSendableInterface3<number>,
    ofExternalPureSendableInterface4: PureSendableInterface4<string, bigint>,
    ofExternalPureSendableInterface5: PureSendableInterface5<undefined, null>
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
 * @brief Model combining `@Serializable` with `@Sendable` #4.
 * No generic parameter、**property is complicated**、has decorator config.
 */
@Serializable({ deserializationMode: 'performance' })
@Sendable
export class ComboModel4 {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ComboModel4 | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<boolean>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1Impl;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2Impl;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3Impl<number>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4Impl<string, bigint>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5Impl<undefined, null>;
  /**
   * Note: This type is supported by `@Sendable`, but cannot be recognized by TurboTransJSON.
   */
  @Transient()
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ComboModel4 | undefined,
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
 * @brief Model combining `@Serializable` with `@Sendable` #5.
 * **Has generic parameter**、property is complicated、has decorator config.
 */
@Serializable({ deserializationMode: 'performance' })
@Sendable
export class ComboModel5<T, U extends string | number> {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ComboModel5<T, U> | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<T>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1Impl;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2Impl;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>;
  /**
   * Note: This type is supported by `@Sendable`, but cannot be recognized by TurboTransJSON.
   */
  @Transient()
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ComboModel5<T, U> | undefined,
    ofExternalPureSendableClass1: PureSendableClass1,
    ofExternalPureSendableClass2: PureSendableClass2<T>,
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
 * @brief Model combining `@Serializable` with `@Sendable` #6.
 * Has generic parameter、property is complicated、no config、**generates sendable (will be ignored)**.
 */
@Serializable({ generateSendable: true, deserializationMode: 'performance' })
@Sendable
export class ComboModel6<T, U extends string | number> {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ComboModel6<T, U> | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<T>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1Impl;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2Impl;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>;
  /**
   * Note: This type is supported by `@Sendable`, but cannot be recognized by TurboTransJSON.
   */
  @Transient()
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ComboModel6<T, U> | undefined,
    ofExternalPureSendableClass1: PureSendableClass1,
    ofExternalPureSendableClass2: PureSendableClass2<T>,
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
 * @brief `@Sendable` parent model #1.
 * No generic parameter.
 */
@Sendable
export class SendableParentModel1 {
  public legacy: string;

  constructor(legacy: string) {
    this.legacy = legacy;
  }
}


/**
 * @brief Model combining `@Serializable` with `@Sendable` #7.
 * Has generic parameter、property is complicated、no config、generates sendable (will be ignored)、
 * **extends non-generic sendable class**.
 */
@Serializable({ generateSendable: true, deserializationMode: 'performance' })
@Sendable
export class ComboModel7<T, U extends string | number> extends SendableParentModel1 {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ComboModel7<T, U> | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<T>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1Impl;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2Impl;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>;
  /**
   * Note: This type is supported by `@Sendable`, but cannot be recognized by TurboTransJSON.
   */
  @Transient()
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    legacy: string,
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ComboModel7<T, U> | undefined,
    ofExternalPureSendableClass1: PureSendableClass1,
    ofExternalPureSendableClass2: PureSendableClass2<T>,
    ofExternalPureSendableInterface1: PureSendableInterface1Impl,
    ofExternalPureSendableInterface2: PureSendableInterface2Impl,
    ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>,
    ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>,
    ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>
  ) {
    super(legacy);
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
 * @brief `@Sendable` parent model #2.
 * **Has generic parameter**.
 */
@Sendable
export class SendableParentModel2<T, U extends string | number> {
  public legacy: string;
  public legacyProp1: T;
  public legacyProp2: U;

  constructor(legacy: string, legacyProp1: T, legacyProp2: U) {
    this.legacy = legacy;
    this.legacyProp1 = legacyProp1;
    this.legacyProp2 = legacyProp2;
  }
}

/**
 * @brief Model combining `@Serializable` with `@Sendable` #8.
 * Has generic parameter、property is complicated、no config、generates sendable (will be ignored)、
 * **extends generic sendable class**.
 */
@Serializable({ generateSendable: true, deserializationMode: 'performance' })
@Sendable
export class ComboModel8<T, U extends string | number> extends SendableParentModel2<U, string> {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ComboModel8<T, U> | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<T>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1Impl;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2Impl;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>;
  /**
   * Note: This type is supported by `@Sendable`, but cannot be recognized by TurboTransJSON.
   */
  @Transient()
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    legacy: string,
    legacyProp1: U,
    legacyProp2: string,
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ComboModel8<T, U> | undefined,
    ofExternalPureSendableClass1: PureSendableClass1,
    ofExternalPureSendableClass2: PureSendableClass2<T>,
    ofExternalPureSendableInterface1: PureSendableInterface1Impl,
    ofExternalPureSendableInterface2: PureSendableInterface2Impl,
    ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>,
    ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>,
    ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>
  ) {
    super(legacy, legacyProp1, legacyProp2);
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
 * @brief Combo parent model #1.
 * No generic parameter、**DOES NOT generate sendable (doesn't matter)**.
 */
@Serializable({ generateSendable: false, deserializationMode: 'performance' })
@Sendable
export class ComboParentModel1 {
  public legacy: string;

  constructor(legacy: string) {
    this.legacy = legacy;
  }
}

/**
 * @brief Model combining `@Serializable` with `@Sendable` #9.
 * Has generic parameter、property is complicated、no config、generates sendable (will be ignored)、
 * **extends non-generic combo class**.
 */
@Serializable({ generateSendable: true, deserializationMode: 'performance' })
@Sendable
export class ComboModel9<T, U extends string | number> extends ComboParentModel1 {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ComboModel9<T, U> | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<T>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1Impl;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2Impl;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>;
  /**
   * Note: This type is supported by `@Sendable`, but cannot be recognized by TurboTransJSON.
   */
  @Transient()
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    legacy: string,
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ComboModel9<T, U> | undefined,
    ofExternalPureSendableClass1: PureSendableClass1,
    ofExternalPureSendableClass2: PureSendableClass2<T>,
    ofExternalPureSendableInterface1: PureSendableInterface1Impl,
    ofExternalPureSendableInterface2: PureSendableInterface2Impl,
    ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>,
    ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>,
    ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>
  ) {
    super(legacy);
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
 * @brief Combo parent model #2.
 * **Has generic parameter**、**GENERATES sendable (doesn't matter)**.
 */
@Serializable({ generateSendable: true, deserializationMode: 'performance' })
@Sendable
export class ComboParentModel2<T, U extends string | number> {
  public legacy: string;
  public legacyProp1: T;
  public legacyProp2: U;

  constructor(legacy: string, legacyProp1: T, legacyProp2: U) {
    this.legacy = legacy;
    this.legacyProp1 = legacyProp1;
    this.legacyProp2 = legacyProp2;
  }
}

/**
 * @brief Model combining `@Serializable` with `@Sendable` #10.
 * Has generic parameter、property is complicated、no config、generates sendable (will be ignored)、
 * **extends generic combo class**.
 */
@Serializable({ generateSendable: true, deserializationMode: 'performance' })
@Sendable
export class ComboModel10<T, U extends string | number> extends ComboParentModel2<U, string> {
  public readonly name: string;
  private age: number;
  public readonly gender: boolean;
  public readonly ofSelfClass: ComboModel10<T, U> | undefined;
  public readonly ofExternalPureSendableClass1: PureSendableClass1;
  public readonly ofExternalPureSendableClass2: PureSendableClass2<T>;
  public readonly ofExternalPureSendableInterface1: PureSendableInterface1Impl;
  public readonly ofExternalPureSendableInterface2: PureSendableInterface2Impl;
  public readonly ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>;
  public readonly ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>;
  public readonly ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>;
  /**
   * Note: This type is supported by `@Sendable`, but cannot be recognized by TurboTransJSON.
   */
  @Transient()
  private readonly lock: ArkTSUtils.locks.AsyncLock = new ArkTSUtils.locks.AsyncLock();

  constructor(
    legacy: string,
    legacyProp1: U,
    legacyProp2: string,
    name: string,
    age: number,
    gender: boolean,
    ofSelfClass: ComboModel10<T, U> | undefined,
    ofExternalPureSendableClass1: PureSendableClass1,
    ofExternalPureSendableClass2: PureSendableClass2<T>,
    ofExternalPureSendableInterface1: PureSendableInterface1Impl,
    ofExternalPureSendableInterface2: PureSendableInterface2Impl,
    ofExternalPureSendableInterface3: PureSendableInterface3Impl<U>,
    ofExternalPureSendableInterface4: PureSendableInterface4Impl<T, U>,
    ofExternalPureSendableInterface5: PureSendableInterface5Impl<U, T>
  ) {
    super(legacy, legacyProp1, legacyProp2);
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