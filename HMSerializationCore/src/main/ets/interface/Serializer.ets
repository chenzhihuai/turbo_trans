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
import { InternalConstants } from '../InternalConstants';
import { Decoder } from './Decoding';
import { Encoder } from './Encoding';
import { SerialDescriptor } from './SerialDescriptor';

/**
 * todo by 叶宁 补充该文件的注释
 */
export abstract class Serializer<T> implements SerializeStrategy<T>, DeserializeStrategy<T> {
  readonly entryType = 'serializer';
  abstract readonly serialName: string;
  abstract readonly serialDescriptor: SerialDescriptor;

  abstract serialize(encoder: Encoder, value: T): ESObject;

  abstract deserialize(decoder: Decoder, plain: ESObject): T;

  /**
   * Utility method used to fix non-negative integer element names.
   * @param elementName non-negative integer element name.
   * @returns fixed element name.
   */
  protected fixNonNegativeIntegerElementName(elementName: string): string {
    return `${InternalConstants.NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX}${elementName}`;
  }
}

export interface SerializeStrategy<T> {
  readonly serialDescriptor: SerialDescriptor;

  serialize(encoder: Encoder, value: T): ESObject;
}

export interface DeserializeStrategy<T> {
  readonly serialDescriptor: SerialDescriptor;

  deserialize(decoder: Decoder, plain: ESObject): T;
}

