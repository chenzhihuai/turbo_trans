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
import { Decoder } from '../../../interface/Decoding';
import { Encoder } from '../../../interface/Encoding';
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { Serializer } from '../../../interface/Serializer';

/**
 * @brief Basic Serializer for array like types.
 * @param <Collection> The type of the collection.
 * @param <Element> The type of the element.
 */
export abstract class ArrayLikeSerializer<Collection, Element> extends Serializer<Collection> {
  private readonly elementSerializer: Serializer<Element>;
  abstract readonly serialDescriptor: SerialDescriptor;

  constructor(elementSerializer: Serializer<Element>) {
    super();
    this.elementSerializer = elementSerializer;
  }

  serialize(encoder: Encoder, value: Collection): void {
    encoder.encodeCollection(this.serialDescriptor, this.getCollectionSize(value), compositeEncoder => {
      const iterable = this.getIterable(value);
      let index = 0;
      for (const element of iterable) {
        compositeEncoder.encodeSerializableElement(this.serialDescriptor, index++, this.elementSerializer, element);
      }
    });
  }

  /**
   * Get the size of the collection.
   * @param collection The collection.
   * @returns The size of the collection.
   */
  protected abstract getCollectionSize(collection: Collection): number;

  /**
   * Get the iterable of the collection.
   * @param collection The collection.
   * @returns The iterable of the collection.
   */
  protected abstract getIterable(collection: Collection): Iterable<Element>;

  deserialize(decoder: Decoder): Collection {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
      const size = compositeDecoder.decodeCollectionSize(this.serialDescriptor);
      const result: Collection = this.newCollection();
      for (let i = 0; i < size; i++) {
        const item = compositeDecoder.decodeSerializableElement(this.serialDescriptor, i, this.elementSerializer);
        this.push(result, item);
      }
      return result;
    });
  }

  /**
   * Create a new collection.
   * @returns The new collection.
   */
  protected abstract newCollection(): Collection;

  /**
   * Push an item to the collection.
   * @param collection The collection.
   * @param item The item.
   */
  protected abstract push(collection: Collection, item: Element);
}