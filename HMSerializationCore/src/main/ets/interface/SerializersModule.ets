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
import { ClassKey, TypeKey } from './TypeKey';

/**
 * todo by 叶宁 补充注释
 */
export interface SerializersModule {

  resolveSerializer<T extends object>(typeKey: TypeKey<T>): Serializer<T>;

  getContextual<T extends object>(
    classKey: ClassKey<T>,
    ...genericArgumentsSerializers: Serializer<object>[]
  ): Serializer<T> | undefined;

  getPolymorphicSerializer<T extends object>(
    baseClassKey: ClassKey<T>,
    value: T
  ): SerializeStrategy<T> | undefined;

  getPolymorphicDeserializer<T extends object>(
    baseClassKey: ClassKey<T>,
    serializedClassName: string | undefined
  ): DeserializeStrategy<T> | undefined;

  dumpTo(builder: SerializersModuleBuilder): void;

}

export interface SerializersModuleBuilder {

  contextual<T extends object>(classKey: ClassKey<T>, entry: SerializerEntry<T>): void;

  polymorphic<T extends object, U extends T>(baseClassKey: ClassKey<T>, derivedClassKey: ClassKey<U>): void;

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

const EMPTY_SERIALIZERS_MODULE = new SerializersModuleImpl(new Map());