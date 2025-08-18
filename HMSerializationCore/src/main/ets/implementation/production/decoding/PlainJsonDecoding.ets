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
import { CompositeDecoder, Decoder } from '../../../interface/Decoding';
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { SerializationError } from '../../../interface/SerializationError';
import { SerializationErrorCodes } from '../../../interface/SerializationErrorCodes';
import { DeserializeStrategy } from '../../../interface/Serializer';
import { SerializersModule } from '../../../interface/SerializersModule';
import { PrimitiveKind, SerialKind, StructureKind } from '../../../interface/SerialKind';

/**
 * todo by 叶宁 补充注释
 */
export class PlainJsonDecoder implements Decoder {
  readonly serializersModule: SerializersModule;
  private inputPlainJson: ESObject;

  constructor(serializersModule: SerializersModule, plainJson: ESObject) {
    this.serializersModule = serializersModule;
    this.inputPlainJson = plainJson;
  }

  decodeUndefined(): undefined {
    this.verifyType('undefined');
    return this.inputPlainJson;
  }

  private verifyType(expectedType: JsType | [JsType, ...JsType[]], expectedTypeName?: string): void {
    verifyValueType(this.inputPlainJson, expectedType, expectedTypeName);
  }

  decodeNull(): null {
    this.verifyType('null');
    return this.inputPlainJson;
  }

  decodeBoolean(): boolean {
    this.verifyType('boolean');
    return this.inputPlainJson;
  }

  decodeNumber(): number {
    this.verifyType(['number', 'bigint']);
    return Number(this.inputPlainJson);
  }

  decodeString(): string {
    this.verifyType('string');
    return this.inputPlainJson;
  }

  decodeBigint(): bigint {
    this.verifyType(['number', 'string', 'bigint']);
    return BigInt(this.inputPlainJson);
  }

  decodeEnum(enumDescriptor: SerialDescriptor): number {
    this.verifyType('string', 'enum');
    return enumDescriptor.getElementIndex(this.inputPlainJson);
  }

  beginStructure(descriptor: SerialDescriptor): CompositeDecoder {
    switch (descriptor.kind) {
      case PrimitiveKind.BOOLEAN:
      case PrimitiveKind.NUMBER:
      case PrimitiveKind.STRING:
      case PrimitiveKind.BIGINT:
      case SerialKind.ENUM:
      case SerialKind.CONTEXTUAL:
      case SerialKind.POLYMORPHIC:
        throw new SerializationError(
          SerializationErrorCodes.BEGIN_STRUCTURE_ON_NONE_STRUCTURE_KIND_REJECTED,
          `Can not begin structure on kind of ${descriptor.kind.name}。`
        );
      case StructureKind.CLASS:
        return this.createClassCompositeDecoder();
      case StructureKind.ARRAY:
        return this.createArrayCompositeDecoder();
      case StructureKind.MAP:
        return this.createMapCompositeDecoder(descriptor);
      default:
        throw new SerializationError(
          SerializationErrorCodes.INTERNAL_ERROR,
          'SerialKind has been expanded, and the library developers forget to handle the new kind.'
        );
    }
  }

  private createClassCompositeDecoder(): CompositeDecoder {
    this.verifyType('object');
    return new PlainJsonObjectCompositeDecoder(this.serializersModule, this.inputPlainJson);
  }

  private createArrayCompositeDecoder(): CompositeDecoder {
    this.verifyArrayType();
    return new PlainJsonArrayCompositeDecoder(this.serializersModule, this.inputPlainJson);
  }

  private verifyArrayType(expectedTypeName: string = 'array'): void {
    if (!Array.isArray(this.inputPlainJson)) {
      throwTypeMismatchError(expectedTypeName, getTypeCompat(this.inputPlainJson));
    }
  }

  private createMapCompositeDecoder(descriptor: SerialDescriptor): CompositeDecoder {
    // Map kind SerialDescriptor has two elements：
    // position 0 is key element.
    // position 1 is value element.
    const keyDescriptor = descriptor.getElementDescriptor(0);
    if (StructureKind.isStructureKind(keyDescriptor.kind)) {
      return this.createMapCompositeDecoderForStructureKey();
    }
    return this.createMapCompositeDecoderForNoneStructureKey();
  }

  private createMapCompositeDecoderForStructureKey(): CompositeDecoder {
    if (!this.allowStructureMapKey()) {
      throw new SerializationError(
        SerializationErrorCodes.INVALID_MAP_KEY_TYPE,
        'Structure kind map key is not allowed in HMJSONOptions.'
      );
    }
    this.verifyArrayType('map');
    return new MapAsPlainJsonArrayCompositeDecoder(this.serializersModule, this.inputPlainJson);
  }

  private allowStructureMapKey(): boolean {
    return false; // todo by 叶宁 读取配置项 in 6.1
  }

  private createMapCompositeDecoderForNoneStructureKey(): CompositeDecoder {
    this.verifyType('object', 'map');
    return new MapAsPlainJsonObjectCompositeDecoder(this.serializersModule, this.inputPlainJson);
  }

  decodeStructure<T>(
    descriptor: SerialDescriptor,
    block: (compositeDecoder: CompositeDecoder) => T
  ): T {
    const compositeDecoder = this.beginStructure(descriptor);
    const result = block(compositeDecoder);
    compositeDecoder.endStructure(descriptor);
    return result;
  }

  decodeSerializableValue<T>(deserializer: DeserializeStrategy<T>): T {
    return deserializer.deserialize(this);
  }
}

abstract class AbsCompositeDecoder<T> implements CompositeDecoder {
  readonly serializersModule: SerializersModule;
  private readonly input: T;
  private ended: boolean = false;

  constructor(
    serializersModule: SerializersModule,
    input: T,
  ) {
    this.serializersModule = serializersModule;
    this.input = input;
    this.ended = false;
  }

  decodeSequentially(): boolean {
    throw new Error('Method not implemented.');
  }

  decodeElementIndex(descriptor: SerialDescriptor): number {
    throw new Error('Method not implemented.');
  }

  decodeCollectionSize(descriptor: SerialDescriptor): number {
    return this.getCollectionSize(descriptor, this.input);
  }

  protected abstract getCollectionSize(descriptor: SerialDescriptor, input: T): number;

  decodeBooleanElement(descriptor: SerialDescriptor, index: number): boolean {
    this.ensureNotEnded('decode boolean element');
    const elementValue: ESObject = this.getElementValue(this.input, descriptor, index);
    return this.verifyAndAs<boolean>(elementValue, 'boolean');
  }

  private ensureNotEnded(operationName: string): void {
    if (this.ended) {
      throw new SerializationError(
        SerializationErrorCodes.ENDED_COMPOSITE_CODEC_OPERATION_REJECTED,
        `Can not ${operationName} on already ended composite decoder.`
      );
    }
  }

  protected abstract getElementValue(input: T, descriptor: SerialDescriptor, index: number): ESObject;

  private verifyAndAs<U>(value: ESObject, expectedType: JsType | [JsType, ...JsType[]], expectedTypeName?: string): U {
    verifyValueType(value, expectedType, expectedTypeName);
    return value as U;
  }

  decodeNumberElement(descriptor: SerialDescriptor, index: number): number {
    this.ensureNotEnded('decode number element');
    const elementValue: ESObject = this.getElementValue(this.input, descriptor, index);
    const verifiedValue = this.verifyAndAs<number | bigint>(elementValue, ['number', 'bigint']);
    return Number(verifiedValue);
  }

  decodeStringElement(descriptor: SerialDescriptor, index: number): string {
    this.ensureNotEnded('decode string element');
    const elementValue: ESObject = this.getElementValue(this.input, descriptor, index);
    return this.verifyAndAs<string>(elementValue, 'string');
  }

  decodeBigintElement(descriptor: SerialDescriptor, index: number): bigint {
    this.ensureNotEnded('decode bigint element');
    const elementValue: ESObject = this.getElementValue(this.input, descriptor, index);
    const verifiedValue = this.verifyAndAs<number | string | bigint>(elementValue, ['number', 'string', 'bigint']);
    return BigInt(verifiedValue);
  }

  decodeSerializableElement<T>(
    descriptor: SerialDescriptor,
    index: number,
    deserializer: DeserializeStrategy<T>,
    _previousValue: T | undefined // todo by 叶宁 研究一下这个参数有什么用?
  ): T {
    this.ensureNotEnded('decode serializable element');
    const elementValue: ESObject = this.getElementValue(this.input, descriptor, index);
    const elementDecoder = new PlainJsonDecoder(this.serializersModule, elementValue);
    return deserializer.deserialize(elementDecoder);
  }

  endStructure(_descriptor: SerialDescriptor): void {
    this.ensureNotEnded('end structure');
    this.ended = true;
  }
}

class PlainJsonObjectCompositeDecoder extends AbsCompositeDecoder<object> {
  constructor(serializersModule: SerializersModule, input: object) {
    super(serializersModule, input);
  }

  protected getCollectionSize(_descriptor: SerialDescriptor, input: object): number {
    return Object.keys(input).length;
  }

  protected getElementValue(input: object, descriptor: SerialDescriptor, index: number): ESObject {
    return input[descriptor.getElementName(index)];
  }
}

class PlainJsonArrayCompositeDecoder extends AbsCompositeDecoder<ESObject[]> {
  constructor(serializersModule: SerializersModule, input: ESObject[]) {
    super(serializersModule, input);
  }

  protected getCollectionSize(_descriptor: SerialDescriptor, input: ESObject[]): number {
    return input.length;
  }

  protected getElementValue(input: ESObject[], _descriptor: SerialDescriptor, index: number): ESObject {
    return input[index];
  }
}

class MapAsPlainJsonObjectCompositeDecoder extends AbsCompositeDecoder<object> {
  constructor(serializersModule: SerializersModule, input: object) {
    super(serializersModule, input);
  }

  protected getCollectionSize(_descriptor: SerialDescriptor, input: object): number {
    return Object.keys(input).length * 2;
  }

  protected getElementValue(input: object, _descriptor: SerialDescriptor, index: number): ESObject {
    const isKey = (index & 1) === 0;
    if (isKey) {
      return Object.keys(input)[index >>> 1];
    } else {
      const key = Object.keys(input)[index >>> 1];
      return input[key];
    }
  }
}

class MapAsPlainJsonArrayCompositeDecoder extends AbsCompositeDecoder<ESObject[]> {
  constructor(serializersModule: SerializersModule, input: ESObject[]) {
    super(serializersModule, input);
  }

  protected getCollectionSize(_descriptor: SerialDescriptor, input: ESObject[]): number {
    return input.length * 2;
  }

  protected getElementValue(input: ESObject[], _descriptor: SerialDescriptor, index: number): ESObject {
    return input[index];
  }
}

type JsType = 'null' | 'undefined' | 'boolean' | 'number' | 'string' | 'bigint' | 'symbol' | 'object' | 'function';

function verifyValueType(
  value: ESObject,
  expectedType: JsType | [JsType, ...JsType[]],
  expectedTypeName?: string
): void {
  const actualType = getTypeCompat(value);
  const expectedTypeArray = Array.isArray(expectedType) ? expectedType : [expectedType];
  if (!expectedTypeArray.includes(actualType)) {
    throwTypeMismatchError(expectedTypeName ?? expectedTypeArray[0], actualType);
  }
}

function getTypeCompat(value: ESObject): JsType {
  if (value === null) {
    // notice typeof null is 'object' in JS.
    return 'null';
  }
  return typeof value;
}

function throwTypeMismatchError(expectedTypeName: string, actualType: JsType): never {
  throw new SerializationError(
    SerializationErrorCodes.DECODE_TYPE_MISMATCH,
    `Expect ${expectedTypeName}, but got ${actualType} instead.`
  );
}