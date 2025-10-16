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
import {
  SerializersModuleBuilderImpl
} from '../implementation/serializersmodule/SerializersModuleBuilderImpl';
import { SerializersModuleImpl } from '../implementation/serializersmodule/SerializersModuleImpl';
import { DeserializeStrategy, Serializer, SerializeStrategy } from './Serializer';
import { SerializerEntry } from './SerializerEntry';
import { ClassKey, FixedTypeKey, TypeKey, UnionTypeKey } from './TypeKey';

/**
 * @brief A module that manages and provides access to serializers for various types.
 *
 * This interface acts as a central registry and resolver for serializers, handling
 * different type scenarios including contextual, polymorphic, and union types.
 * It provides methods to retrieve appropriate serializers/deserializers based on
 * type keys and other contextual information.
 */
export interface SerializersModule {

  /**
   * Resolves a serializer for a specific type using its type key.
   * @param { T } - The type for which to resolve a serializer.
   * @param { TypeKey<T> } typeKey - The type key identifying the target type.
   * @returns { Serializer<T> } A serializer capable of handling type `T`.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   */
  resolveSerializer<T>(typeKey: TypeKey<T>): Serializer<T>;

  /**
   * Retrieves a contextual serializer for a generic type.
   *
   * Used for types that depend on generic parameters, combining a fixed type definition
   * with specific generic type parameters to create a specialized serializer.
   * @param { T } - The target type for the serializer.
   * @param { FixedTypeKey<T> } fixedTypeKey - The fixed base type key.
   * @param { readonly TypeKey<ESObject>[] } genericTypes - The type keys for generic parameters.
   * @returns { Serializer<T> } A contextual serializer for the specific type instantiation.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   */
  getContextual<T>(
    fixedTypeKey: FixedTypeKey<T>,
    genericTypes: readonly TypeKey<ESObject>[]
  ): Serializer<T>;

  /**
   * Retrieves a concrete serializer for a polymorphic type based on the actual value.
   *
   * Determines the appropriate serializer for a specific derived type in a polymorphic
   * hierarchy, using the runtime value to identify the concrete type.
   * @param { T } - The base type of the polymorphic hierarchy.
   * @param { ClassKey<T> } baseClassKey - The class key for the base type.
   * @param { readonly TypeKey<ESObject>[] } genericTypes - The type keys for generic arguments.
   * @param { T } value - The actual value to serialize, used to determine the concrete type.
   * @returns { SerializeStrategy<T> } A serializer for the concrete type of the value.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1300 - Sub type is not registered within the scope of polymorphic root type.
   * @throws { SerializationError } 1301 - Cannot add polymorphic type mark on non-object serialized data
   * during serialization.
   * @throws { SerializationError } 1304 - Polymorphic type mark is not valid.
   */
  getConcretePolymorphicSerializer<T>(
    baseClassKey: ClassKey<T>,
    genericTypes: readonly TypeKey<ESObject>[],
    value: T
  ): SerializeStrategy<T>;

  /**
   * Retrieves a concrete deserializer for a polymorphic type based on a serial name.
   *
   * Determines the appropriate deserializer for a specific derived type in a polymorphic
   * hierarchy, using the serial name from the serialized data.
   * @param { T } - The base type of the polymorphic hierarchy.
   * @param { ClassKey<T> } baseClassKey - The class key for the base type.
   * @param { readonly TypeKey<ESObject>[] } genericTypes - The type keys for generic parameters.
   * @param { string } serialName - The serial name identifying the concrete type.
   * @returns { DeserializeStrategy<T> } A deserializer for the concrete type.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1300 - Sub type is not registered within the scope of polymorphic root type.
   */
  getConcretePolymorphicDeserializer<T>(
    baseClassKey: ClassKey<T>,
    genericTypes: readonly TypeKey<ESObject>[],
    serialName: string
  ): DeserializeStrategy<T>;

  /**
   * Retrieves a concrete serializer for a union type based on the actual value.
   *
   * Determines the appropriate serializer for the specific member type of a union
   * that matches the runtime value.
   * @param { T } - The union type.
   * @param { UnionTypeKey<T> } unionTypeKey - The type key for the union type.
   * @param { T } value - The actual value to serialize, used to determine the union member type.
   * @returns { SerializeStrategy<T> } A serializer for the specific union member type.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1400 - Invalid union type value detected during serialization or deserialization.
   * By now, we can only handle primitive type and non-generic class type.
   * @throws { SerializationError } 1401 - Cannot process with any member of the union type
   * during serialization or deserialization.
   */
  getConcreteUnionTypeSerializer<T>(unionTypeKey: UnionTypeKey<T>, value: T): SerializeStrategy<T>;

  /**
   * Retrieves a concrete deserializer for a union type based on a serial name.
   *
   * Determines the appropriate deserializer for the specific member type of a union
   * identified by the serial name from the serialized data.
   * @param { T } - The union type.
   * @param { UnionTypeKey<T> } unionTypeKey - The type key for the union.
   * @param { string } serialName - The serial name identifying the union member type.
   * @returns { DeserializeStrategy<T> } A deserializer for the specific union member type.
   * @throws { SerializationError } 1003 - Insufficient type information for generic parameters.
   * @throws { SerializationError } 1004 - The serializer entry for specific type is not registered.
   * @throws { SerializationError } 1401 - Cannot process with any member of the union type
   * during serialization or deserialization.
   * @throws { SerializationError } 1403 - Serializer entry for union type mark value is not registered.
   * @throws { SerializationError } 1404 - Cannot deserialize union type mark value's corresponding type via union type.
   */
  getConcreteUnionTypeDeserializer<T>(
    unionTypeKey: UnionTypeKey<T>,
    serialName: string,
  ): DeserializeStrategy<T>;

  /**
   * Dumps the configuration of this module into a builder, allowing for module composition.
   * @param { SerializersModuleBuilder } builder - The builder to receive the module's configuration.
   */
  dumpTo(builder: SerializersModuleBuilder): void;

}

/**
 * @brief A builder interface for constructing `SerializersModule` instances.
 *
 * Provides methods to configure and assemble a `SerializersModule` by defining
 * contextual serializers, polymorphic type relationships, and including other modules.
 */
export interface SerializersModuleBuilder {

  /**
   * Registers a contextual serializer entry.
   * @param { T } - The type for which to register a contextual serializer.
   * @param { FixedTypeKey<T> } fixedTypeKey - The fixed type key to associate with the serializer.
   * @param { SerializerEntry<T> } entry - The serializer entry.
   */
  contextual<T>(fixedTypeKey: FixedTypeKey<T>, entry: SerializerEntry<T>): void;

  /**
   * Registers a polymorphic relationship between a base class and a derived class.
   *
   * Establishes that the derived class is part of the polymorphic hierarchy rooted at the base class.
   * @param { T } - The base class type.
   * @param { U } - The derived class type, which extends `T`.
   * @param { ClassKey<T> } baseClassKey - The class key for the base class.
   * @param { ClassKey<U> } derivedClassKey - The class key for the derived class.
   */
  polymorphic<T, U extends T>(baseClassKey: ClassKey<T>, derivedClassKey: ClassKey<U>): void;

  /**
   * Includes another `SerializersModule` into the current configuration.
   *
   * Allows for module composition by merging the configuration of another module.
   * @param { SerializersModule } module - The module to include.
   */
  include(module: SerializersModule): void;

  /**
   * Builds and returns a new `SerializersModule` instance based on the configuration.
   * @returns { SerializersModule } The constructed `SerializersModule`.
   * @throws { SerializationError } 1001 - Duplicated serial name detected during registration.
   */
  build(): SerializersModule;

}

/**
 * Creates a new `SerializersModule` using a builder function.
 * @param { (builder: SerializersModuleBuilder) => void } buildAction - A function that configures the module
 * through the builder.
 * @returns { SerializersModule } The constructed `SerializersModule`.
 */
export function serializersModule(buildAction: (builder: SerializersModuleBuilder) => void): SerializersModule {
  const builder: SerializersModuleBuilder = new SerializersModuleBuilderImpl();
  buildAction(builder);
  return builder.build();
}

/**
 * Returns an empty SerializersModule with no registered serializers.
 * @returns { SerializersModule } An empty SerializersModule instance.
 */
export function emptySerializersModule(): SerializersModule {
  return EMPTY_SERIALIZERS_MODULE;
}

const EMPTY_SERIALIZERS_MODULE = new SerializersModuleImpl(new Map(), new Map());