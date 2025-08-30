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
import { Decoder } from '../../../interface/Decoding';
import { Encoder } from '../../../interface/Encoding';
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { SerializationError } from '../../../interface/SerializationError';
import { SerializationErrorCodes } from '../../../interface/SerializationErrorCodes';
import { Serializer } from '../../../interface/Serializer';
import { SerializersModule } from '../../../interface/SerializersModule';
import { ClassKey, TypeKey } from '../../../interface/TypeKey';
import { TypeUtils } from '../../../util/TypeUtils';
import { buildClassSerialDescriptor } from '../descriptor/ClassSerialDescriptor';
import { StringSerializer } from './StringSerializer';

/**
 * @brief The serializer for polymorphic serialization and deserialization.
 */
export class PolymorphicSerializer<T> extends Serializer<T> {
  readonly baseClassKey: ClassKey<T>;
  readonly genericTypes: readonly TypeKey<ESObject>[];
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
    this.serialName = serializersModule.getContextual<T>(baseClassKey, this.genericTypes).serialName;
    this.serialDescriptor = buildClassSerialDescriptor(
      this.serialName,
      builder => {
        builder.element({ elementName: 'type', descriptor: StringSerializer.INSTANCE.serialDescriptor });
        builder.element({
          elementName: 'value',
          // todo by 叶宁 这里基本上只是把kotlin-serialization的写法搬过来了, 但是还不清楚这个descriptor有什么作用.
          descriptor: buildClassSerialDescriptor(`.Polymorphic<${TypeUtils.getDisplayName<T>(this.baseClassKey)}>`,
            () => {

            })
        });
      }
    );
  }

  serialize(encoder: Encoder, value: T): void {
    const serializer =
      encoder.serializersModule.getConcretePolymorphicSerializer(this.baseClassKey, value, this.genericTypes);
    if (serializer === undefined) {
      throw new SerializationError(
        SerializationErrorCodes.UNREGISTERED_SUBTYPE,
        `Sub type ${(value as object).constructor.name} is not found within ${TypeUtils.getDisplayName<T>(this.baseClassKey)} scope.`,
      );
    }
    encoder.encodeStructure(this.serialDescriptor, compositeEncoder => {
      compositeEncoder.encodeStringElement(this.serialDescriptor, 0, serializer.serialDescriptor.serialName);
      compositeEncoder.encodeSerializableElement(this.serialDescriptor, 1, serializer, value);
    });
  }

  deserialize(decoder: Decoder): T {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
      let typeMarkValue: string;
      try {
        typeMarkValue = compositeDecoder.decodeStringElement(this.serialDescriptor, 0);
      } catch (e) {
        throw new SerializationError(
          SerializationErrorCodes.POLYMORPHIC_TYPE_MARK_MISSING,
          `Type mark is missing in the serialized data of base class ${TypeUtils.getDisplayName<T>(this.baseClassKey)}.`,
        );
      }
      const deserializer = decoder.serializersModule.getConcretePolymorphicDeserializer<T>(
        this.baseClassKey, typeMarkValue, this.genericTypes);
      if (deserializer === undefined) {
        throw new SerializationError(
          SerializationErrorCodes.UNREGISTERED_SUBTYPE,
          `Sub type ${typeMarkValue} is not found within ${TypeUtils.getDisplayName<T>(this.baseClassKey)} scope.`,
        );
      }
      return compositeDecoder.decodeSerializableElement<T>(this.serialDescriptor, 1, deserializer);
    });
  }
}