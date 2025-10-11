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
import { Annotation } from '../../annotation/Annotation';
import { SerialDescriptor } from '../../interface/SerialDescriptor';
import { PrimitiveKind, SerialKind } from '../../interface/SerialKind';

/**
 * @brief Serial descriptor for primitive types.
 */
export class PrimitiveSerialDescriptor implements SerialDescriptor {
  readonly serialName: string;
  readonly kind: SerialKind;
  readonly elementsCount: number;
  readonly annotations: readonly Annotation[];

  constructor(serialName: string, kind: PrimitiveKind) {
    this.serialName = serialName;
    this.kind = kind;
    this.elementsCount = 0;
    this.annotations = [];
  }

  getElementName(_index: number): string {
    return this.throwError();
  }

  getElementDecodingName(_index: number): string {
    return this.throwError();
  }

  getElementDescriptor(_index: number): SerialDescriptor {
    return this.throwError();
  }

  getElementAnnotations(_index: number): readonly Annotation[] {
    return this.throwError();
  }

  isElementOptional(_index: number): boolean {
    return this.throwError();
  }

  decodeElementIndex(_name: string): number {
    return this.throwError();
  }

  get elementNames(): readonly string[] {
    return this.throwError();
  }

  get elementDecodingNames(): readonly string[] {
    return this.throwError();
  }

  get elementDescriptors(): readonly SerialDescriptor[] {
    return this.throwError();
  }

  private throwError(): never {
    throw new Error(`Primitive descriptor ${this.serialName} does not have elements`);
  }
}