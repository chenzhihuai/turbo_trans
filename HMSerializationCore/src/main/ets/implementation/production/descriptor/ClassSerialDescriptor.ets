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
import { StructureKind } from '../../../interface/SerialKind';
import {
  buildSerialDescriptor, SerialDescriptorBuilder
} from './UniversalSerialDescriptor';

/**
 * todo by 叶宁 补充本文件注释
 * @param serialName
 * @param buildAction
 * @param genericArguments
 * @returns
 */
export function buildClassSerialDescriptor(
  serialName: string,
  buildAction: (builder: SerialDescriptorBuilder) => void,
  ...genericArguments: SerialDescriptor[]
): SerialDescriptor {
  return buildSerialDescriptor(serialName, StructureKind.CLASS, buildAction, ...genericArguments);
}