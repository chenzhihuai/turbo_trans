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
import { Serializer } from './Serializer';

/**
 * @brief Abstract base class for creating serializers for a specific type, especially useful for generic types.
 *
 * Serves as a factory for producing Serializer instances, handling type-specific configuration
 * and generic type parameters through provided serializers for generic parameters.
 * @param { T } - The target type for which this factory creates serializers.
 */
export abstract class SerializerFactory<T> {
  /**
   * Identifies this as a factory entry type, used for type discrimination.
   */
  public readonly entryType = 'factory';
  /**
   * The canonical name used to identify this factory and its associated type.
   */
  abstract readonly serialName: string;

  /**
   * Creates a serializer instance for the target type, optionally using serializers for generic type arguments.
   *
   * For generic types, this method accepts serializers for each generic parameter and combines them
   * to create a specialized serializer for the specific instantiation of the generic type.
   * @param { Serializer<ESObject>[] } genericArgumentsSerializers - Serializers for generic type parameters,
   * if applicable.
   * @returns { Serializer<T> } A serializer instance for type `T`.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   */
  abstract getSerializer(...genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<T>;
}
