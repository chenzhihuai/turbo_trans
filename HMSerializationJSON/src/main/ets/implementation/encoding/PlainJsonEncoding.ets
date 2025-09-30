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
  Encoder,
  PrimitiveKind,
  SerialDescriptor,
  SerializationError,
  SerializationErrorCodes,
  Serializer,
  SerializersModule,
  SerializeStrategy,
  TurboTransError,
  TurboTransLogger
} from '@hadss/hmserialization-core';
import { IHMJSON } from '../../interface/HMJSON';


/**
 * todo by 叶宁 补充注释
 */
export class PlainJsonEncoder implements Encoder {
  readonly hmjson: IHMJSON;
  readonly serializersModule: SerializersModule;

  constructor(hmjson: IHMJSON) {
    this.hmjson = hmjson;
    this.serializersModule = this.hmjson.serializersModule;
  }

  encodeUndefined(): undefined {
    return undefined;
  }

  encodeNull(): null {
    return null;
  }

  encodeBoolean(value: boolean): boolean {
    return value;
  }

  encodeNumber(value: number): number {
    return value;
  }

  encodeString(value: string): string {
    return value;
  }

  encodeBigint(value: bigint): bigint {
    return value;
  }

  encodeEnum(enumDescriptor: SerialDescriptor, index: number): string {
    const enumValueName = enumDescriptor.getElementName(index);
    return this.encodeString(enumValueName);
  }

  encodeArray<T>(elementSerializer: Serializer<T>, value: ArrayLike<T>): ESObject[] {
    const length = value.length;
    const result: T[] = new Array(length);
    for (let i = 0; i < length; i++) {
      result[i] = elementSerializer.serialize(this, value[i]);
    }
    return result;
  }

  encodeSet<T>(elementSerializer: Serializer<T>, value: Set<T>): ESObject[] {
    const length = value.size;
    const result: T[] = new Array(length);
    let i = 0;
    for (const element of value) {
      result[i++] = elementSerializer.serialize(this, element);
    }
    return result;
  }

  encodeMap<K, V>(keySerializer: Serializer<K>, valueSerializer: Serializer<V>, value: Map<K, V>): ESObject[] | object {
    if (!PrimitiveKind.isPrimitiveKind(keySerializer.serialDescriptor.kind)) {
      return this.encodeStructureKeyMap<K, V>(keySerializer, valueSerializer, value);
    }
    const result = this.newObject();
    for (const entry of value) {
      const serializedKey: ESObject = keySerializer.serialize(this, entry[0]);
      const outputKey: string =
        this.primitiveKindMapKeyToString(keySerializer.serialDescriptor.kind as PrimitiveKind, serializedKey);
      const serializedValue: ESObject = valueSerializer.serialize(this, entry[1]);
      result[outputKey] = serializedValue;
    }
    return result;
  }

  private encodeStructureKeyMap<K, V>(
    keySerializer: Serializer<K>,
    valueSerializer: Serializer<V>,
    value: Map<K, V>
  ): ESObject[] {
    if (!this.allowStructureMapKey()) {
      const serialName = keySerializer.serialName;
      TurboTransLogger.error(TurboTransError.INVALID_MAP_KEY_TYPE, serialName);
      throw new SerializationError(
        SerializationErrorCodes.INVALID_MAP_KEY_TYPE,
        `Encounter structure kind map key \`${serialName}\`, and structure kind map key is not allowed in HMJSONOptions.`
      );
    }
    const size = value.size * 2;
    const result: ESObject[] = new Array(size);
    let i = 0;
    for (const entry of value) {
      const key: ESObject = keySerializer.serialize(this, entry[0]);
      const value: ESObject = valueSerializer.serialize(this, entry[1]);
      result[i++] = key;
      result[i++] = value;
    }
    return result;
  }

  private allowStructureMapKey(): boolean {
    return false; // todo by 叶宁 读取配置项 in 6.1
  }

  private primitiveKindMapKeyToString(kind: PrimitiveKind, key: string): string {
    if (kind === PrimitiveKind.STRING) {
      return key;
    }
    return String(key);
  }

  encodeRecord<K extends number | string, V>(valueSerializer: Serializer<V>, value: Record<K, V>): object {
    const result = this.newObject();
    const entries: [string, ESObject][] = Object.entries(value);
    for (let i = 0; i < entries.length; i++) {
      const entry: [string, ESObject] = entries[i];
      const key = entry[0];
      const serializedValue: ESObject = valueSerializer.serialize(this, entry[1]);
      result[key] = serializedValue;
    }
    return result;
  }

  newObject(): object {
    return new Object();
  }

  encodeUndefinedElement(_object: object, _key: string): void {
    // We intentionally encode nothing here in respect of hidden option explictUndefined = false.
  }

  encodeUndefinedElementOld(_descriptor: SerialDescriptor, _index: number, object: object): void {
    // We intentionally encode nothing here in respect of hidden option explictUndefined = false.
  }

  encodeNullElement(object: object, key: string): void {
    // Remember that we have hidden options encodeDefaults = true and explictUndefined = false.
    if (this.hmjson.options.explicitNulls) {
      object[key] = this.encodeNull();
    }
  }

  encodeNullElementOld(descriptor: SerialDescriptor, index: number, object: object): void {
    // Remember that we have hidden options encodeDefaults = true and explictUndefined = false.
    if (this.hmjson.options.explicitNulls) {
      this.encodeElementOldUnchecked(descriptor, index, object, this.encodeNull());
    }
  }

  private encodeElementOldUnchecked(descriptor: SerialDescriptor, index: number, object: object, value: ESObject) {
    const elementName = descriptor.getElementName(index);
    object[elementName] = value;
  }

  encodeBooleanElement(object: object, key: string, value: boolean): void {
    object[key] = this.encodeBoolean(value);
  }

  encodeBooleanElementOld(descriptor: SerialDescriptor, index: number, object: object, value: boolean): void {
    this.encodeElementOldUnchecked(descriptor, index, object, this.encodeBoolean(value));
  }

  encodeNumberElement(object: object, key: string, value: number): void {
    object[key] = this.encodeNumber(value);
  }

  encodeNumberElementOld(descriptor: SerialDescriptor, index: number, object: object, value: number): void {
    this.encodeElementOldUnchecked(descriptor, index, object, this.encodeNumber(value));
  }

  encodeStringElement(object: object, key: string, value: string): void {
    object[key] = this.encodeString(value);
  }

  encodeStringElementOld(descriptor: SerialDescriptor, index: number, object: object, value: string): void {
    this.encodeElementOldUnchecked(descriptor, index, object, this.encodeString(value));
  }

  encodeBigintElement(object: object, key: string, element: bigint): void {
    object[key] = this.encodeBigint(element);
  }

  encodeBigintElementOld(descriptor: SerialDescriptor, index: number, object: object, value: bigint): void {
    this.encodeElementOldUnchecked(descriptor, index, object, this.encodeBigint(value));
  }

  encodeSerializableElement<T>(object: object, key: string, serializer: SerializeStrategy<T>, element: T): void {
    const elementOutput: ESObject = serializer.serialize(this, element);
    // Remember that we have hidden options encodeDefaults = true and explictUndefined = false.
    if (elementOutput === undefined) {
      return;
    }
    if (elementOutput === null) {
      if (this.hmjson.options.explicitNulls) {
        object[key] = elementOutput;
      }
      return;
    }
    object[key] = elementOutput;
  }

  encodeSerializableElementOld<T>(
    descriptor: SerialDescriptor,
    index: number,
    serializer: SerializeStrategy<T>,
    object: object,
    value: T
  ): void {
    const elementOutput: ESObject = serializer.serialize(this, value);
    // Remember that we have hidden options encodeDefaults = true and explictUndefined = false.
    if (elementOutput === undefined) {
      return;
    }
    if (elementOutput === null) {
      if (this.hmjson.options.explicitNulls) {
        this.encodeElementOldUnchecked(descriptor, index, object, elementOutput);
      }
      return;
    }
    this.encodeElementOldUnchecked(descriptor, index, object, elementOutput);
  }
}