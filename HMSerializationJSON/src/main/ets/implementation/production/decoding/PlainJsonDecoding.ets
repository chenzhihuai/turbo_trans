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
  buildClassSerialDescriptor,
  CompositeDecoder,
  Decoder,
  DeserializeStrategy,
  PolymorphicSerializer,
  PrimitiveKind,
  SerialDescriptor,
  SerializationError,
  SerializationErrorCodes,
  SerializersModule,
  SerialKind,
  StringSerializer,
  StructureKind,
  TypeUtils,
  UnionTypeSerializer
} from '@hadss/hmserialization-core';
import { IHMJSON } from '../../../interface/HMJSON';


/**
 * todo by 叶宁 补充注释
 */
export class PlainJsonDecoder implements Decoder {
  readonly hmjson: IHMJSON;
  readonly serializersModule: SerializersModule;
  private inputPlainJson: ESObject;

  constructor(hmjson: IHMJSON, plainJson: ESObject) {
    this.hmjson = hmjson;
    this.serializersModule = this.hmjson.serializersModule;
    this.inputPlainJson = plainJson;
  }

  decodeUndefined(): undefined {
    this.verifyType(['undefined', 'null'], 'undefined');
    return undefined;
  }

  private verifyType(
    expectedType: TypeUtils.JsType | [TypeUtils.JsType, ...TypeUtils.JsType[]],
    expectedTypeName?: string
  ): void {
    verifyValueType(this.inputPlainJson, expectedType, expectedTypeName);
  }

  decodeNull(): null {
    this.verifyType(['undefined', 'null'], 'null');
    return null;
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
      case SerialKind.UNION_TYPE:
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
    return new PlainJsonObjectCompositeDecoder(this.hmjson, this.inputPlainJson);
  }

  private createArrayCompositeDecoder(): CompositeDecoder {
    this.verifyArrayType();
    return new PlainJsonArrayCompositeDecoder(this.hmjson, this.inputPlainJson);
  }

  private verifyArrayType(expectedTypeName: string = 'array'): void {
    if (!Array.isArray(this.inputPlainJson)) {
      throwTypeMismatchError(expectedTypeName, TypeUtils.getJsTypeCompat(this.inputPlainJson));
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
    return new MapAsPlainJsonArrayCompositeDecoder(this.hmjson, this.inputPlainJson);
  }

  private allowStructureMapKey(): boolean {
    return false; // todo by 叶宁 读取配置项 in 6.1
  }

  private createMapCompositeDecoderForNoneStructureKey(): CompositeDecoder {
    this.verifyType('object', 'map');
    return new MapAsPlainJsonObjectCompositeDecoder(this.hmjson, this.inputPlainJson);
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
    const continueDeserializer = this.analyseUnionType<T>(deserializer);
    const actualDeserializer = this.analysePolymorphicType<T>(continueDeserializer);
    return actualDeserializer.deserialize(this);
  }

  private analyseUnionType<T>(deserializer: DeserializeStrategy<T>): DeserializeStrategy<T> {
    if (!(deserializer instanceof UnionTypeSerializer)) {
      return deserializer;
    }
    const typeMarkValue = this.peekUnionTypeMarkValue<T>(deserializer);
    const actualSerializer = this.serializersModule.getConcreteUnionTypeDeserializer<T>(
      deserializer.unionTypeKey, typeMarkValue);
    return actualSerializer;
  }

  private peekUnionTypeMarkValue<T>(deserializer: UnionTypeSerializer<T>): string {
    const jsType = TypeUtils.getJsTypeCompat(this.inputPlainJson);
    switch (jsType) {
      case 'undefined':
      case 'null':
      case 'boolean':
      case 'number':
      case 'string':
      case 'bigint':
        return jsType;
      case 'object':
        return this.peekUnionTypeMarkValueViaObject<T>(deserializer);
      case 'function':
      case 'symbol':
        throw new SerializationError(
          SerializationErrorCodes.INVALID_UNION_TYPE_VALUE,
          `Invalid union type value ${TypeUtils.getDisplayNameOfValue(this.inputPlainJson)}.`
        );
    }
  }

  private peekUnionTypeMarkValueViaObject<T>(deserializer: UnionTypeSerializer<T>): string {
    const descriptorForPeek = buildClassSerialDescriptor('any serial name', builder => {
      builder.element({
        elementName: 'union_type',
        descriptor: StringSerializer.INSTANCE.serialDescriptor,
      });
      // The rest property doesn't matter.
    });
    try {
      return this.decodeStructure<string>(descriptorForPeek, compositeDecoder => {
        return compositeDecoder.decodeStringElement(descriptorForPeek, 0);
      });
    } catch (e) {
      throw new SerializationError(
        SerializationErrorCodes.UNION_TYPE_MARK_MISSING,
        `Union type mark is missing in the serialized data of union type ${TypeUtils.getDisplayName(deserializer.unionTypeKey)}.`
      );
    }
  }

  private analysePolymorphicType<T>(deserializer: DeserializeStrategy<T>): DeserializeStrategy<T> {
    if (!(deserializer instanceof PolymorphicSerializer)) {
      return deserializer;
    }
    const typeMarkValue = this.peekPolymorphicTypeMarkValue<T>(deserializer);
    const actualDeserializer = this.serializersModule.getConcretePolymorphicDeserializer<T>(
      deserializer.baseClassKey, typeMarkValue, deserializer.genericTypes);
    return actualDeserializer;
  }

  private peekPolymorphicTypeMarkValue<T>(deserializer: PolymorphicSerializer<T>): string {
    const descriptorForPeek = buildClassSerialDescriptor('any serial name', builder => {
      builder.element({
        elementName: 'polymorphic_type',
        descriptor: StringSerializer.INSTANCE.serialDescriptor,
      });
      // The rest property doesn't matter.
    });
    try {
      return this.decodeStructure<string>(descriptorForPeek, compositeDecoder => {
        return compositeDecoder.decodeStringElement(descriptorForPeek, 0);
      });
    } catch (e) {
      throw new SerializationError(
        SerializationErrorCodes.POLYMORPHIC_TYPE_MARK_MISSING,
        `Polymorphic type mark is missing in the serialized data of base class ${TypeUtils.getDisplayName<T>(deserializer.baseClassKey)}.`
      );
    }
  }
}

abstract class AbsCompositeDecoder<T> implements CompositeDecoder {
  readonly hmjson: IHMJSON;
  readonly serializersModule: SerializersModule;
  private readonly input: T;
  private ended: boolean = false;

  constructor(
    hmjson: IHMJSON,
    input: T,
  ) {
    this.hmjson = hmjson;
    this.serializersModule = this.hmjson.serializersModule;
    this.input = input;
    this.ended = false;
  }

  protected getInput(): T {
    return this.input;
  }

  decodeSequentially(): boolean {
    return false;
  }

  abstract decodeElementIndex(descriptor: SerialDescriptor): number;

  decodeCollectionSize(descriptor: SerialDescriptor): number {
    return this.getCollectionSize(descriptor, this.input);
  }

  protected abstract getCollectionSize(descriptor: SerialDescriptor, input: T): number;

  decodeUndefinedElement(descriptor: SerialDescriptor, index: number): undefined {
    this.ensureNotEnded('decode undefined element');
    const elementValue: ESObject = this.getElementValue(this.input, descriptor, index);
    verifyValueType(elementValue, ['undefined', 'null'], 'undefined');
    return undefined;
  }

  decodeNullElement(descriptor: SerialDescriptor, index: number): null {
    this.ensureNotEnded('decode null element');
    const elementValue: ESObject = this.getElementValue(this.input, descriptor, index);
    verifyValueType(elementValue, ['undefined', 'null'], 'null');
    return null;
  }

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

  private verifyAndAs<U>(
    value: ESObject,
    expectedType: TypeUtils.JsType | [TypeUtils.JsType, ...TypeUtils.JsType[]],
    expectedTypeName?: string
  ): U {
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
    const elementDecoder = new PlainJsonDecoder(this.hmjson, elementValue);
    return elementDecoder.decodeSerializableValue(deserializer);
  }

  endStructure(_descriptor: SerialDescriptor): void {
    this.ensureNotEnded('end structure');
    this.ended = true;
  }
}

class PlainJsonObjectCompositeDecoder extends AbsCompositeDecoder<object> {
  private readonly keys: readonly string[];
  private size: number;
  private nextDecodeIndex: number;

  constructor(hmjson: IHMJSON, input: object) {
    super(hmjson, input);
    this.keys = Object.keys(this.getInput());
    this.size = this.keys.length;
    this.nextDecodeIndex = 0;
  }

  decodeElementIndex(descriptor: SerialDescriptor): number {
    while (this.nextDecodeIndex < this.size) {
      const key = this.keys[this.nextDecodeIndex++];
      const index = descriptor.getElementIndex(key);

      if (index === CompositeDecoder.DECODE_UNKNOWN_NAME) {
        if (this.hmjson.options.ignoreUnkownKeys) {
          // Unknown key is ignored per configuration, continue to next key.
          continue;
        }
        // Return unknown key index, caller should handle the error.
        return index;
      }
      if (this.hmjson.options.coerceInputValues && this.tryCoerceInputValues(descriptor, key, index)) {
        // Valid element index but input value is coerced, as if the key is missing, so just skip this key.
        continue;
      }
      return index; // Return valid element index.
    }

    return CompositeDecoder.DECODE_DONE; // All elements processed.
  }

  private tryCoerceInputValues(descriptor: SerialDescriptor, key: string, index: number): boolean {
    const value: ESObject = this.getInput()[key];
    const elementDescriptor = descriptor.getElementDescriptor(index);
    if (elementDescriptor.kind === SerialKind.ENUM) {
      // We can only coerce enum value when value is a string.
      return typeof value === 'string' &&
        elementDescriptor.getElementIndex(value) === CompositeDecoder.DECODE_UNKNOWN_NAME;
    }
    if (value === undefined || value === null) {
      if (elementDescriptor.kind === SerialKind.UNION_TYPE) {
        const unionValueDescriptor = elementDescriptor.getElementDescriptor(1);
        return unionValueDescriptor.elementDescriptors.every((unionTypeMemberDescriptor) => {
          return !this.isUndefinedOrNullKind(unionTypeMemberDescriptor);
        });
      }
      return !this.isUndefinedOrNullKind(elementDescriptor);
    }
    return false;
  }

  private isUndefinedOrNullKind(elementDescriptor: SerialDescriptor): boolean {
    return elementDescriptor.kind === PrimitiveKind.UNDEFINED || elementDescriptor.kind === PrimitiveKind.NULL;
  }

  protected getCollectionSize(_descriptor: SerialDescriptor, input: object): number {
    return this.size;
  }

  protected getElementValue(input: object, descriptor: SerialDescriptor, index: number): ESObject {
    return input[descriptor.getElementName(index)];
  }
}

class PlainJsonArrayCompositeDecoder extends AbsCompositeDecoder<ESObject[]> {
  private readonly size: number;
  private nextDecodeIndex: number;

  constructor(hmjson: IHMJSON, input: ESObject[]) {
    super(hmjson, input);
    this.size = this.getInput().length;
    this.nextDecodeIndex = 0;
  }

  decodeElementIndex(_descriptor: SerialDescriptor): number {
    if (this.nextDecodeIndex < this.size) {
      return this.nextDecodeIndex++;
    }
    return CompositeDecoder.DECODE_DONE;
  }

  protected getCollectionSize(_descriptor: SerialDescriptor, input: ESObject[]): number {
    return input.length;
  }

  protected getElementValue(input: ESObject[], _descriptor: SerialDescriptor, index: number): ESObject {
    return input[index];
  }
}

class MapAsPlainJsonObjectCompositeDecoder extends AbsCompositeDecoder<object> {
  private readonly keys: readonly string[];
  private readonly size: number;
  private nextDecodeIndex: number;

  constructor(hmjson: IHMJSON, input: object) {
    super(hmjson, input);
    this.keys = Object.keys(this.getInput());
    this.size = this.keys.length * 2;
    this.nextDecodeIndex = 0;
  }

  decodeElementIndex(_descriptor: SerialDescriptor): number {
    if (this.nextDecodeIndex < this.size) {
      return this.nextDecodeIndex++;
    }
    return CompositeDecoder.DECODE_DONE;
  }

  protected getCollectionSize(_descriptor: SerialDescriptor, _input: object): number {
    return this.size;
  }

  protected getElementValue(input: object, _descriptor: SerialDescriptor, index: number): ESObject {
    const isKey = (index & 1) === 0;
    if (isKey) {
      return this.keys[index >>> 1];
    } else {
      const key = this.keys[index >>> 1];
      return input[key];
    }
  }
}

class MapAsPlainJsonArrayCompositeDecoder extends AbsCompositeDecoder<ESObject[]> {
  private readonly size: number;
  private nextDecodeIndex: number;

  constructor(hmjson: IHMJSON, input: ESObject[]) {
    super(hmjson, input);
    this.size = this.getInput().length;
    this.nextDecodeIndex = 0;
  }

  decodeElementIndex(_descriptor: SerialDescriptor): number {
    if (this.nextDecodeIndex < this.size) {
      return this.nextDecodeIndex++;
    }
    return CompositeDecoder.DECODE_DONE;
  }

  protected getCollectionSize(_descriptor: SerialDescriptor, _input: ESObject[]): number {
    return this.size;
  }

  protected getElementValue(input: ESObject[], _descriptor: SerialDescriptor, index: number): ESObject {
    return input[index];
  }
}

function verifyValueType(
  value: ESObject,
  expectedType: TypeUtils.JsType | [TypeUtils.JsType, ...TypeUtils.JsType[]],
  expectedTypeName?: string
): void {
  const actualType = TypeUtils.getJsTypeCompat(value);
  const expectedTypeArray = Array.isArray(expectedType) ? expectedType : [expectedType];
  if (!expectedTypeArray.includes(actualType)) {
    throwTypeMismatchError(expectedTypeName ?? expectedTypeArray[0], actualType);
  }
}


function throwTypeMismatchError(expectedTypeName: string, actualType: TypeUtils.JsType): never {
  throw new SerializationError(
    SerializationErrorCodes.DECODE_TYPE_MISMATCH,
    `Expect ${expectedTypeName}, but got ${actualType} instead.`
  );
}