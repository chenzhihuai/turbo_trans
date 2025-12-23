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

/**
 * @brief Model1.
 * Demonstrates:
 *   1、return object itself when encoding very simple object:
 *     - All properties are basic type.
 *     - No `undefined` type property.
 *     - No union type property.
 *     - No @Transient annotation.
 *     - No @SerialName property.
 */
@Serializable()
export class Model1 {
  public p0: null;
  public p1: boolean;
  public p2: number;
  public p3: string;
  public p4: bigint;

  constructor(
    p0: null,
    p1: boolean,
    p2: number,
    p3: string,
    p4: bigint
  ) {
    this.p0 = p0;
    this.p1 = p1;
    this.p2 = p2;
    this.p3 = p3;
    this.p4 = p4;
  }
}
