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
import { DeserializeStrategy, Serializer, SerializeStrategy } from './Serializer';
import { SerializerEntry } from './SerializerEntry';
import { ClassKey } from './TypeKey';

/**
 * todo by 叶宁 补充注释
 */
export interface SerializersModule {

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

}

export interface SerializersModuleBuilder {

  contextual<T extends object>(classKey: ClassKey<T>, entry: SerializerEntry<T>): void;

  polymorphic<T extends object, U extends T>(baseClassKey: ClassKey<T>, derivedClassKey: ClassKey<U>): void;

  build(): SerializersModule;

}

export function serializersModule(buildAction: (builder: SerializersModuleBuilder) => void) {
  throw new Error('Method not implemented.');
}