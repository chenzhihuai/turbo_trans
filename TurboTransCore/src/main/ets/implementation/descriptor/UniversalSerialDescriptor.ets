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
import { DecodedElementIndex } from '../../interface/Decoding';
import { SerialDescriptor } from '../../interface/SerialDescriptor';
import { SerializationError } from '../../interface/SerializationError';
import { SerializationErrorCodes } from '../../interface/SerializationErrorCodes';
import { SerialKind } from '../../interface/SerialKind';
import { TurboTransError } from '../../interface/TurboTransError';
import { TurboTransLogger } from '../../interface/TurboTransLogger';

/**
 * todo by 叶宁 补充本文件注释
 * @param serialName
 * @param kind
 * @param buildAction
 * @param genericArguments
 * @returns
 */
export function buildSerialDescriptor(
  serialName: string,
  kind: SerialKind,
  buildAction: (builder: SerialDescriptorBuilder) => void = () => {
  },
  ...genericArguments: SerialDescriptor[] // fixme by 叶宁 暂时没用到耶
): SerialDescriptor {
  const builder = new SerialDescriptorBuilderImpl(serialName, kind, []);
  buildAction(builder);
  return builder.build();
}

export interface SerialDescriptorBuilder {

  element(element: ClassElement): void;

  build(): SerialDescriptor;

}

export interface ClassElement {
  readonly elementName: string;
  readonly elementDecodingName?: string;
  readonly descriptor: SerialDescriptor;

  /**
   * @default empty array.
   */
  readonly annotations?: readonly Annotation[];

  /**
   * @default false.
   * @deprecated Not useful any more.
   */
  readonly isOptional?: boolean;
}

export class SerialDescriptorBuilderImpl implements SerialDescriptorBuilder {
  private readonly serialName: string;
  private readonly kind: SerialKind;
  private readonly annotations: readonly Annotation[];
  private readonly elements: Required<ClassElement>[];
  private readonly elementNames: Set<string>;

  constructor(serialName: string, kind: SerialKind, annotations: readonly Annotation[]) {
    this.serialName = serialName;
    this.kind = kind;
    this.annotations = annotations;
    this.elements = [];
    this.elementNames = new Set<string>();
  }

  element(element: ClassElement): void {
    if (this.elementNames.has(element.elementName)) {
      const elementName = element.elementName;
      const serialName = this.serialName;
      TurboTransLogger.error(TurboTransError.DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME, elementName, serialName);
      throw new SerializationError(
        SerializationErrorCodes.DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME,
        `Element name \`${elementName}\` already exists in \`${serialName}\` serial descriptor.`
      );
    }
    this.elements.push({
      elementName: element.elementName,
      elementDecodingName: element.elementDecodingName ?? element.elementName,
      descriptor: element.descriptor,
      annotations: element.annotations ?? [],
      isOptional: element.isOptional ?? false
    });
    this.elementNames.add(element.elementName);
  }

  build(): SerialDescriptor {
    return new UniversalSerialDescriptor(this.serialName, this.kind, this.annotations, this.elements);
  }
}

class UniversalSerialDescriptor implements SerialDescriptor {
  readonly serialName: string;
  readonly kind: SerialKind;
  readonly annotations: readonly Annotation[];
  private readonly elements: readonly Required<ClassElement>[];
  readonly elementsCount: number;
  private readonly name2Index: ReadonlyMap<string, number>;
  private readonly _elementNames: readonly string[];
  private readonly _elementDecodingNames: readonly string[];
  private readonly _elementDescriptors: readonly SerialDescriptor[];

  constructor(
    serialName: string,
    kind: SerialKind,
    annotations: readonly Annotation[],
    elements: readonly Required<ClassElement>[]
  ) {
    this.serialName = serialName;
    this.kind = kind;
    this.annotations = annotations;
    this.elements = elements;
    this.elementsCount = this.elements.length;
    this.name2Index = this.buildName2Index(this.elements);
    this._elementNames = this.elements.map(element => element.elementName);
    this._elementDecodingNames = this.elements.map(element => element.elementDecodingName);
    this._elementDescriptors = this.elements.map(element => element.descriptor);
  }

  private buildName2Index(elements: readonly Required<ClassElement>[]): ReadonlyMap<string, number> {
    return elements.reduce(
      (map, element, index) => {
        map.set(element.elementName, index);
        return map;
      },
      new Map<string, number>()
    );
  }

  getElementName(index: number): string {
    // this._elementNames is a little bit faster than this.elementNames.
    return this._elementNames[index];
  }

  getElementDecodingName(index: number): string {
    // this._elementDecodingNames is a little bit faster than this.elementDecodingNames.
    return this._elementDecodingNames[index];
  }

  getElementDescriptor(index: number): SerialDescriptor {
    return this.elements[index].descriptor;
  }

  getElementAnnotations(index: number): readonly Annotation[] {
    return this.elements[index].annotations;
  }

  isElementOptional(index: number): boolean {
    return this.elements[index].isOptional;
  }

  decodeElementIndex(name: string): number {
    return this.name2Index.get(name) ?? DecodedElementIndex.UNKNOWN_NAME;
  }

  get elementNames(): readonly string[] {
    return this._elementNames;
  }

  get elementDecodingNames(): readonly string[] {
    return this._elementDecodingNames;
  }

  get elementDescriptors(): readonly SerialDescriptor[] {
    return this._elementDescriptors;
  }
}