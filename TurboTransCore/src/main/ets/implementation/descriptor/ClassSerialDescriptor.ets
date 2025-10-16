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
import { StructureKind } from '../../interface/SerialKind';
import {
  buildSerialDescriptor, SerialDescriptorBuilder
} from './UniversalSerialDescriptor';

/**
 * Builds a serial descriptor specifically for class types.
 *
 * This is the preferred method for creating serial descriptors for class structures,
 * as it explicitly uses the `StructureKind.CLASS` type. It wraps the generic
 * `buildSerialDescriptor` function with the appropriate kind parameter.
 *
 * @param { string } serialName - The unique name identifying the class type in the serialization context.
 * @param { (builder: SerialDescriptorBuilder) => void } buildAction - A function that configures the class descriptor
 *   by adding elements through the provided `SerialDescriptorBuilder`.
 * @returns { SerialDescriptor } A constructed `SerialDescriptor` instance configured for class serialization.
 * @see { buildSerialDescriptor } - The generic descriptor builder this method wraps.
 * @see { StructureKind.CLASS } - The specific structure kind used for class descriptors.
 */
export function buildClassSerialDescriptor(
  serialName: string,
  buildAction: (builder: SerialDescriptorBuilder) => void,
): SerialDescriptor {
  return buildSerialDescriptor(serialName, StructureKind.CLASS, buildAction);
}