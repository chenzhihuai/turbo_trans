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
import { Decoder } from '../../interface/Decoding';
import { Encoder } from '../../interface/Encoding';
import { SerialDescriptor } from '../../interface/SerialDescriptor';
import { SerializationError } from '../../interface/SerializationError';
import { SerializationErrorCodes } from '../../interface/SerializationErrorCodes';
import { Serializer } from '../../interface/Serializer';
import { SerializersModule } from '../../interface/SerializersModule';
import { SerialKind } from '../../interface/SerialKind';
import { ClassKey, TypeKey } from '../../interface/TypeKey';
import { ObjectUtils } from '../../util/ObjectUtils';
import { TypeUtils } from '../../util/TypeUtils';
import { buildSerialDescriptor } from '../descriptor/UniversalSerialDescriptor';

/**
 * @brief The serializer for polymorphic serialization and deserialization.
 */
export class PolymorphicSerializer<T> extends Serializer<T> {
  readonly baseClassKey: ClassKey<T>;
  readonly genericTypes: readonly TypeKey<ESObject>[];
  private readonly typeKey: TypeKey<T>;
  private readonly displayName: string;
  readonly serialName: string;
  readonly serialDescriptor: SerialDescriptor;

  constructor(
    serializersModule: SerializersModule,
    baseClassKey: ClassKey<T>,
    genericTypes: readonly TypeKey<ESObject>[]
  ) {
    super();
    this.baseClassKey = baseClassKey;
    this.genericTypes = genericTypes;
    this.typeKey = { classKey: this.baseClassKey, genericTypes: this.genericTypes };
    this.displayName = TypeUtils.getDisplayName<T>(this.typeKey);
    this.serialName =
      serializersModule.getContextual<T>(this.baseClassKey, this.genericTypes).serialDescriptor.serialName;
    this.serialDescriptor = buildSerialDescriptor(this.serialName, SerialKind.POLYMORPHIC);
  }

  serialize(encoder: Encoder, value: T): ESObject {
    const actualSerializer =
      encoder.serializersModule.getConcretePolymorphicSerializer(this.baseClassKey, this.genericTypes, value);
    let result: ESObject = actualSerializer.serialize(encoder, value);
    if (!TypeUtils.isObject(result)) {
      throw new SerializationError(
        SerializationErrorCodes.POLYMORPHIC_SERIALIZATION_ON_NON_CLASS_SERIALIZED_DATA,
        `Cannot add polymorphic type mark for base class ${this.displayName} on ${actualSerializer.serialDescriptor.kind.name} kind serialized data.`
      );
    }
    if (result.constructor !== Object) {
      // When the actual serializer returns the origin object directly (without creating a new instance),
      // we create a shallow copy of it and attach a type mark to this copy.
      // This approach ensures we don't pollute the origin object.
      result = ObjectUtils.shallowCopy(result, encoder.newObject());
    }
    result['polymorphic_type'] = actualSerializer.serialDescriptor.serialName;
    return result;
  }

  deserialize(decoder: Decoder, plain: ESObject): T {
    const typeMarkValue = this.peekTypeMarkValue(plain);
    const deserializer = decoder.serializersModule.getConcretePolymorphicDeserializer<T>(
      this.baseClassKey, this.genericTypes, typeMarkValue);
    return deserializer.deserialize(decoder, plain);
  }

  private peekTypeMarkValue(plain: ESObject): string {
    if (!TypeUtils.isObject(plain)) {
      throw new SerializationError(
        SerializationErrorCodes.POLYMORPHIC_TYPE_MARK_MISSING,
        `Cannot find polymorphic type mark for base class ${this.displayName} on non-object serialized data.`
      );
    }
    return this.peekTypeMarkValueViaObject(plain);
  }

  private peekTypeMarkValueViaObject(plain: object): string {
    const typeMarkValue: ESObject = plain?.['polymorphic_type'];
    if (typeof typeMarkValue !== 'string' || typeMarkValue === '') {
      throw new SerializationError(
        SerializationErrorCodes.POLYMORPHIC_TYPE_MARK_MISSING,
        `Cannot find polymorphic type mark for base class ${this.displayName} in serialized data.`
      );
    }
    return typeMarkValue;
  }
}