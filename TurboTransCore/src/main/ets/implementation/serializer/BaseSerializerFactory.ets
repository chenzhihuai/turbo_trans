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
import { SerializationError } from '../../interface/SerializationError';
import { SerializationErrorCodes } from '../../interface/SerializationErrorCodes';
import { Serializer } from '../../interface/Serializer';
import { SerializerFactory } from '../../interface/SerializerFactory';
import { TurboTransError } from '../../interface/TurboTransError';
import { TurboTransLogger } from '../../interface/TurboTransLogger';

/**
 * @brief Base serializer factory.
 * Encapsulates generic parameter serializers count validation logic.
 */
export abstract class BaseSerializerFactory<T> extends SerializerFactory<T> {
  public readonly serialName: string = this.getSerialName();
  private readonly REQUIRED_SERIALIZERS: number = this.getRequiredSerializersCount();

  /**
   * Get serial name for the corresponding class.
   * @returns Serial name for the corresponding class.
   */
  protected abstract getSerialName(): string;

  /**
   * Get required serializers count.
   * @returns Required serializers count.
   */
  protected abstract getRequiredSerializersCount(): number;

  getSerializer(...genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<T> {
    this.validateSerializers(genericArgumentsSerializers);
    return this.newSerializer(genericArgumentsSerializers);
  }

  private validateSerializers(genericArgumentsSerializers: Serializer<ESObject>[]): void {
    if (genericArgumentsSerializers.length < this.REQUIRED_SERIALIZERS) {
      const serializerName = this.getSerializerName();
      const requiredCount = this.REQUIRED_SERIALIZERS;
      const actualCount = genericArgumentsSerializers.length;
      TurboTransLogger.error(
        TurboTransError.GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT, serializerName, requiredCount, actualCount);
      throw new SerializationError(
        SerializationErrorCodes.GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT,
        `\`${serializerName}\` requires ${requiredCount} serializer parameter(s) but got ${actualCount}.`
      );
    }
  }

  /**
   * Create serializer instance, the generic parameter serializers count is already checked.
   * @param genericArgumentsSerializers Generic parameter serializers.
   * @returns Serializer instance.
   */
  protected abstract newSerializer(genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<T>;

  /**
   * Get the corresponding serializer class name, this name is only used in log.
   * @returns Serializer class name.
   */
  protected abstract getSerializerName(): string;
}

