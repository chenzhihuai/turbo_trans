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
import { DecodedElementIndex } from '../../interface/Decoding';
import { SerialDescriptor } from '../../interface/SerialDescriptor';
import { SerializationError } from '../../interface/SerializationError';
import { SerializationErrorCodes } from '../../interface/SerializationErrorCodes';
import { SerialKind } from '../../interface/SerialKind';
import { TurboTransError } from '../../interface/TurboTransError';
import { TurboTransLogger } from '../../interface/TurboTransLogger';
import { Lazy } from '../../util/Lazy';

/**
 * Builds a universal serial descriptor.
 *
 * Note: This method is NOT intended to be used directly. If you find yourself using it, this is typically an error.
 * You should prefer using `buildClassSerialDescriptor` instead.
 *
 * @param { string } serialName - The unique name identifying the type in the serialization context.
 * @param { SerialKind } kind - The kind of serialization .
 * @param { (builder: SerialDescriptorBuilder) => void } buildAction - A function that configures the descriptor
 * using a `SerialDescriptorBuilder`.
 * @returns { SerialDescriptor } A constructed `SerialDescriptor` instance.
 * @see { buildClassSerialDescriptor } - Preferred method for building class-specific serial descriptors.
 */
export function buildSerialDescriptor(
  serialName: string,
  kind: SerialKind,
  buildAction: (builder: SerialDescriptorBuilder) => void = () => {
  }
): SerialDescriptor {
  const builder = new SerialDescriptorBuilderImpl(serialName, kind);
  buildAction(builder);
  return builder.build();
}

/**
 * @brief Universal serial descriptor building.
 */
export interface SerialDescriptorBuilder {

  /**
   * Adds an element to the serial descriptor.
   *
   * Each element represents a property of the type being described. For elements with names
   * that are non-negative integer strings (e.g., "0", "123"), the `elementDecodingName` property
   * should be explicitly set using `fixNonNegativeIntegerElementName` method to ensure proper
   * decoding behavior.
   *
   * @param { ClassElement } element - The class element to add to the descriptor.
   * @throws { SerializationError } 1005 - Duplicated serial descriptor element name detected during registration.
   * @see { ClassElement } for element properties.
   * @see { Serializer.fixNonNegativeIntegerElementName } for handling numeric element names.
   */
  element(element: ClassElement): void;

  /**
   * Finalizes and constructs the `SerialDescriptor`.
   *
   * @returns { SerialDescriptor } The built `SerialDescriptor` instance.
   */
  build(): SerialDescriptor;

}

/**
 * @brief Represents an element (field/property) within a serializable class's descriptor.
 *
 * Contains metadata about how a specific element should be serialized and deserialized.
 */
export interface ClassElement {
  /**
   * The name of the element used during serialization.
   *
   * For non-negative integer strings (e.g., "42"), this may need a corresponding `elementDecodingName`
   * to ensure correct deserialization.
   */
  readonly elementName: string;

  /**
   * Optional alternative name used during deserialization.
   *
   * Required when `elementName` is a non-negative integer string (e.g., "0", "123"). In such cases,
   * this property must be set using `Serializer.fixNonNegativeIntegerElementName` to prevent parsing issues.
   *
   * For all other cases, this property is optional. If omitted, the library will default to using
   * `elementName` during deserialization.
   *
   * @see { Serializer.fixNonNegativeIntegerElementName } - Method for properly handling numeric element names.
   */
  readonly elementDecodingName?: string;

  /**
   * The serial descriptor for the element's type.
   *
   * Describes the structure of this element, allowing nested serialization.
   *
   * This property may be either a direct `SerialDescriptor` instance or
   * a lazy-initialized `Lazy<SerialDescriptor>` instance.
   */
  readonly descriptor: SerialDescriptor | Lazy<SerialDescriptor>;
}

export class SerialDescriptorBuilderImpl implements SerialDescriptorBuilder {
  private readonly serialName: string;
  private readonly kind: SerialKind;
  private readonly elements: Required<ClassElement>[];
  private readonly elementNames: Set<string>;

  constructor(serialName: string, kind: SerialKind) {
    this.serialName = serialName;
    this.kind = kind;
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
    });
    this.elementNames.add(element.elementName);
  }

  build(): SerialDescriptor {
    return new UniversalSerialDescriptor(this.serialName, this.kind, this.elements);
  }
}

class UniversalSerialDescriptor implements SerialDescriptor {
  public readonly serialName: string;
  public readonly kind: SerialKind;
  private readonly elements: readonly Required<ClassElement>[];
  public readonly elementsCount: number;
  private readonly name2Index: ReadonlyMap<string, number>;
  private readonly _elementNames: readonly string[];
  private readonly _elementDecodingNames: readonly string[];
  private readonly _singleElementDescriptors: (SerialDescriptor | undefined)[];
  private _allElementDescriptors: readonly SerialDescriptor[] | undefined;

  constructor(
    serialName: string,
    kind: SerialKind,
    elements: readonly Required<ClassElement>[]
  ) {
    this.serialName = serialName;
    this.kind = kind;
    this.elements = elements;
    this.elementsCount = this.elements.length;
    this.name2Index = this.buildName2Index(this.elements);
    this._elementNames = this.elements.map(element => element.elementName);
    this._elementDecodingNames = this.elements.map(element => element.elementDecodingName);
    this._singleElementDescriptors = new Array(this.elementsCount);
    this._allElementDescriptors = undefined;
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
    this.inflateElementDescriptor(index);
    return this._singleElementDescriptors[index]!;
  }

  private inflateElementDescriptor(index: number): void {
    if (this._singleElementDescriptors[index] !== undefined) {
      return;
    }
    const descriptor: SerialDescriptor | Lazy<SerialDescriptor> = this.elements[index].descriptor;
    this._singleElementDescriptors[index] = (descriptor as object)['serialName'] === undefined ?
      (descriptor as Lazy<SerialDescriptor>).getValue() : descriptor as SerialDescriptor;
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
    if (this._allElementDescriptors === undefined) {
      const result = new Array<SerialDescriptor>(this.elementsCount);
      for (let i = 0; i < this.elementsCount; i++) {
        result[i] = this.getElementDescriptor(i);
      }
      this._allElementDescriptors = result;
    }
    return this._allElementDescriptors;
  }
}