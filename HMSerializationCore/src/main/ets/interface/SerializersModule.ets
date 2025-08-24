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
} from '../implementation/production/serializersmodule/SerializersModuleBuilderImpl';
import { SerializersModuleImpl } from '../implementation/production/serializersmodule/SerializersModuleImpl';
import { DeserializeStrategy, Serializer, SerializeStrategy } from './Serializer';
import { SerializerEntry } from './SerializerEntry';
import { ClassKey, FixedTypeKey, TypeKey, UnionTypeKey } from './TypeKey';

/**
 * todo by 叶宁 补充注释
 */
export interface SerializersModule {

  resolveSerializer<T>(typeKey: TypeKey<T>): Serializer<T>;

  getContextual<T>(
    fixedTypeKey: FixedTypeKey<T>,
    genericTypes: readonly TypeKey<ESObject>[]
  ): Serializer<T>;

  getConcretePolymorphicSerializer<T>(
    baseClassKey: ClassKey<T>,
    value: T,
    genericTypes: readonly TypeKey<ESObject>[]
  ): SerializeStrategy<T>;

  getConcretePolymorphicDeserializer<T>(
    baseClassKey: ClassKey<T>,
    serialName: string,
    genericTypes: readonly TypeKey<ESObject>[]
  ): DeserializeStrategy<T>;

  getConcreteUnionTypeSerializer<T>(unionTypeKey: UnionTypeKey<T>, value: T): SerializeStrategy<T>;

  getConcreteUnionTypeDeserializer<T>(unionTypeKey: UnionTypeKey<T>, serialName: string): DeserializeStrategy<T>;

  getSerialName(typeKey: TypeKey<ESObject>): string | undefined;

  fromSerialName<T>(serialName: string): TypeKey<T> | undefined;

  dumpTo(builder: SerializersModuleBuilder): void;

}

export interface SerializersModuleBuilder {

  contextual<T>(fixedTypeKey: FixedTypeKey<T>, entry: SerializerEntry<T>): void;

  polymorphic<T, U extends T>(baseClassKey: ClassKey<T>, derivedClassKey: ClassKey<U>): void;

  include(module: SerializersModule): void;

  build(): SerializersModule;

}

export function serializersModule(buildAction: (builder: SerializersModuleBuilder) => void): SerializersModule {
  const builder: SerializersModuleBuilder = new SerializersModuleBuilderImpl();
  buildAction(builder);
  return builder.build();
}

export function emptySerializersModule(): SerializersModule {
  return EMPTY_SERIALIZERS_MODULE;
}

const EMPTY_SERIALIZERS_MODULE = new SerializersModuleImpl(new Map(), new Map());