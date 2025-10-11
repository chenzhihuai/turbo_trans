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
import { SerialKind, StructureKind } from '../../interface/SerialKind';

/**
 * @brief Base Serial descriptor for map like types.
 */
export abstract class MapLikeSerialDescriptor implements SerialDescriptor {
  readonly serialName: string;
  readonly kind: SerialKind;
  readonly elementsCount: number;
  readonly annotations: readonly Annotation[];
  readonly keyDescriptor: SerialDescriptor;
  readonly valueDescriptor: SerialDescriptor;

  constructor(serialName: string, keyDescriptor: SerialDescriptor, valueDescriptor: SerialDescriptor) {
    this.serialName = serialName;
    this.kind = StructureKind.MAP;
    this.elementsCount = 2;
    this.annotations = [];
    this.keyDescriptor = keyDescriptor;
    this.valueDescriptor = valueDescriptor;
  }

  getElementName(index: number): string {
    this.verifyIndex(index);
    return index.toString();
  }

  getElementDecodingName(index: number): string {
    return this.getElementName(index);
  }

  private verifyIndex(index: number): void {
    if (index !== 0 && index !== 1) {
      throw new Error(`Map like descriptor ${this.serialName} has just two element.`);
    }
  }

  getElementDescriptor(index: number): SerialDescriptor {
    this.verifyIndex(index);
    return index === 0 ? this.keyDescriptor : this.valueDescriptor;
  }

  getElementAnnotations(index: number): readonly Annotation[] {
    this.verifyIndex(index);
    return [];
  }

  isElementOptional(index: number): boolean {
    this.verifyIndex(index);
    return false;
  }

  decodeElementIndex(name: string): number {
    if (name !== '0' && name !== '1') {
      throw new Error(`Map like descriptor ${this.serialName} has just two element, and elment name equals its index in content, thus the only valid element name is "0" and "1".`);
    }
    return Number.parseInt(name);
  }

  get elementNames(): readonly string[] {
    return ['0', '1'];
  }

  get elementDecodingNames(): readonly string[] {
    return this.elementNames;
  }

  get elementDescriptors(): readonly SerialDescriptor[] {
    return [this.keyDescriptor, this.valueDescriptor];
  }
}