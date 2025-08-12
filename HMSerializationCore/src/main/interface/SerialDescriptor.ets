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

type Annotation = object; // FIXME by 叶宁 尚不明确装饰器在运行时应该怎么表示，待明确

/**
 * todo by 叶宁 补充该文件的注释
 */
export interface SerialDescriptor {
  readonly serialName: string;
  readonly kind: SerialKind;
  readonly elementsCount: number;
  readonly annotations: Annotation[];

  getElementName(index: number): string;

  getElementIndex(name: string): number;

  getElementAnnotations(index: number): Annotation[];

  getElementDescriptor(index: number): SerialDescriptor;

  isElementOptional(index: number): boolean;

  get ElementNames(): string[];

  get elementDescriptors(): SerialDescriptor[];

}