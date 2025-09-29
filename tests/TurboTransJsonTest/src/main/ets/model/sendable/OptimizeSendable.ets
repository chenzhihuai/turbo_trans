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
import { Serializable } from '@hadss/hmserialization-core';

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
// @SerialName({ name: 'CanOptimize' })
// @Serializable({ generateSendable: true })
// export class CanOptimize {
//   @SerialName({ name: '0' })
//   p0: undefined;
//   @SerialName({ name: '1' })
//   p1: null;
//   @SerialName({ name: '2' })
//   p2: boolean;
//   @SerialName({ name: '3' })
//   p3: number;
//   @SerialName({ name: '4' })
//   p4: string;
//   @SerialName({ name: '5' })
//   p5: bigint;
//   // @SerialName({ name: '6' })
//   // p6: collections.Array<string>;
//   @SerialName({ name: '7' })
//   p7: SendableModel;
//
//   constructor(
//     p0: undefined,
//     p1: null,
//     p2: boolean,
//     p3: number,
//     p4: string,
//     p5: bigint,
//     // p6: collections.Array<string>,
//     p7: SendableModel
//   ) {
//     this.p0 = p0;
//     this.p1 = p1;
//     this.p2 = p2;
//     this.p3 = p3;
//     this.p4 = p4;
//     this.p5 = p5;
//     // this.p6 = p6;
//     this.p7 = p7;
//   }
//
//   // By 2025-09-26, there is no TurboTrans decorator that can be applied to method.
//   foo(): void {
//
//   }
//
//   get bar(): string {
//     return '';
//   }
// }
//
// @SerialName({ name: 'AnotherCanOptimize' })
// @Serializable({ generateSendable: true })
// export class AnotherCanOptimize extends CanOptimize {
//   @SerialName({ name: '100' })
//   p100: CanOptimize;
//
//   constructor(
//     p0: undefined,
//     p1: null,
//     p2: boolean,
//     p3: number,
//     p4: string,
//     p5: bigint,
//     // p6: collections.Array<string>,
//     p7: SendableModel,
//     p100: CanOptimize
//   ) {
//     super(p0, p1, p2, p3, p4, p5, /*p6,*/ p7);
//     this.p100 = p100;
//   }
// }

function ExternalClassDecorator(): ClassDecorator {
  return () => {
  };
}

function ExternalPropertyDecorator(): PropertyDecorator {
  return () => {
  };
}

function ExternalMethodDecorator(): MethodDecorator {
  return () => {
  };
}

@ExternalClassDecorator()
@Serializable({ generateSendable: true, deserializationMode: 'coarse' })
export class CannotOptimize1 {
}

// @Serializable({ generateSendable: true })
// export class CannotOptimize2<T> {
// }

// @Serializable({ generateSendable: true })
// export class CannotOptimize3 {
//   @ExternalPropertyDecorator()
//   p0: string;
//
//   constructor(p0: string) {
//     this.p0 = p0;
//   }
// }

// @Serializable({ generateSendable: true })
// export class CannotOptimize4 {
//   @ExternalMethodDecorator()
//   foo(): void {
//
//   }
// }
//
// @Serializable({ generateSendable: true })
// export class CannotOptimize5 {
//   p0: Date;
//
//   constructor(p0: Date) {
//     this.p0 = p0;
//   }
// }


// @Serializable({ generateSendable: true })
// export class CannotOptimize6 {
//   p0: Array<string>;
//
//   constructor(p0: Array<string>) {
//     this.p0 = p0;
//   }
// }

// @Serializable({ generateSendable: true })
// export class CannotOptimize7 {
//   p0: Person;
//
//   constructor(p0: Person) {
//     this.p0 = p0;
//   }
// }

// @Serializable({ generateSendable: true })
// export class CannotOptimize8 extends CannotOptimize6 {
//   p100: string;
//
//   constructor(p0: Array<string>, p100: string) {
//     super(p0);
//     this.p100 = p100;
//   }
// }