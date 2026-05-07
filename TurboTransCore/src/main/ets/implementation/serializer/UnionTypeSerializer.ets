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
import { SerialKind } from '../../interface/SerialKind';
import { TurboTransError } from '../../interface/TurboTransError';
import { TurboTransLogger } from '../../interface/TurboTransLogger';
import { ClassKey, FixedTypeKey, GenericClassKey, UnionTypeKey } from '../../interface/TypeKey';
import { InternalConstants } from '../../InternalConstants';
import { ObjectUtils } from '../../util/ObjectUtils';
import { TypeUtils } from '../../util/TypeUtils';
import { buildSerialDescriptor } from '../descriptor/UniversalSerialDescriptor';
import { BigintSerializer } from './BigintSerializer';
import { BooleanSerializer } from './BooleanSerializer';
import { NullSerializer } from './NullSerializer';
import { NumberSerializer } from './NumberSerializer';
import { StringSerializer } from './StringSerializer';
import { UndefinedSerializer } from './UndefinedSerializer';

/**
 * @brief The serializer for union type serialization and deserialization.
 */
export class UnionTypeSerializer<T> extends Serializer<T> {
  public readonly unionTypeKey: UnionTypeKey;
  private readonly displayName: string;
  public readonly serialName: string;
  public readonly serialDescriptor: SerialDescriptor;

  constructor(unionTypeKey: UnionTypeKey) {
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
              const _exhaustiveCheck: FixedTypeKey | ClassKey | GenericClassKey = singleValueKey;
              break;
          }
        });
      }
    );
  }

  serialize(encoder: Encoder, value: T): ESObject {
    const concreteSerializer =
      encoder.serializersModule.getConcreteUnionTypeSerializer(this.unionTypeKey, value);
    let result: ESObject = concreteSerializer.serialize(encoder, value);
    if (TypeUtils.isObject(result)) {
      if (result.constructor !== Object) {
        // When the actual serializer returns the origin object directly (without creating a new instance),
        // we create a shallow copy of it and attach a type mark to this copy.
        // This approach ensures we don't pollute the origin object.
        result = ObjectUtils.shallowCopy(result, encoder.newObject());
      }
      result[InternalConstants.DEFAULT_UNION_TYPE_MARK_KEY] = concreteSerializer.serialDescriptor.serialName;
    }
    return result;
  }

  deserialize(decoder: Decoder, plain: ESObject): T {
    const serialName = this.retrieveSerialName(plain);
    const deserializer =
      decoder.serializersModule.getConcreteUnionTypeDeserializer<T>(this.unionTypeKey, serialName);
    if (deserializer === undefined) {
      const typeName = TypeUtils.getDisplayNameOfValue(plain);
      const unionTypeName = this.displayName;
      TurboTransLogger.error(TurboTransError.NO_VALID_UNION_TYPE_MEMBER, 'deserialize', typeName, unionTypeName);
      throw new SerializationError(
        SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER,
        `Cannot deserialize \`${typeName}\` type value via any member of union type \`${unionTypeName}\`.`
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
        TurboTransLogger.error(TurboTransError.INVALID_UNION_TYPE_VALUE, 'deserialize', jsType, this.displayName);
        throw new SerializationError(
          SerializationErrorCodes.INVALID_UNION_TYPE_VALUE,
          `Cannot deserialize \`${jsType}\` type value via union type \`${this.displayName}\`.`
        );
      default:
        const _exhaustiveCheck: never = jsType;
        return _exhaustiveCheck;
    }
  }

  private peekTypeMarkValueViaObject(plain: object): string {
    const typeMarkValue: ESObject = plain?.[InternalConstants.DEFAULT_UNION_TYPE_MARK_KEY];
    if (typeof typeMarkValue !== 'string' || typeMarkValue === '') {
      TurboTransLogger.error(TurboTransError.UNION_TYPE_MARK_MISSING, this.displayName);
      throw new SerializationError(
        SerializationErrorCodes.UNION_TYPE_MARK_MISSING,
        `Cannot find union type mark for union type \`${this.displayName}\` on serialized data.`
      );
    }
    return typeMarkValue;
  }
}