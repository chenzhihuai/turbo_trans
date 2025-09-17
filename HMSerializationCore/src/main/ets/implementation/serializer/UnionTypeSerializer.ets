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
  BigintSerializer,
  BooleanSerializer,
  buildSerialDescriptor,
  NullSerializer,
  NumberSerializer,
  SerialKind,
  UndefinedSerializer
} from '../../../../../Index';
import { Decoder } from '../../interface/Decoding';
import { Encoder } from '../../interface/Encoding';
import { SerialDescriptor } from '../../interface/SerialDescriptor';
import { SerializationError } from '../../interface/SerializationError';
import { SerializationErrorCodes } from '../../interface/SerializationErrorCodes';
import { Serializer } from '../../interface/Serializer';
import { ClassKey, FixedTypeKey, GenericClassKey, UnionTypeKey } from '../../interface/TypeKey';
import { TypeUtils } from '../../util/TypeUtils';
import { StringSerializer } from './StringSerializer';

/**
 * @brief The serializer for union type serialization and deserialization.
 */
export class UnionTypeSerializer<T> extends Serializer<T> {
  readonly unionTypeKey: UnionTypeKey<T>;
  private readonly displayName: string;
  readonly serialName: string;
  readonly serialDescriptor: SerialDescriptor;

  constructor(unionTypeKey: UnionTypeKey<T>) {
    super();
    this.unionTypeKey = unionTypeKey;
    this.displayName = TypeUtils.getDisplayName(this.unionTypeKey);
    this.serialName = `.UnionType${this.displayName}`;
    this.serialDescriptor = buildSerialDescriptor(
      this.serialName,
      SerialKind.UNION_TYPE,
      builder => {
        this.unionTypeKey.forEach((singleValueKey, index) => {
          const elementName = `${index}`;
          switch (singleValueKey) {
            case 'undefined':
              builder.element({ elementName, descriptor: UndefinedSerializer.INSTANCE.serialDescriptor });
              break;
            case 'null':
              builder.element({ elementName, descriptor: NullSerializer.INSTANCE.serialDescriptor });
              break;
            case 'boolean':
              builder.element({ elementName, descriptor: BooleanSerializer.INSTANCE.serialDescriptor });
              break;
            case 'number':
              builder.element({ elementName, descriptor: NumberSerializer.INSTANCE.serialDescriptor });
              break;
            case 'string':
              builder.element({ elementName, descriptor: StringSerializer.INSTANCE.serialDescriptor });
              break;
            case 'bigint':
              builder.element({ elementName, descriptor: BigintSerializer.INSTANCE.serialDescriptor });
              break;
            default:
              const _exhaustiveCheck: FixedTypeKey<T> | ClassKey<T> | GenericClassKey<T> = singleValueKey;
              break;
          }
        });
      }
    );
  }

  serialize(encoder: Encoder, value: T): ESObject {
    const concreteSerializer =
      encoder.serializersModule.getConcreteUnionTypeSerializer(this.unionTypeKey, value);
    const result: ESObject = concreteSerializer.serialize(encoder, value);
    if (TypeUtils.isObject(result)) {
      result['union_type'] = concreteSerializer.serialDescriptor.serialName;
    }
    return result;
  }

  deserialize(decoder: Decoder, plain: ESObject): T {
    const serialName = this.retrieveSerialName(plain);
    const deserializer =
      decoder.serializersModule.getConcreteUnionTypeDeserializer<T>(this.unionTypeKey, serialName);
    if (deserializer === undefined) {
      throw new SerializationError(
        SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER,
        `Cannot deserialize ${TypeUtils.getDisplayNameOfValue(plain)}} type value with any member of the union type ${this.displayName}.`
      );
    }
    return deserializer.deserialize(decoder, plain);
  }

  private retrieveSerialName(plain: ESObject): string {
    const jsType = TypeUtils.getJsTypeCompat(plain);
    switch (jsType) {
      case 'undefined':
      case 'null':
      case 'boolean':
      case 'number':
      case 'string':
      case 'bigint':
        return jsType;
      case 'object':
        return this.peekTypeMarkValueViaObject(plain as object);
      case 'function':
      case 'symbol':
        throw new SerializationError(
          SerializationErrorCodes.INVALID_UNION_TYPE_VALUE,
          `Cannot deserialize ${jsType} type value via union type ${this.displayName}.`
        );
      default:
        const _exhaustiveCheck: never = jsType;
        return _exhaustiveCheck;
    }
  }

  private peekTypeMarkValueViaObject(plain: object): string {
    const typeMarkValue: ESObject = plain?.['union_type'];
    if (typeof typeMarkValue !== 'string' || typeMarkValue === '') {
      throw new SerializationError(
        SerializationErrorCodes.UNION_TYPE_MARK_MISSING,
        `Cannot find union type mark for union type ${this.displayName} on serialized data.`
      );
    }
    return typeMarkValue;
  }
}