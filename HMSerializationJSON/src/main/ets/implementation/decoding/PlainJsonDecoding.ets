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
  DeserializeStrategy,
  PrimitiveKind,
  SerialDescriptor,
  SerializationError,
  SerializationErrorCodes,
  Serializer,
  SerializersModule,
  SerialKind,
  TypeUtils
} from '@hadss/hmserialization-core';
import { IHMJSON } from '../../interface/HMJSON';

/**
 * todo by 叶宁 补充注释
 */
export class PlainJsonDecoder implements Decoder {
  readonly hmjson: IHMJSON;
  readonly serializersModule: SerializersModule;
  private readonly undefinedOrNullType: readonly TypeUtils.JsType[] = ['undefined', 'null'];
  private readonly numberOrBigintType: readonly TypeUtils.JsType[] = ['number', 'bigint'];

  constructor(hmjson: IHMJSON) {
    this.hmjson = hmjson;
    this.serializersModule = this.hmjson.serializersModule;
  }

  decodeUndefined(plain: ESObject): undefined {
    if (this.hmjson.options.verifyType) {
      verifyMultiType(plain, this.undefinedOrNullType, 'undefined');
    }
    return undefined;
  }

  decodeNull(plain: ESObject): null {
    if (this.hmjson.options.verifyType) {
      verifyMultiType(plain, this.undefinedOrNullType, 'null');
    }
    return null;
  }

  decodeBoolean(plain: ESObject): boolean {
    if (this.hmjson.options.verifyType) {
      verifySingleType(plain, 'boolean', 'boolean');
    }
    return plain;
  }

  decodeNumber(plain: ESObject): number {
    if (this.hmjson.options.verifyType) {
      verifyMultiType(plain, this.numberOrBigintType, 'number');
    }
    if (typeof plain === 'bigint') {
      return Number(plain);
    }
    return plain;
  }

  decodeString(plain: ESObject): string {
    if (this.hmjson.options.verifyType) {
      verifySingleType(plain, 'string', 'string');
    }
    return plain;
  }

  decodeBigint(plain: ESObject): bigint {
    if (this.hmjson.options.verifyType) {
      verifyMultiType(plain, this.numberOrBigintType, 'bigint');
    }
    if (typeof plain === 'number') {
      return BigInt(plain);
    }
    return plain;
  }

  decodeEnum(enumDescriptor: SerialDescriptor, plain: ESObject): number {
    if (this.hmjson.options.verifyType) {
      verifySingleType(plain, 'string', 'enum');
    }
    return enumDescriptor.decodeElementIndex(plain);
  }

  decodeArray<T>(elementSerializer: Serializer<T>, plain: ESObject): T[] {
    const length: number = plain.length;
    const result: T[] = new Array(length);
    for (let i = 0; i < length; i++) {
      result[i] = elementSerializer.deserialize(this, plain[i]);
    }
    return result;
  }

  decodeSet<T>(elementSerializer: Serializer<T>, plain: ESObject): Set<T> {
    const length: number = plain.length;
    const result: T[] = new Array(length);
    for (let i = 0; i < length; i++) {
      result[i] = elementSerializer.deserialize(this, plain[i]);
    }
    return new Set(result);
  }

  decodeMap<K, V>(keySerializer: Serializer<K>, valueSerializer: Serializer<V>, plain: ESObject): Map<K, V> {
    // todo by 叶宁 还两个因素需要考虑:
    // 1 键的类型是非字符串的基础类型时， 应该也是对象形式
    // 2 需要对键进行前缀修正
    if (keySerializer.serialDescriptor.kind !== PrimitiveKind.STRING) {
      const size: number = plain.length;
      const result: Map<K, V> = new Map();
      for (let i = 0; i < size; i += 2) {
        const key = keySerializer.deserialize(this, plain[i]);
        const value = valueSerializer.deserialize(this, plain[i + 1]);
        result.set(key, value);
      }
      return result;
    }
    const keys = Object.keys(plain);
    const result: Map<K, V> = new Map();
    for (const key of keys) {
      const value = valueSerializer.deserialize(this, plain[key]);
      result.set(key as K, value);
    }
    return result;
  }

  decodeElementIndex(descriptor: SerialDescriptor, key: string, value: ESObject): number {
    const index = descriptor.elementDecodingNames.indexOf(key);
    if (index === -1) {
      if (this.hmjson.options.ignoreUnkownKeys) {
        return DecodedElementIndex.IGNORED_NAME;
      }
      return DecodedElementIndex.UNKNOWN_NAME;
    }
    if (this.hmjson.options.coerceInputValues && this.tryCoerceInputValues(descriptor, index, value)) {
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
      // 2. the element can't accept undefined or null as value.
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

  decodeUndefinedElement(
    plain: ESObject,
    descriptor: SerialDescriptor,
    index: number,
  ): undefined {
    const elementValue: ESObject = plain[this.getElementKey(descriptor, index)];
    return this.decodeUndefined(elementValue);
  }

  private getElementKey(
    descriptor: SerialDescriptor,
    index: number,
  ): string {
    return descriptor.getElementDecodingName(index);
  }

  decodeNullElement(
    plain: ESObject,
    descriptor: SerialDescriptor,
    index: number,
  ): null {
    const elementValue: ESObject = plain[this.getElementKey(descriptor, index)];
    return this.decodeNull(elementValue);
  }

  decodeBooleanElement(
    plain: ESObject,
    descriptor: SerialDescriptor,
    index: number,
  ): boolean {
    const elementValue: ESObject = plain[this.getElementKey(descriptor, index)];
    return this.decodeBoolean(elementValue);
  }

  decodeNumberElement(
    plain: ESObject,
    descriptor: SerialDescriptor,
    index: number,
  ): number {
    const elementValue: ESObject = plain[this.getElementKey(descriptor, index)];
    return this.decodeNumber(elementValue);
  }

  decodeStringElement(
    plain: ESObject,
    descriptor: SerialDescriptor,
    index: number,
  ): string {
    const elementValue: ESObject = plain[this.getElementKey(descriptor, index)];
    return this.decodeString(elementValue);
  }

  decodeBigintElement(
    plain: ESObject,
    descriptor: SerialDescriptor,
    index: number,
  ): bigint {
    const elementValue: ESObject = plain[this.getElementKey(descriptor, index)];
    return this.decodeBigint(elementValue);
  }

  decodeSerializableElement<T>(
    plain: ESObject,
    descriptor: SerialDescriptor,
    index: number,
    deserializer: DeserializeStrategy<T>,
  ): T {
    const elementValue: ESObject = plain[this.getElementKey(descriptor, index)];
    return deserializer.deserialize(this, elementValue);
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

function throwTypeMismatchError(expectedTypeName: string, actualType: TypeUtils.JsType): never {
  throw new SerializationError(
    SerializationErrorCodes.DECODE_TYPE_MISMATCH,
    `Expect ${expectedTypeName}, but got ${actualType} instead.`
  );
}