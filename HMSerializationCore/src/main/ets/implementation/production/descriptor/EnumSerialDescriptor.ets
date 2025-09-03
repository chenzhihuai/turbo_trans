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
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { SerialKind } from '../../../interface/SerialKind';
import { buildSerialDescriptor, SerialDescriptorBuilderImpl } from './UniversalSerialDescriptor';

/**
 * todo by 叶宁 补充注释
 * @param serialName
 * @param buildAction
 * @param genericArguments
 * @returns
 */
export function buildEnumSerialDescriptor<T extends string | number>(
  serialName: string,
  enumMembers: readonly (readonly [string, T])[],
): SerialDescriptor {
  const builder = new SerialDescriptorBuilderImpl(serialName, SerialKind.ENUM, []);
  enumMembers.forEach(enumMember => {
    builder.element({
      elementName: enumMember[0],
      // It doesn't matter what kind we use here.
      descriptor: buildSerialDescriptor(`${serialName}.${enumMember[0]}`, SerialKind.ENUM)
    });
  });
  return builder.build();
}