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
  TurboTransLogger,
  TypeUtils
} from '@hadss/turbo-trans-core';
import { ITJSON } from '../../interface/TJSON';

/**
 * @brief An encoder implementation for JSON serialization.
 *
 * This class is designed to be stateless, meaning it contains no data specific to the objects to be serialized.
 * Its behavior is only dependent on the `ITJSON` instance it uses.
 */
export class PlainJsonEncoder implements Encoder {
  public readonly json: ITJSON;
  public readonly serializersModule: SerializersModule;

  constructor(json: ITJSON) {
    this.json = json;
    this.serializersModule = this.json.serializersModule;
  }

  encodeUndefined(value: undefined): undefined {
    if (this.json.options.verifyEncodingType) {
      verifySingleType(value, 'undefined', 'undefined');
    }
    return value;
  }

  encodeNull(value: null): null {
    if (this.json.options.verifyEncodingType) {
      verifySingleType(value, 'null', 'null');
    }
    return value;
  }

  encodeBoolean(value: boolean): boolean {
    if (this.json.options.verifyEncodingType) {
      verifySingleType(value, 'boolean', 'boolean');
    }
    return value;
  }

  encodeNumber(value: number): number {
    if (this.json.options.verifyEncodingType) {
      verifySingleType(value, 'number', 'number');
    }
    return value;
  }

  encodeString(value: string): string {
    if (this.json.options.verifyEncodingType) {
      verifySingleType(value, 'string', 'string');
    }
    return value;
  }

  encodeBigint(value: bigint): bigint {
    if (this.json.options.verifyEncodingType) {
      verifySingleType(value, 'bigint', 'bigint');
    }
    return value;
  }

  encodeEnum(enumDescriptor: SerialDescriptor, index: number): string {
    const enumValueName = enumDescriptor.getElementName(index);
    return this.encodeString(enumValueName);
  }

  encodeArray<T>(elementSerializer: Serializer<T>, value: Array<T>): ESObject[] {
    if (this.json.options.verifyEncodingType) {
      verifyArrayType(value, 'Array');
    }
    const length = value.length;
    const result: T[] = new Array(length);
    for (let i = 0; i < length; i++) {
      result[i] = elementSerializer.serialize(this, value[i]);
    }
    return result;
  }

  encodeTuple<T extends ESObject[]>(elementSerializers: Serializer<ESObject>[], value: T): ESObject[] {
    if (this.json.options.verifyEncodingType) {
      verifyArrayType(value, 'Tuple');
    }
    const length = value.length;
    if (length > elementSerializers.length) {
      const rawTupleTypeName = elementSerializers.map((it: Serializer<ESObject>) => `\`${it.serialName}\``);
      const tupleTypeName = `[${rawTupleTypeName.join(', ')}]`;
      const actualCount = length;
      const expectCount = elementSerializers.length;
      TurboTransLogger.error(
        TurboTransError.ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH, tupleTypeName, actualCount, expectCount);
      throw new SerializationError(
        SerializationErrorCodes.ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH,
        `Tuple data of type \`${tupleTypeName}\` to be serialized contains ${actualCount} elements, but its serializer only has ${expectCount} element serializers (insufficient for encoding).`
      );
    }
    const result: T = new Array(length) as T;
    for (let i = 0; i < length; i++) {
      const elementSerializer: Serializer<ESObject> = elementSerializers[i];
      result[i] = elementSerializer.serialize(this, value[i]);
    }
    return result;
  }

  encodeSet<T>(elementSerializer: Serializer<T>, value: Set<T>): ESObject[] {
    if (this.json.options.verifyEncodingType) {
      verifySetType(value, 'Set');
    }
    const length = value.size;
    const result: T[] = new Array(length);
    let i = 0;
    for (const element of value) {
      result[i++] = elementSerializer.serialize(this, element);
    }
    return result;
  }

  encodeMap<K, V>(keySerializer: Serializer<K>, valueSerializer: Serializer<V>, value: Map<K, V>): ESObject[] | object {
    if (this.json.options.verifyEncodingType) {
      verifyMapType(value, 'Map');
    }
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
        `Encounter structure kind map key \`${serialName}\`, and structure kind map key is not allowed in TJSONOptions.`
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
    return false;
  }

  private primitiveKindMapKeyToString(kind: PrimitiveKind, key: string): string {
    if (kind === PrimitiveKind.STRING) {
      return key;
    }
    return String(key);
  }

  encodeRecord<K extends number | string, V>(valueSerializer: Serializer<V>, value: Record<K, V>): object {
    if (this.json.options.verifyEncodingType) {
      verifySingleType(value, 'object', 'Record');
    }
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

  allowSourceReuse(): boolean {
    // Note: When `verifyEncodingType` is enabled, object reuse is not allowed; otherwise, this option will not work.
    return !this.json.options.disableObjectReuse && !this.json.options.verifyEncodingType;
  }

  newObject(): object {
    return new Object();
  }

  encodeUndefinedElement(_object: object, _key: string, element: undefined): void {
    // Explicit verification here because `undefined` WILL NOT call `encodeUndefined`
    // (due to hidden option explicitUndefined = false).
    if (this.json.options.verifyEncodingType) {
      verifySingleType(element, 'undefined', 'undefined');
    }
    // We intentionally encode nothing here in respect of hidden option explictUndefined = false.
  }

  encodeNullElement(object: object, key: string, element: null): void {
    // Remember that we have hidden options encodeDefaults = true and explictUndefined = false.
    if (this.json.options.explicitNulls) {
      object[key] = this.encodeNull(element);
    } else {
      // Explicit verification here because `null` MAY NOT call `encodeNull` (due to option explicitNulls = false).
      if (this.json.options.verifyEncodingType) {
        verifySingleType(element, 'null', 'null');
      }
    }
  }

  encodeBooleanElement(object: object, key: string, value: boolean): void {
    object[key] = this.encodeBoolean(value);
  }

  encodeNumberElement(object: object, key: string, value: number): void {
    object[key] = this.encodeNumber(value);
  }

  encodeStringElement(object: object, key: string, value: string): void {
    object[key] = this.encodeString(value);
  }

  encodeBigintElement(object: object, key: string, element: bigint): void {
    object[key] = this.encodeBigint(element);
  }

  encodeSerializableElement<T>(object: object, key: string, serializer: SerializeStrategy<T>, element: T): void {
    const elementOutput: ESObject = serializer.serialize(this, element);
    // Remember that we have hidden options encodeDefaults = true and explictUndefined = false.
    if (elementOutput === undefined) {
      this.encodeUndefinedElement(object, key, elementOutput);
      return;
    }
    if (elementOutput === null) {
      this.encodeNullElement(object, key, elementOutput);
      return;
    }
    object[key] = elementOutput;
  }
}

function verifySingleType(
  value: ESObject,
  expectedType: TypeUtils.JsType,
  expectedTypeName: string
): void {
  const actualType = TypeUtils.getJsTypeCompat(value);
  if (actualType !== expectedType) {
    throwTypeMismatchError(expectedTypeName, actualType);
  }
}

function verifyArrayType(value: ESObject, expectedTypeName: string): void {
  if (!Array.isArray(value)) {
    const actualType = TypeUtils.getJsTypeCompat(value);
    throwTypeMismatchError(expectedTypeName, actualType);
  }
}

function verifySetType(value: ESObject, expectedTypeName: string): void {
  if (!(value instanceof Set)) {
    const actualType = TypeUtils.getJsTypeCompat(value);
    throwTypeMismatchError(expectedTypeName, actualType);
  }
}

function verifyMapType(value: ESObject, expectedTypeName: string): void {
  if (!(value instanceof Map)) {
    const actualType = TypeUtils.getJsTypeCompat(value);
    throwTypeMismatchError(expectedTypeName, actualType);
  }
}

function throwTypeMismatchError(expectedTypeName: string, actualType: TypeUtils.JsType): never {
  TurboTransLogger.error(TurboTransError.ENCODE_TYPE_MISMATCH, expectedTypeName, actualType);
  throw new SerializationError(
    SerializationErrorCodes.ENCODE_TYPE_MISMATCH,
    `Expect \`${expectedTypeName}\`, but got \`${actualType}\` instead during serialization.`
  );
}