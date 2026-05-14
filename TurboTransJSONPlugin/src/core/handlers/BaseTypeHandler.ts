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

import { ConversionDirection, ITypeGenerator } from './ITypeHandler';
import {
  PropertyKind,
  SerializerMetadata,
  TypeStructure} from '../Types';

export abstract class BaseTypeGenerator<T extends TypeStructure> implements ITypeGenerator<T> {
  abstract readonly name: string;
  abstract readonly kind: PropertyKind;

  getSerializerMetadata(structure: T): SerializerMetadata {
    return {
      builtInSerializerImports: this.getBuiltInSerializerImports(structure),
      typeDeclaration: this.generateSerializerTypeDeclaration(structure),
      instantiationTemplate: this.generateInstantiation(structure),
      encodeMethod: this.getEncodeMethod(structure),
      decodeMethod: this.getDecodeMethod(structure),
      decoderType: `${this.generateComposableTypeDeclaration(structure)} | undefined`,
      needsTypeAssertion: this.getNeedsTypeAssertion(structure)
    };
  }

  abstract getBuiltInSerializerImports(structure: T): string[];

  generateSerializerTypeDeclaration(structure: T): string {
    return `Serializer<${this.generateSerializerParameter(structure)}>`;
  }

  protected generateSerializerParameter(structure: T): string {
    return this.generateTypeDeclaration(structure);
  }

  abstract generateTypeDeclaration(structure: T): string;

  abstract generateInstantiation(structure: T): string;

  abstract getEncodeMethod(structure: T): string;

  abstract getDecodeMethod(structure: T): string;

  abstract generateComposableTypeDeclaration(structure: T): string;

  abstract getNeedsTypeAssertion(structure: T): boolean;

  abstract generateTypeKey(structure: T): string;

  abstract generateSendableTypeDeclaration(structure: T): string;

  abstract generatePropertyConversion(structure: T, sourceValue: string, direction: ConversionDirection): string;
}