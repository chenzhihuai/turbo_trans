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
import { SerializationError } from '../../../interface/SerializationError';
import { SerializationErrorCodes } from '../../../interface/SerializationErrorCodes';
import { DeserializeStrategy, Serializer, SerializeStrategy } from '../../../interface/Serializer';
import { SerializerEntry } from '../../../interface/SerializerEntry';
import { SerializerFactory } from '../../../interface/SerializerFactory';
import { SerializersModule, SerializersModuleBuilder } from '../../../interface/SerializersModule';
import { ClassKey, TypeKey } from '../../../interface/TypeKey';

/**
 * todo by 叶宁 补充注释
 */
export class SerializersModuleImpl implements SerializersModule {
  private readonly serializerEntryMap: ReadonlyMap<ClassKey<object>, SerializerEntry<object>>;

  constructor(serializerEntryMap: ReadonlyMap<ClassKey<object>, SerializerEntry<object>>) {
    this.serializerEntryMap = serializerEntryMap;
  }

  resolveSerializer<T extends object>(typeKey: TypeKey<T>): Serializer<T> {
    // todo by 叶宁 还需要考虑的因素：泛型、多态、contextual（还没研究）、联合类型
    // todo by 叶宁 原来在demo中写的这部分代码也可以参考, 这块还是比较复杂的
    // todo by 叶宁 在运行时构建泛型序列化器时，可以考虑给泛型序列化器按类型+泛型类型列表做个缓存，参考kotlin-serialization的实现
    if (Array.isArray(typeKey)) {
      // todo by 叶宁 这里处理联合类型
      throw new Error('Method not implemented.');
    }
    const classKey: ClassKey<T> = typeof typeKey === 'function' ? typeKey : typeKey.classKey;
    const genericArgumentsTypes: readonly TypeKey<object>[] =
      typeof typeKey === 'function' ? [] : typeKey.genericTypes;
    if (false) {
      // todo by 叶宁 这里处理多态
      throw new Error('Method not implemented.');
    }
    return this.getSerializerFromRegistry<T>(classKey, ...genericArgumentsTypes);
  }

  private getSerializerFromRegistry<T extends object>(
    classKey: ClassKey<T>,
    ...genericTypes: TypeKey<object>[]
  ): Serializer<T> {
    const entry = this.serializerEntryMap.get(classKey);
    if (entry === undefined) {
      throw new SerializationError(
        SerializationErrorCodes.SERIALIZER_ENTRY_NOT_REGISTERED,
        `Serializer entry for ${classKey.name} not found.`
      );
    }
    const genericArgumentsSerializers = genericTypes.map(it => this.resolveSerializer(it));
    return this.getSerializerFromEntry<T>(entry as SerializerEntry<T>, ...genericArgumentsSerializers);
  }

  private getSerializerFromEntry<T extends object>(
    entry: SerializerEntry<T>,
    ...genericArgumentsSerializers: Serializer<object>[]
  ): Serializer<T> {
    if (entry instanceof SerializerFactory) {
      return entry.getSerializer(...genericArgumentsSerializers);
    }
    return entry;
  }

  getContextual<T extends object>(
    classKey: ClassKey<T>,
    ...genericArgumentsSerializers: Serializer<object>[]
  ): Serializer<T> | undefined {
    throw new Error('Method not implemented.');
  }

  getPolymorphicSerializer<T extends object>(
    baseClassKey: ClassKey<T>,
    value: T
  ): SerializeStrategy<T> | undefined {
    throw new Error('Method not implemented.');
  }

  getPolymorphicDeserializer<T extends object>(
    baseClassKey: ClassKey<T>,
    serializedClassName: string | undefined
  ): DeserializeStrategy<T> | undefined {
    throw new Error('Method not implemented.');
  }

  dumpTo(builder: SerializersModuleBuilder): void {
    for (const mapEntry of this.serializerEntryMap) {
      builder.contextual(mapEntry[0], mapEntry[1]);
    }
    // todo by 叶宁 补充polymorphic等.
  }
}