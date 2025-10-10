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
import { Annotation } from '../annotation/Annotation';
import { SerialKind } from './SerialKind';

/**
 * todo by 叶宁 补充该文件的注释
 */
export interface SerialDescriptor {
  readonly serialName: string;
  readonly kind: SerialKind;
  readonly annotations: readonly Annotation[];
  readonly elementsCount: number;

  getElementName(index: number): string;

  getElementDecodingName(index: number): string;

  getElementDescriptor(index: number): SerialDescriptor;

  getElementAnnotations(index: number): readonly Annotation[];

  isElementOptional(index: number): boolean;

  /**
   * Get the index of the element with the given decoding name.
   * @param name decoding name.
   * @returns The index of the element with the given decoding name, may be `DecodedElementIndex.UNKNOWN_NAME`.
   */
  decodeElementIndex(name: string): number;

  get elementNames(): readonly string[];

  get elementDecodingNames(): readonly string[];

  get elementDescriptors(): readonly SerialDescriptor[];

}