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
import { SerialKind } from './SerialKind';

/**
 * @brief Defines a metadata descriptor that describes the structure of serializable data.
 *
 * This interface provides metadata about serialized data structures, including element names,
 * their types, and structural properties. It serves as a guide for serialization and deserialization
 * processes to correctly handle data formatting and type conversions.
 */
export interface SerialDescriptor {
  /**
   * The canonical name used to identify this serializable structure during serialization and deserialization.
   */
  readonly serialName: string;

  /**
   * The kind of the serializable structure (e.g., object, enum, array, etc.).
   */
  readonly kind: SerialKind;

  /**
   * The total number of elements in this serializable structure.
   *
   * This refers to the number of structural elements in the type, not elements in a traditional collection sense:
   * - For example, a class with 3 properties typically has 3 elements.
   * - For array types, the element count is 1 (representing the array's element type),
   *   not the number of items in the array.
   * - For Map types, the element count is 2 (representing key and value types), not the number of entries in the Map.
   */
  readonly elementsCount: number;

  /**
   * Retrieves the canonical name of the element at the specified index.
   * @param { number } index - The index of the element to retrieve the name for.
   * @returns { string } The canonical name of the element.
   */
  getElementName(index: number): string;

  /**
   * Retrieves the decoding name of the element at the specified index, used during deserialization.
   *
   * Typically, the name used for serialization and deserialization should be the same. However, in certain scenarios,
   * the decoding name may need to be adjusted. For example, when the property name is a non-negative integer string,
   * a different decoding name might be used to ensure proper deserialization handling.
   *
   * @param { number } index - The index of the element to retrieve the decoding name for.
   * @returns { string } The decoding name of the element.
   */
  getElementDecodingName(index: number): string;

  /**
   * Retrieves the nested SerialDescriptor for the element at the specified index.
   * @param { number } index - The index of the element to retrieve the descriptor for.
   * @returns { SerialDescriptor } The SerialDescriptor of the element.
   */
  getElementDescriptor(index: number): SerialDescriptor;

  /**
   * Gets the index of the element with the given decoding name.
   * @param { string } name - The decoding name to look up.
   * @returns The index of the element with the given decoding name, or `DecodedElementIndex.UNKNOWN_NAME`
   * if no such element exists.
   */
  decodeElementIndex(name: string): number;

  /**
   * A read-only array containing the canonical names of all elements in order.
   */
  get elementNames(): readonly string[];

  /**
   * A read-only array containing the decoding names of all elements in order.
   */
  get elementDecodingNames(): readonly string[];

  /**
   * A read-only array containing the SerialDescriptors of all elements in order.
   */
  get elementDescriptors(): readonly SerialDescriptor[];
}
