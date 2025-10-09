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
import { SerialDescriptor } from '../../interface/SerialDescriptor';
import { SerialKind } from '../../interface/SerialKind';
import { buildSerialDescriptor, SerialDescriptorBuilderImpl } from './UniversalSerialDescriptor';

/**
 * Builds a serial descriptor specifically for enum types.
 *
 * Creates a descriptor that defines the structure of an enum, including all its members.
 * Each enum member is added as an element to the descriptor with its name and a nested descriptor.
 *
 * @param { string } serialName - The unique name identifying the enum type in the serialization context.
 * @param { readonly (readonly [string, T])[] } enumMembers - Array of enum member tuples, where each tuple contains:
 *   - [0]: The string name of the enum member
 *   - [1]: The enum member's value (string or number)
 * @returns { SerialDescriptor } A constructed `SerialDescriptor` instance configured for enum serialization.
 * @param { T } - The type of enum member values, restricted to string or number
 * @see { buildSerialDescriptor } - Used internally to create nested descriptors for enum members.
 * @see { SerialKind.ENUM } - The specific serial kind used for enum descriptors.
 */
export function buildEnumSerialDescriptor<T extends string | number>(
  serialName: string,
  enumMembers: readonly (readonly [string, T])[],
): SerialDescriptor {
  const builder = new SerialDescriptorBuilderImpl(serialName, SerialKind.ENUM);
  enumMembers.forEach(enumMember => {
    builder.element({
      elementName: enumMember[0],
      // It doesn't matter what kind we use here.
      descriptor: buildSerialDescriptor(`${serialName}.${enumMember[0]}`, SerialKind.ENUM)
    });
  });
  return builder.build();
}
