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
import { SerializerEntry } from '../../../interface/SerializerEntry';
import { SerializersModule, SerializersModuleBuilder } from '../../../interface/SerializersModule';
import { ClassKey, FixedTypeKey } from '../../../interface/TypeKey';
import { SerializersModuleImpl } from './SerializersModuleImpl';

/**
 * The implementation class of SerializersModuleBuilder.
 * @note This class is internal to the serialization library.
 */
export class SerializersModuleBuilderImpl implements SerializersModuleBuilder {
  private readonly serializersEntryMap: Map<FixedTypeKey<ESObject>, SerializerEntry<ESObject>> = new Map();
  private readonly polymorphicMap: Map<ClassKey<ESObject>, Set<ClassKey<ESObject>>> = new Map();

  contextual<T>(fixedTypeKey: FixedTypeKey<T>, entry: SerializerEntry<T>): void {
    this.serializersEntryMap.set(fixedTypeKey, entry);
  }

  polymorphic<T, U extends T>(baseClassKey: ClassKey<T>, derivedClassKey: ClassKey<U>): void {
    if (!this.polymorphicMap.has(baseClassKey)) {
      this.polymorphicMap.set(baseClassKey, new Set());
    }
    this.polymorphicMap.get(baseClassKey)!.add(derivedClassKey);
  }

  include(module: SerializersModule): void {
    module.dumpTo(this);
  }

  build(): SerializersModule {
    return new SerializersModuleImpl(this.serializersEntryMap, this.polymorphicMap);
  }
}