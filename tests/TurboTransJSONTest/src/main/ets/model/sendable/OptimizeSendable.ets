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
import { SendableModel } from './SendableModel';
import { collections } from '@kit.ArkTS';

/**
 * For generate sendable @Serializable class, merge generated origin class and sendable version class when:
 * - Class has NO non-TurboTrans decorators.
 * - Class has NO generic parameter.
 * - Each Property(including method) has NO non-TurboTrans decorators.
 * - Each property is sendable allowed type or generate sendable @Serializable class type.
 * - If present, parent class must be merge-able class too.
 * Merged class is:
 * - All TurboTrans decorators are removed(no matter where they are applied).
 * - Add @Sendable decorator to class.
 */
@SerialName({ name: 'CanOptimize' })
@Serializable({ generateSendable: true })
export class CanOptimize {
  @SerialName({ name: '0' })
  public p0: undefined;
  @SerialName({ name: '1' })
  public p1: null;
  @SerialName({ name: '2' })
  public p2: boolean;
  @SerialName({ name: '3' })
  public p3: number;
  @SerialName({ name: '4' })
  public p4: string;
  @SerialName({ name: '5' })
  public p5: bigint;
  @SerialName({ name: '6' })
  public p6: collections.Array<string>;
  @SerialName({ name: '7' })
  public p7: SendableModel;

  constructor(
    p0: undefined,
    p1: null,
    p2: boolean,
    p3: number,
    p4: string,
    p5: bigint,
    p6: collections.Array<string>,
    p7: SendableModel
  ) {
    this.p0 = p0;
    this.p1 = p1;
    this.p2 = p2;
    this.p3 = p3;
    this.p4 = p4;
    this.p5 = p5;
    this.p6 = p6;
    this.p7 = p7;
  }

  // By 2025-09-26, there is no TurboTrans decorator that can be applied to method.
  foo(): void {

  }

  get bar(): string {
    return '';
  }
}

@SerialName({ name: 'AnotherCanOptimize' })
@Serializable({ generateSendable: true })
export class AnotherCanOptimize extends CanOptimize {
  @SerialName({ name: '100' })
  public p100: CanOptimize;

  constructor(
    p0: undefined,
    p1: null,
    p2: boolean,
    p3: number,
    p4: string,
    p5: bigint,
    p6: collections.Array<string>,
    p7: SendableModel,
    p100: CanOptimize
  ) {
    super(p0, p1, p2, p3, p4, p5, p6, p7);
    this.p100 = p100;
  }
}

// Classes decorated with @Sendable require all their derived classes to also be decorated with @Sendable.
// This is a system-enforced constraint.
// Therefore, there is no definition like `AnotherCanOptimize2 extends SendableModel` here.

/**
 * @brief A mock external class decorator (not provided by the serialization library).
 *
 * Usage of such external decorators WILL prevent the source class from being merged with its sendable version.
 */
function ExternalClassDecorator(): ClassDecorator {
  return () => {
  };
}

/**
 * @brief A mock external property decorator (not provided by the serialization library).
 *
 * Usage of such external decorators WILL prevent the source class from being merged with its sendable version.
 */
function ExternalPropertyDecorator(): PropertyDecorator {
  return () => {
  };
}

/**
 * @brief A mock external method decorator (not provided by the serialization library).
 *
 * Usage of such external decorators WILL prevent the source class from being merged with its sendable version.
 */
function ExternalMethodDecorator(): MethodDecorator {
  return () => {
  };
}

/**
 * @brief A demonstration model that cannot be optimized (Case 1).
 *
 * This class cannot be optimized because it uses an external class decorator.
 */
@ExternalClassDecorator()
@Serializable({ generateSendable: true })
export class CannotOptimize1 {
}

/**
 * @brief A demonstration model that cannot be optimized (Case 2).
 *
 * This class cannot be optimized because it declares a generic parameter,
 * even though the generic parameter is not used in any of its properties or methods.
 */
@Serializable({ generateSendable: true })
export class CannotOptimize2<T> {
}

/**
 * @brief A demonstration model that cannot be optimized (Case 3).
 *
 * This class cannot be optimized because it uses an external property decorator.
 */
@Serializable({ generateSendable: true })
export class CannotOptimize3 {
  @ExternalPropertyDecorator()
  public p0: string;

  constructor(p0: string) {
    this.p0 = p0;
  }
}

/**
 * @brief A demonstration model that cannot be optimized (Case 4).
 *
 * This class cannot be optimized because it uses an external method decorator.
 */
@Serializable({ generateSendable: true })
export class CannotOptimize4 {
  @ExternalMethodDecorator()
  foo(): void {

  }
}

/**
 * @brief A demonstration model that cannot be optimized (Case 5).
 *
 * This class cannot be optimized because it contains a property of type `Array`,
 * which is not supported by the sendable mechanism.
 */
@Serializable({ generateSendable: true })
export class CannotOptimize5 {
  public p0: Array<string>;

  constructor(p0: Array<string>) {
    this.p0 = p0;
  }
}

/**
 * @brief A demonstration model that cannot be optimized (Case 6).
 *
 * This class cannot be optimized because its parent class is not optimizeable.
 */
@Serializable({ generateSendable: true })
export class CannotOptimize6 extends CannotOptimize5 {
  public p100: string;

  constructor(p0: Array<string>, p100: string) {
    super(p0);
    this.p100 = p100;
  }
}