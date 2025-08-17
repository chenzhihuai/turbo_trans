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
import { ClassKey } from '../../../interface/TypeKey';
import { SerializersModuleImpl } from './SerializersModuleImpl';

/**
 * todo by 叶宁 补充注释
 */
export class SerializersModuleBuilderImpl implements SerializersModuleBuilder {
  private serializersEntryMap: Map<ClassKey<object>, SerializerEntry<object>> = new Map();

  contextual<T extends object>(classKey: ClassKey<T>, entry: SerializerEntry<T>): void {
    this.serializersEntryMap.set(classKey, entry);
  }

  polymorphic<T extends object, U extends T>(baseClassKey: ClassKey<T>, derivedClassKey: ClassKey<U>): void {
    throw new Error('Method not implemented.');
  }

  include(module: SerializersModule): void {
    module.dumpTo(this);
  }

  build(): SerializersModule {
    return new SerializersModuleImpl(this.serializersEntryMap);
  }
}