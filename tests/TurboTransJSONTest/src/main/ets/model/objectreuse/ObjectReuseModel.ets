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
import { BooleanSerializer, Serializable, SerialName, Transient } from '@hadss/turbo-trans-core';

/**
 * @brief A set of demo models for testing object reuse rule implementation.
 * - Including several reusable classes and non-reusable classes.
 * - To verify conditions under which source objects can be reused.
 */
@Serializable()
export class CanObjectReuse1 {
  // Although this property is @Serializable decorated,
  // but no `with` parameter is assigned, thus the class remains object-reusable.
  @Serializable()
  public p0: boolean;
  public p1: number;
  public p2: string;
  public p3: bigint;

  constructor(p0: boolean, p1: number, p2: string, p3: bigint) {
    this.p0 = p0;
    this.p1 = p1;
    this.p2 = p2;
    this.p3 = p3;
  }
}

@Serializable()
export class CanObjectReuse2 extends CanObjectReuse1 {
  // Although this property is @Serializable decorated,
  // but no `with` parameter is assigned, thus the class remains object-reusable.
  @Serializable()
  public p100: boolean = false;
  public p101: number = 0;
  public p102: string = '';
  public p103: bigint = 0n;

  constructor(
    p0: boolean,
    p1: number,
    p2: string,
    p3: bigint,
  ) {
    super(p0, p1, p2, p3);
  }
}

/**
 * @brief A demonstration model that cannot be object reused (Case 1).
 *
 * This class CANNOT be reused because it owns `undefined` type property.
 */
@Serializable()
export class CannotObjectReuse1 {
  public p0: undefined;

  constructor(p0: undefined) {
    this.p0 = p0;
  }
}

/**
 * @brief A demonstration model that cannot be object reused (Case 2).
 *
 * This class CANNOT be reused because it owns `null` type property.
 */
@Serializable()
export class CannotObjectReuse2 {
  public p0: null;

  constructor(p0: null) {
    this.p0 = p0;
  }
}

/**
 * @brief A demonstration model that cannot be object reused (Case 3).
 *
 * This class CANNOT be reused because it owns union type property.
 */
@Serializable()
export class CannotObjectReuse3 {
  public p0: boolean | string;

  constructor(p0: boolean | string) {
    this.p0 = p0;
  }
}

/**
 * @brief A demonstration model that cannot be object reused (Case 4).
 *
 * This class CANNOT be reused because it owns @Transient decorated property.
 */
@Serializable()
export class CannotObjectReuse4 {
  @Transient()
  public p0: boolean = false;
}

/**
 * @brief A demonstration model that cannot be object reused (Case 5).
 *
 * This class CANNOT be reused because it owns @SerialName decorated property.
 */
@Serializable()
export class CannotObjectReuse5 {
  @SerialName({ name: 'alias' })
  public p0: boolean;

  constructor(p0: boolean) {
    this.p0 = p0;
  }
}

/**
 * @brief A demonstration model that cannot be object reused (Case 6).
 *
 * This class cannot be reused because it owns @Serializable decorated property (with `with` parameter assigned).
 */
@Serializable()
export class CannotObjectReuse6 {
  @Serializable({ with: BooleanSerializer.INSTANCE })
  public p0: boolean;

  constructor(p0: boolean) {
    this.p0 = p0;
  }
}

/**
 * @brief A demonstration model that cannot be object reused (Case 7).
 *
 * This class cannot be reused because it is @ObservedV2 decorated.
 */
@ObservedV2
@Serializable()
export class CannotObjectReuse7 {
  public p0: boolean;

  constructor(p0: boolean) {
    this.p0 = p0;
  }
}