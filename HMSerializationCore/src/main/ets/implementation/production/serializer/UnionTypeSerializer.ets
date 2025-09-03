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
import { buildSerialDescriptor, NullSerializer, SerialKind, UndefinedSerializer } from '../../../../../../Index';
import { Decoder } from '../../../interface/Decoding';
import { Encoder } from '../../../interface/Encoding';
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { SerializationError } from '../../../interface/SerializationError';
import { SerializationErrorCodes } from '../../../interface/SerializationErrorCodes';
import { Serializer } from '../../../interface/Serializer';
import { UnionTypeKey } from '../../../interface/TypeKey';
import { TypeUtils } from '../../../util/TypeUtils';
import { buildClassSerialDescriptor } from '../descriptor/ClassSerialDescriptor';
import { StringSerializer } from './StringSerializer';

/**
 * The serial name for union type serialization and deserialization.
 */
const SERIAL_NAME = '.UnionType';

/**
 * @brief The serializer for union type serialization and deserialization.
 */
export class UnionTypeSerializer<T> extends Serializer<T> {
  readonly unionTypeKey: UnionTypeKey<T>;
  readonly serialName: string = SERIAL_NAME;
  readonly serialDescriptor: SerialDescriptor;

  constructor(unionTypeKey: UnionTypeKey<T>) {
    super();
    this.unionTypeKey = unionTypeKey;
    this.serialDescriptor = buildSerialDescriptor(
      this.serialName,
      SerialKind.UNION_TYPE,
      builder => {
        builder.element({ elementName: 'type', descriptor: StringSerializer.INSTANCE.serialDescriptor });
        builder.element({
          elementName: 'value',
          descriptor: buildClassSerialDescriptor(`.UnionType<${TypeUtils.getDisplayName(this.unionTypeKey)}>`, () => {
            // 目前这里是不完整的, 只是因为coerceInputValues选项需要对联合类型中是否含有undefined、null进行判断,
            // 所以仅仅把这两个类型的element注册了, 之所以没有全做, 是因为非基础类型的element注册的比较复杂,
            // 需要依赖于serializersModule.resolveSerializer, 而目前无法获取serializersModule.
            // 毕竟UnionTypeSerializer可能直接被非泛型类的序列化器使用(通常来说是个单例序列化器), 从而脱离了serializersModule环境.
            this.unionTypeKey.forEach(singleValueKey => {
              if (singleValueKey === 'undefined') {
                builder.element({
                  elementName: singleValueKey,
                  descriptor: UndefinedSerializer.INSTANCE.serialDescriptor
                });
              } else if (singleValueKey === 'null') {
                builder.element({
                  elementName: singleValueKey,
                  descriptor: NullSerializer.INSTANCE.serialDescriptor
                });
              }
            });
          })
        });
      }
    );
  }

  serialize(encoder: Encoder, value: T): void {
    const concreteSerializer = encoder.serializersModule.getConcreteUnionTypeSerializer(this.unionTypeKey, value);
    encoder.encodeStructure(this.serialDescriptor, compositeEncoder => {
      compositeEncoder.encodeStringElement(this.serialDescriptor, 0, concreteSerializer.serialDescriptor.serialName);
      compositeEncoder.encodeSerializableElement(this.serialDescriptor, 1, concreteSerializer, value);
    });
  }

  deserialize(decoder: Decoder): T {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
      let typeMarkValue: string;
      try {
        typeMarkValue = compositeDecoder.decodeStringElement(this.serialDescriptor, 0);
      } catch (e) {
        throw new SerializationError(
          SerializationErrorCodes.UNION_TYPE_MARK_MISSING,
          `Union type mark is missing in the serialized data.`// todo by 叶宁 这个提示语怎么格式化
        );
      }
      const deserializer =
        decoder.serializersModule.getConcreteUnionTypeDeserializer<T>(this.unionTypeKey, typeMarkValue);
      if (deserializer === undefined) {
        throw new SerializationError(
          SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER,
          `Cannot process with any member of the union type during deserialization.`// todo by 叶宁 这个提示语怎么格式化
        );
      }
      return compositeDecoder.decodeSerializableElement<T>(this.serialDescriptor, 1, deserializer);
    });
  }
}