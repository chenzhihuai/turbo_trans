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
  DecodedElementIndex,
  Decoder,
  InternalConstants,
  PrimitiveKind,
  SerialDescriptor,
  SerializationError,
  SerializationErrorCodes,
  Serializer,
  SerializersModule,
  SerialKind,
  TurboTransError,
  TurboTransLogger,
  TypeUtils
} from '@hadss/turbo-trans-core';
import { ITJSON } from '../../interface/TJSON';

/**
 * @brief An decoder implementation for JSON deserialization.
 *
 * This class is designed to be stateless, meaning it contains no data specific to the objects to be deserialized.
 * Its behavior is only dependent on the `ITJSON` instance it uses.
 */
export class PlainJsonDecoder implements Decoder {
  readonly json: ITJSON;
  readonly serializersModule: SerializersModule;
  private readonly undefinedOrNullType: readonly TypeUtils.JsType[] = ['undefined', 'null'];
  private readonly numberOrBigintType: readonly TypeUtils.JsType[] = ['number', 'bigint'];
  private readonly primitiveKindMapKeyRetrieveFnMap: ReadonlyMap<PrimitiveKind, (key: string) => ESObject>;

  constructor(json: ITJSON) {
    this.json = json;
    this.serializersModule = this.json.serializersModule;
    this.primitiveKindMapKeyRetrieveFnMap = this.createPrimitiveKindMapKeyRetrieveFnMap();
  }

  private createPrimitiveKindMapKeyRetrieveFnMap(): ReadonlyMap<PrimitiveKind, (key: string) => ESObject> {
    const result = new Map<PrimitiveKind, (key: string) => ESObject>();
    result.set(PrimitiveKind.UNDEFINED, key => this.retrieveUndefinedMapKey(key));
    result.set(PrimitiveKind.NULL, key => this.retrieveNullMapKey(key));
    result.set(PrimitiveKind.BOOLEAN, key => this.retrieveBooleanMapKey(key));
    result.set(PrimitiveKind.NUMBER, key => this.retrieveNumberMapKey(key));
    result.set(PrimitiveKind.STRING, key => this.retrieveStringMapKey(key));
    result.set(PrimitiveKind.BIGINT, key => this.retrieveBigintMapKey(key));
    return result;
  }

  private retrieveUndefinedMapKey(key: string): undefined {
    // Note that `undefined` value will be serialized to `undefined` value in plain json data phase, not `null` value.
    if (key !== 'undefined') {
      this.throwMapKeyTypeMismatchError('undefined', key);
    }
    return undefined;
  }

  private throwMapKeyTypeMismatchError(expectTypeName: string, key: string): never {
    TurboTransLogger.error(TurboTransError.MAP_KEY_TYPE_MISMATCH, expectTypeName, key);
    throw new SerializationError(
      SerializationErrorCodes.MAP_KEY_TYPE_MISMATCH,
      `Expect \`${expectTypeName}\` type map key, but got \`${key}\` key instead.`
    );
  }

  private retrieveNullMapKey(key: string): null {
    if (key !== 'null') {
      this.throwMapKeyTypeMismatchError('null', key);
    }
    return null;
  }

  private retrieveBooleanMapKey(key: string): boolean {
    if (key === 'true') {
      return true;
    }
    if (key === 'false') {
      return false;
    }
    this.throwMapKeyTypeMismatchError('boolean', key);
  }

  private retrieveNumberMapKey(key: string): number {
    const trimmedKey = key.trim();
    if (trimmedKey === '') {
      this.throwMapKeyTypeMismatchError('number', key);
    }
    const numKey = Number(trimmedKey);
    if (!Number.isFinite(numKey)) {
      this.throwMapKeyTypeMismatchError('number', key);
    }
    return numKey;
  }

  private retrieveStringMapKey(key: string): string {
    return key;
  }

  private retrieveBigintMapKey(key: string): bigint {
    const trimmedKey = key.trim();
    if (trimmedKey === '') {
      this.throwMapKeyTypeMismatchError('bigint', key);
    }
    try {
      return BigInt(trimmedKey);
    } catch (e) {
      this.throwMapKeyTypeMismatchError('bigint', key);
    }
  }

  decodeUndefined(plain: ESObject): undefined {
    if (this.json.options.verifyDecodingType) {
      verifyMultiType(plain, this.undefinedOrNullType, 'undefined');
    }
    return undefined;
  }

  decodeNull(plain: ESObject): null {
    if (this.json.options.verifyDecodingType) {
      verifyMultiType(plain, this.undefinedOrNullType, 'null');
    }
    return null;
  }

  decodeBoolean(plain: ESObject): boolean {
    if (this.json.options.verifyDecodingType) {
      verifySingleType(plain, 'boolean', 'boolean');
    }
    return plain;
  }

  decodeNumber(plain: ESObject): number {
    if (this.json.options.verifyDecodingType) {
      verifyMultiType(plain, this.numberOrBigintType, 'number');
    }
    if (typeof plain === 'bigint') {
      TurboTransLogger.warn('When decoding `number` type, `bigint` values will be converted to `number` type. This conversion may cause precision loss, especially for values outside the safe integer range (beyond Number.MAX_SAFE_INTEGER or below Number.MIN_SAFE_INTEGER).');
      return Number(plain);
    }
    return plain;
  }

  decodeString(plain: ESObject): string {
    if (this.json.options.verifyDecodingType) {
      verifySingleType(plain, 'string', 'string');
    }
    return plain;
  }

  decodeBigint(plain: ESObject): bigint {
    if (this.json.options.verifyDecodingType) {
      verifyMultiType(plain, this.numberOrBigintType, 'bigint');
    }
    if (typeof plain === 'number') {
      TurboTransLogger.warn('When decoding `bigint` type, `number` values will be converted to `bigint` type. This could indicate a serialized data mismatch or error.');
      return BigInt(plain);
    }
    return plain;
  }

  decodeEnum(enumDescriptor: SerialDescriptor, plain: ESObject): number {
    if (this.json.options.verifyDecodingType) {
      verifySingleType(plain, 'string', 'enum');
    }
    return enumDescriptor.decodeElementIndex(plain);
  }

  decodeArray<T>(elementSerializer: Serializer<T>, plain: ESObject): T[] {
    if (this.json.options.verifyDecodingType) {
      verifyArrayType(plain, 'Array');
    }
    const length: number = plain.length;
    const result: T[] = new Array(length);
    for (let i = 0; i < length; i++) {
      result[i] = elementSerializer.deserialize(this, plain[i]);
    }
    return result;
  }

  decodeTuple<T extends ESObject[]>(elementSerializers: Serializer<ESObject>[], plain: ESObject): T {
    if (this.json.options.verifyDecodingType) {
      verifyArrayType(plain, 'Tuple');
    }
    const length: number = plain.length;
    if (length > elementSerializers.length) {
      const rawTupleTypeName = elementSerializers.map((it: Serializer<ESObject>) => `\`${it.serialName}\``);
      const tupleTypeName = `[${rawTupleTypeName.join(', ')}]`;
      const actualCount = length;
      const expectCount = elementSerializers.length;
      TurboTransLogger.error(
        TurboTransError.DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH, tupleTypeName, actualCount, expectCount);
      throw new SerializationError(
        SerializationErrorCodes.DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH,
        `Tuple serialized data for tuple type \`${tupleTypeName}\` contains ${actualCount} elements, but its serializer only has ${expectCount} element serializers (insufficient for decoding).`
      );
    }
    const result: T = new Array(length) as T;
    for (let i = 0; i < length; i++) {
      const elementSerializer: Serializer<ESObject> = elementSerializers[i];
      result[i] = elementSerializer.deserialize(this, plain[i]);
    }
    return result;
  }

  decodeSet<T>(elementSerializer: Serializer<T>, plain: ESObject): Set<T> {
    if (this.json.options.verifyDecodingType) {
      verifyArrayType(plain, 'Set');
    }
    const length: number = plain.length;
    const result: T[] = new Array(length);
    for (let i = 0; i < length; i++) {
      result[i] = elementSerializer.deserialize(this, plain[i]);
    }
    return new Set(result);
  }

  decodeMap<K, V>(keySerializer: Serializer<K>, valueSerializer: Serializer<V>, plain: ESObject): Map<K, V> {
    if (!PrimitiveKind.isPrimitiveKind(keySerializer.serialDescriptor.kind)) {
      return this.decodeStructureKeyMap<K, V>(keySerializer, valueSerializer, plain);
    }
    if (this.json.options.verifyDecodingType) {
      verifySingleType(plain, 'object', 'Map');
    }
    const keys = Object.keys(plain);
    const result: Map<K, V> = new Map();
    const retrieveKeyFn =
      this.primitiveKindMapKeyRetrieveFnMap.get(keySerializer.serialDescriptor.kind as PrimitiveKind)!;
    for (const key of keys) {
      const cleanKey = this.removeNonNegativeIntegerStringKeyPrefix(key);
      const serializedKey: ESObject = retrieveKeyFn(cleanKey);
      const deserializedKey: K = keySerializer.deserialize(this, serializedKey);

      const value: ESObject = plain[key];
      const deserializedValue = valueSerializer.deserialize(this, value);
      result.set(deserializedKey, deserializedValue);
    }
    return result;
  }

  private decodeStructureKeyMap<K, V>(
    keySerializer: Serializer<K>,
    valueSerializer: Serializer<V>,
    plain: ESObject
  ): Map<K, V> {
    if (!this.allowStructureMapKey()) {
      const serialName = keySerializer.serialName;
      TurboTransLogger.error(TurboTransError.INVALID_MAP_KEY_TYPE, serialName);
      throw new SerializationError(
        SerializationErrorCodes.INVALID_MAP_KEY_TYPE,
        `Encounter structure kind map key \`${serialName}\`, and structure kind map key is not allowed in jsonOptions.`
      );
    }
    if (this.json.options.verifyDecodingType) {
      verifyArrayType(plain, 'Map');
    }
    const size: number = plain.length;
    const result: Map<K, V> = new Map();
    for (let i = 0; i < size; i += 2) {
      const key = keySerializer.deserialize(this, plain[i]);
      const value = valueSerializer.deserialize(this, plain[i + 1]);
      result.set(key, value);
    }
    return result;
  }

  private allowStructureMapKey(): boolean {
    return false;
  }

  private removeNonNegativeIntegerStringKeyPrefix(key: string): string {
    if (key.startsWith(InternalConstants.NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX)) {
      return key.substring(InternalConstants.NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX.length);
    }
    return key;
  }

  decodeRecord<K extends number | string, V>(valueSerializer: Serializer<V>, plain: ESObject): Record<K, V> {
    if (this.json.options.verifyDecodingType) {
      verifySingleType(plain, 'object', 'Record');
    }
    const keys = Object.keys(plain);
    const result: Record<K, V> = {} as Record<K, V>;
    for (const key of keys) {
      const cleanKey = this.removeNonNegativeIntegerStringKeyPrefix(key);
      const value: ESObject = plain[key];
      const deserializedValue = valueSerializer.deserialize(this, value);
      result[cleanKey] = deserializedValue;
    }
    return result;
  }

  decodeElementIndex(descriptor: SerialDescriptor, key: string, value: ESObject): number {
    const index = descriptor.elementDecodingNames.indexOf(key);
    if (index === -1) {
      if (this.json.options.ignoreUnknownKeys) {
        return DecodedElementIndex.IGNORED_NAME;
      }
      return DecodedElementIndex.UNKNOWN_NAME;
    }
    if (this.json.options.coerceInputValues && this.tryCoerceInputValues(descriptor, index, value)) {
      // Valid element index but element value is `coerced`, act like as if the element is missing, so just ignore it.
      return DecodedElementIndex.IGNORED_NAME;
    }
    return index;
  }

  private tryCoerceInputValues(descriptor: SerialDescriptor, index: number, value: ESObject): boolean {
    const elementDescriptor = descriptor.getElementDescriptor(index);
    if (elementDescriptor.kind === SerialKind.ENUM) {
      // We can only `coerce` enum value when value is a string.
      if (typeof value !== 'string') {
        return false;
      }
      return elementDescriptor.decodeElementIndex(value) === DecodedElementIndex.UNKNOWN_NAME;
    }
    if (value === undefined || value === null) {
      // We `coerce` the rest element value when:
      // 1. the element is present and its value is undefined or null.
      // 2. the element cannot accept undefined or null as value.
      // as a result the element can use its default value instead of throwing an error( in precise deserialization).
      return !this.acceptUndefinedOrNull(elementDescriptor);
    }
    return false;
  }

  private acceptUndefinedOrNull(descriptor: SerialDescriptor): boolean {
    if (descriptor.kind === SerialKind.UNION_TYPE) {
      return descriptor.elementDescriptors.some(member => this.acceptUndefinedOrNull(member));
    }
    return this.isUndefinedOrNullKind(descriptor);
  }

  private isUndefinedOrNullKind(descriptor: SerialDescriptor): boolean {
    return descriptor.kind === PrimitiveKind.UNDEFINED || descriptor.kind === PrimitiveKind.NULL;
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

function verifyMultiType(
  value: ESObject,
  expectedTypes: readonly TypeUtils.JsType[],
  expectedTypeName: string
): void {
  const actualType = TypeUtils.getJsTypeCompat(value);
  if (!expectedTypes.includes(actualType)) {
    throwTypeMismatchError(expectedTypeName, actualType);
  }
}

function verifyArrayType(value: ESObject, expectedTypeName: string): void {
  if (!Array.isArray(value)) {
    const actualType = TypeUtils.getJsTypeCompat(value);
    throwTypeMismatchError(expectedTypeName, actualType);
  }
}

function throwTypeMismatchError(expectedTypeName: string, actualType: TypeUtils.JsType): never {
  TurboTransLogger.error(TurboTransError.DECODE_TYPE_MISMATCH, expectedTypeName, actualType);
  throw new SerializationError(
    SerializationErrorCodes.DECODE_TYPE_MISMATCH,
    `Expect \`${expectedTypeName}\`, but got \`${actualType}\` instead during deserialization.`
  );
}