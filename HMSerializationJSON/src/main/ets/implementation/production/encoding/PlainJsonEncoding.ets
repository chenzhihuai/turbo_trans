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
  CompositeEncoder,
  Encoder,
  PolymorphicSerializer,
  PrimitiveKind,
  SerialDescriptor,
  SerializationError,
  SerializationErrorCodes,
  SerializersModule,
  SerializeStrategy,
  SerialKind,
  StructureKind,
  TypeUtils,
  UnionTypeSerializer
} from '@hadss/hmserialization-core';
import { IHMJSON } from '../../../interface/HMJSON';


/**
 * todo by 叶宁 补充注释
 */
export class PlainJsonEncoder implements Encoder {
  readonly hmjson: IHMJSON;
  readonly serializersModule: SerializersModule;
  private plainJson: ESObject;
  private unionTypeMark: TypeMark | undefined = undefined;
  private polymorphicTypeMark: TypeMark | undefined = undefined;

  constructor(hmjson: IHMJSON) {
    this.hmjson = hmjson;
    this.serializersModule = this.hmjson.serializersModule;
    this.plainJson = undefined;
  }

  encodeUndefined(): void {
    // We intentionally replace undefined with null, this is not a mistake.
    this.plainJson = null;
  }

  encodeNull(): void {
    this.plainJson = null;
  }

  encodeBoolean(value: boolean): void {
    this.plainJson = value;
  }

  encodeNumber(value: number): void {
    this.plainJson = value;
  }

  encodeString(value: string): void {
    this.plainJson = value;
  }

  encodeBigint(value: bigint): void {
    this.plainJson = value;
  }

  encodeEnum(enumDescriptor: SerialDescriptor, index: number): void {
    const enumValueName = enumDescriptor.getElementName(index);
    this.encodeString(enumValueName);
  }

  beginStructure(descriptor: SerialDescriptor): CompositeEncoder {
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
        return this.createClassCompositeEncoder();
      case StructureKind.ARRAY:
        return this.createArrayCompositeEncoder();
      case StructureKind.MAP:
        return this.createMapCompositeEncoder(descriptor);
      default:
        throw new SerializationError(
          SerializationErrorCodes.INTERNAL_ERROR,
          'SerialKind has been expanded, and the library developers forget to handle the new kind.'
        );
    }
  }

  private createClassCompositeEncoder(): CompositeEncoder {
    return new PlainJsonObjectCompositeEncoder(
      this.hmjson,
      this.unionTypeMark,
      this.polymorphicTypeMark,
      (plainJsonObject: object) => this.plainJson = plainJsonObject
    );
  }

  private createArrayCompositeEncoder(): CompositeEncoder {
    return new PlainJsonArrayCompositeEncoder(
      this.hmjson,
      (plainJsonArray: ESObject[]) => this.plainJson = plainJsonArray
    );
  }

  private createMapCompositeEncoder(descriptor: SerialDescriptor): CompositeEncoder {
    // Map kind SerialDescriptor has two elements：
    // position 0 is key element.
    // position 1 is value element.
    const keyDescriptor = descriptor.getElementDescriptor(0);
    if (StructureKind.isStructureKind(keyDescriptor.kind)) {
      return this.createMapCompositeEncoderForStructureKey();
    }
    return this.createMapCompositeEncoderForNoneStructureKey();
  }

  private createMapCompositeEncoderForStructureKey(): CompositeEncoder {
    if (!this.allowStructureMapKey()) {
      throw new SerializationError(
        SerializationErrorCodes.INVALID_MAP_KEY_TYPE,
        'Structure kind map key is not allowed in HMJSONOptions.'
      );
    }
    return new MapAsPlainJsonArrayCompositeEncoder(
      this.hmjson,
      (plainJsonArray: ESObject[]) => this.plainJson = plainJsonArray
    );
  }

  private allowStructureMapKey(): boolean {
    return false; // todo by 叶宁 读取配置项 in 6.1
  }

  private createMapCompositeEncoderForNoneStructureKey(): CompositeEncoder {
    // todo by 叶宁 添加标记
    return new MapAsPlainJsonObjectCompositeEncoder(
      this.hmjson,
      (plainJsonObject: object) => this.plainJson = plainJsonObject
    );
  }

  encodeStructure(descriptor: SerialDescriptor, block: (compositeEncoder: CompositeEncoder) => void): void {
    const compositeEncoder = this.beginStructure(descriptor);
    block(compositeEncoder);
    compositeEncoder.endStructure(descriptor);
  }

  beginCollection(descriptor: SerialDescriptor, _collectionSize: number): CompositeEncoder {
    return this.beginStructure(descriptor);
  }

  encodeCollection(
    descriptor: SerialDescriptor,
    collectionSize: number,
    block: (compositeEncoder: CompositeEncoder) => void
  ): void {
    const compositeEncoder = this.beginCollection(descriptor, collectionSize);
    block(compositeEncoder);
    compositeEncoder.endStructure(descriptor);
  }

  encodeSerializableValue<T>(serializer: SerializeStrategy<T>, value: T): void {
    const unionTypeAnalysis = this.analyseUnionType<T>(serializer, value);
    this.unionTypeMark = unionTypeAnalysis[0];

    const polymorphicTypeAnalyse = this.analysePolymorphicType(unionTypeAnalysis[1], value);
    this.polymorphicTypeMark = polymorphicTypeAnalyse[0];

    polymorphicTypeAnalyse[1].serialize(this, value);
  }

  private analyseUnionType<T>(
    serializer: SerializeStrategy<T>,
    value: T,
  ): [TypeMark | undefined, SerializeStrategy<T>] {
    if (!(serializer instanceof UnionTypeSerializer)) {
      return [undefined, serializer];
    }
    const actualSerializer = this.serializersModule.getConcreteUnionTypeSerializer<T>(
      serializer.unionTypeKey, value);
    const typeMark: TypeMark = { key: 'union_type', value: actualSerializer.serialDescriptor.serialName };
    return [typeMark, actualSerializer];
  }

  private analysePolymorphicType<T>(
    serializer: SerializeStrategy<T>,
    value: T,
  ): [TypeMark | undefined, SerializeStrategy<T>] {
    if (!(serializer instanceof PolymorphicSerializer)) {
      return [undefined, serializer];
    }
    const actualSerializer = this.serializersModule.getConcretePolymorphicSerializer(
      serializer.baseClassKey, value, serializer.genericTypes);
    // todo by 叶宁 移到begin structure去， 支持map
    if (actualSerializer.serialDescriptor.kind !== StructureKind.CLASS) {
      throw new SerializationError(
        SerializationErrorCodes.POLYMORPHIC_SERIALIZATION_ON_NON_CLASS_SERIALIZED_DATA,
        `Cannot add polymorphic type mark for base class ${TypeUtils.getDisplayName<T>(serializer.baseClassKey)} on ${actualSerializer.serialDescriptor.kind} kind serialized data during serialization.`
      );
    }
    const typeMark: TypeMark = { key: 'polymorphic_type', value: actualSerializer.serialDescriptor.serialName };
    return [typeMark, actualSerializer];
  }

  getOutput(): ESObject {
    return this.plainJson;
  }
}

interface TypeMark {
  readonly key: string;
  readonly value: string;
}

abstract class AbsCompositeEncoder<T> implements CompositeEncoder {
  readonly hmjson: IHMJSON;
  readonly serializersModule: SerializersModule;
  private readonly onEnd: (output: T) => void;
  private readonly output: T;
  private ended: boolean = false;

  constructor(
    hmjson: IHMJSON,
    onEnd: (output: T) => void
  ) {
    this.hmjson = hmjson;
    this.serializersModule = this.hmjson.serializersModule;
    this.onEnd = onEnd;
    this.output = this.newOutput();
    this.ended = false;
  }

  protected abstract newOutput(): T;

  protected getOutput(): T {
    return this.output;
  }

  encodeUndefinedElement(_descriptor: SerialDescriptor, _index: number): void {
    this.ensureNotEnded('encode boolean element');
    // We intentionally encode nothing here in respect of hidden option explictUndefined = false.
  }

  encodeNullElement(descriptor: SerialDescriptor, index: number): void {
    this.ensureNotEnded('encode boolean element');
    // Remember that we have hidden options encodeDefaults = true and explictUndefined = false.
    if (this.hmjson.options.explicitNulls) {
      this.encodeElement(this.output, descriptor, index, null);
    }
  }

  encodeBooleanElement(descriptor: SerialDescriptor, index: number, value: boolean): void {
    this.ensureNotEnded('encode boolean element');
    this.encodeElement(this.output, descriptor, index, value);
  }

  private ensureNotEnded(operationName: string): void {
    if (this.ended) {
      throw new SerializationError(
        SerializationErrorCodes.ENDED_COMPOSITE_CODEC_OPERATION_REJECTED,
        `Can not ${operationName} on already ended composite encoder.`
      );
    }
  }

  protected abstract encodeElement(
    output: T,
    descriptor: SerialDescriptor,
    index: number,
    value: ESObject
  );

  encodeNumberElement(descriptor: SerialDescriptor, index: number, value: number): void {
    this.ensureNotEnded('encode number element');
    this.encodeElement(this.output, descriptor, index, value);
  }

  encodeStringElement(descriptor: SerialDescriptor, index: number, value: string): void {
    this.ensureNotEnded('encode string element');
    this.encodeElement(this.output, descriptor, index, value);
  }

  encodeBigintElement(descriptor: SerialDescriptor, index: number, value: bigint): void {
    this.ensureNotEnded('encode bigint element');
    this.encodeElement(this.output, descriptor, index, value);
  }

  encodeSerializableElement<T>(
    descriptor: SerialDescriptor,
    index: number,
    serializer: SerializeStrategy<T>,
    value: T
  ): void {
    this.ensureNotEnded('encode serializable element');
    const elementEncoder = new PlainJsonEncoder(this.hmjson);
    elementEncoder.encodeSerializableValue(serializer, value);
    const elementOutput: ESObject = elementEncoder.getOutput();
    // Remember that we have hidden options encodeDefaults = true and explictUndefined = false.
    if (elementOutput === undefined) {
      return;
    }
    if (elementOutput === null) {
      if (this.hmjson.options.explicitNulls) {
        this.encodeElement(this.output, descriptor, index, elementOutput);
      }
      return;
    }
    this.encodeElement(this.output, descriptor, index, elementOutput);
  }

  endStructure(_descriptor: SerialDescriptor): void {
    this.ensureNotEnded('end structure');
    this.ended = true;
    this.onEnd(this.output);
  }
}

class PlainJsonObjectCompositeEncoder extends AbsCompositeEncoder<object> {
  private readonly unionTypeMark: TypeMark | undefined;
  private readonly polymorphicTypeMark: TypeMark | undefined;

  constructor(
    hmjson: IHMJSON,
    unionTypeMark: TypeMark | undefined,
    polymorphicTypeMark: TypeMark | undefined,
    onEnd: (plainJsonObject: object) => void
  ) {
    super(hmjson, onEnd);
    this.unionTypeMark = unionTypeMark;
    this.polymorphicTypeMark = polymorphicTypeMark;
    this.encodeTypeMarks();
  }

  private encodeTypeMarks(): void {
    const myOutput = this.getOutput();
    if (this.unionTypeMark) {
      myOutput[this.unionTypeMark.key] = this.unionTypeMark.value;
    }
    if (this.polymorphicTypeMark) {
      myOutput[this.polymorphicTypeMark.key] = this.polymorphicTypeMark.value;
    }
  }

  protected newOutput(): object {
    return new Object(); // fixme by 叶宁 是否有更好的方式？
  }

  protected encodeElement(
    output: object,
    descriptor: SerialDescriptor,
    index: number,
    value: ESObject
  ): void {
    const elementName = descriptor.getElementName(index);
    output[elementName] = value;
  }
}

class PlainJsonArrayCompositeEncoder extends AbsCompositeEncoder<ESObject[]> {
  constructor(
    hmjson: IHMJSON,
    onEnd: (plainJsonArray: ESObject[]) => void
  ) {
    super(hmjson, onEnd);
  }

  protected newOutput(): ESObject[] {
    return [];
  }

  protected encodeElement(
    output: ESObject[],
    _descriptor: SerialDescriptor,
    _index: number,
    value: ESObject
  ) {
    // todo by 叶宁 备忘：没有对index进行校验，仅仅是push一项元素，在补充接口的注释时，体现出这一点。
    output.push(value);
  }
}

abstract class AbsMapCompositeEncoder<T> extends AbsCompositeEncoder<T> {
  private hasPreEncodedKey = false;
  private preEncodedKey: ESObject | undefined = undefined;

  constructor(
    hmjson: IHMJSON,
    onEnd: (output: T) => void
  ) {
    super(hmjson, onEnd);
  }

  protected encodeElement(
    output: T,
    _descriptor: SerialDescriptor,
    index: number,
    value: ESObject
  ): void {
    if ((index & 1) === 0) {
      // even position element, it's key.
      this.encodeKey(value);
    } else {
      // odd position element, it's value.
      this.encodeValue(output, value);
    }
  }

  private encodeKey(key: ESObject) {
    this.checkKeyType(key);
    this.hasPreEncodedKey = true;
    this.preEncodedKey = key;
  }

  protected abstract checkKeyType(value: ESObject);

  private encodeValue(output: T, value: ESObject) {
    if (!this.hasPreEncodedKey) {
      throw new SerializationError(
        SerializationErrorCodes.MAP_ENTRY_INCOMPLETE,
        `Cannot encode a map value without its corresponding key.`
      );
    }
    this.putMapEntry(output, this.preEncodedKey, value);
    this.hasPreEncodedKey = false;
    this.preEncodedKey = undefined;
  }

  protected abstract putMapEntry(output: T, key: string, value: ESObject);
}

class MapAsPlainJsonObjectCompositeEncoder extends AbsMapCompositeEncoder<object> {
  constructor(
    hmjson: IHMJSON,
    onEnd: (plainJsonObject: object) => void
  ) {
    super(hmjson, onEnd);
  }

  protected newOutput(): object {
    return new Object(); // fixme by 叶宁 是否有更好的方式？
  }

  protected checkKeyType(value: ESObject) {
    if (typeof value !== 'string') {
      throw new SerializationError(
        SerializationErrorCodes.INVALID_MAP_KEY_TYPE,
        `Map key must be string, but got ${typeof value}.`
      );
    }
  }

  protected putMapEntry(output: object, key: string, value: ESObject): void {
    output[key] = value;
  }
}

class MapAsPlainJsonArrayCompositeEncoder extends AbsMapCompositeEncoder<ESObject[]> {
  constructor(
    hmjson: IHMJSON,
    onEnd: (plainJsonArray: ESObject[]) => void
  ) {
    super(hmjson, onEnd);
  }

  protected newOutput(): ESObject[] {
    return [];
  }

  protected checkKeyType(value: ESObject) {
    // structure kind map key can be any type in serial form.
  }

  protected putMapEntry(output: ESObject[], key: string, value: ESObject): void {
    output.push(key);
    output.push(value);
  }
}