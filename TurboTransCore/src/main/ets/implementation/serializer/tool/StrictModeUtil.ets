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
import { DecodedElementIndex, Decoder } from '../../../interface/Decoding';
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { SerializationError } from '../../../interface/SerializationError';
import { SerializationErrorCodes } from '../../../interface/SerializationErrorCodes';
import { TurboTransError } from '../../../interface/TurboTransError';
import { TurboTransLogger } from '../../../interface/TurboTransLogger';
import { TypeUtils } from '../../../util/TypeUtils';

/**
 * @brief A namespace providing utility methods specifically for strict deserialization mode.
 */
export namespace StrictModeUtil {

  /**
   * Verifies that the plain object is of object type;
   * throws a serialization error compliant with strict deserialization mode if not.
   * @throws { SerializationError } 1500 - Cannot begin structure on a non-structure kind
   * during deserialization in `strict` mode.
   */
  export function verifyObject(plain: ESObject, className: string): void | never {
    if (!TypeUtils.isObject(plain)) {
      TurboTransLogger.error(TurboTransError.CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND, className);
      throw new SerializationError(
        SerializationErrorCodes.CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND,
        `Cannot deserialize \`${className}\` from non-object serialized data in strict deserialization.`
      );
    }
  }

  /**
   * Parses all elements from a plain object.
   * Including validation logic for unknown properties and handling logic for ignorable properties.
   *
   * @param { Decoder } decoder - The decoder instance to use for deserialization.
   * @param { ESObject } plainObject - The serialized data to deserialize.
   * @param { SerialDescriptor } serialDescriptor - The serial descriptor of the target class.
   * @param { (elementValue: ESObject, elementIndex: number) => ESObject } parseElement - A function to parse and
   * convert individual element values (per their index).
   * @param { string } className - Name of the target class, used to contextualize error messages.
   * @returns A tuple where:
   *          - The first element is a boolean array indicating whether each descriptor-defined element was present.
   *          - The second element is an array containing parsed values of elements,
   *            ordered by their indices in the descriptor.
   * @throws { SerializationError } 1501 - Encountered unknown key during deserialization in `strict` mode
   * when `ignoreUnknownKeys` option is off.
   */
  export function parseElements(
    decoder: Decoder,
    plainObject: ESObject,
    serialDescriptor: SerialDescriptor,
    parseElement: (elementValue: ESObject, elementIndex: number) => ESObject,
    className: string
  ): [boolean[], ESObject[]] {
    const length = serialDescriptor.elementsCount;
    const seen: boolean[] = new Array(length).fill(false);
    const values: ESObject[] = new Array(length).fill(undefined);

    const entries: [string, ESObject][] = Object.entries(plainObject);
    for (let i = 0; i < entries.length; i++) {
      const entry: [string, ESObject] = entries[i];
      const key = entry[0];
      const value: ESObject = entry[1];
      const elementIndex = decoder.decodeElementIndex(serialDescriptor, key, value);

      switch (elementIndex) {
        case DecodedElementIndex.UNKNOWN_NAME:
          TurboTransLogger.error(TurboTransError.ENCOUNTER_UNKNOWN_KEY, key, className);
          throw new SerializationError(
            SerializationErrorCodes.ENCOUNTER_UNKNOWN_KEY,
            `Encounter unknown property \`${key}\` when deserialize \`${className}\`.`
          );
        case DecodedElementIndex.IGNORED_NAME:
          continue;
        default:
          seen[elementIndex] = true;
          values[elementIndex] = parseElement(value, elementIndex);
          break;
      }
    }
    return [seen, values];
  }

}