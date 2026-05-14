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

import { NewPropertyKind, NewTypeStructure, UnionTypeStructure } from '../../Types';
import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { CustomError, ErrorCodes } from '../../utils/CustomError';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';
import * as GeneratorUtil from './GeneratorUtil';

/**
 * 联合类型生成器
 * 特殊情况说明(其中 T 不包含 undefined 或 null)：
 * - `T | undefined`        会生成 OptionalSerializer<T>
 * - `T | null`             会生成 NullableSerializer<T>
 * - `T | null | undefined` 会生成 OptionalNullableSerializer<T>
 * - `null | undefined`     会生成 UnionTypeSerializer<null | undefined>
 */
class UnionTypeGenerator extends BaseTypeGenerator<UnionTypeStructure> {

  public readonly name = 'UnionTypeGenerator';
  public readonly kind = NewPropertyKind.UNION;
  private readonly variationAdapter: UnionTypeVariationAdapter;

  constructor() {
    super();
    this.variationAdapter = new ResponsibilityChainUnionTypeVariationAdapter([
      new OptionalAdapter(),
      new NullableAdapter(),
      new OptionalNullableAdapter(),
      new PlainUnionTypeAdapter()
    ]);
  }

  getBuiltInSerializerImports(structure: UnionTypeStructure): string[] {
    const { hasUndefinedMember, hasNullMember, otherMembers } = this.classifyUnionMembers(structure);
    const adapterHandleResult = this.variationAdapter.calcBuiltInSerializerImports(
      hasUndefinedMember, hasNullMember, otherMembers);
    if (!adapterHandleResult.handled) {
      throw new CustomError(adapterHandleResult.reason, ErrorCodes.INTERNAL_ERROR);
    }
    return adapterHandleResult.result;
  }

  private classifyUnionMembers(
    structure: UnionTypeStructure
  ): { hasUndefinedMember: boolean, hasNullMember: boolean, otherMembers: NewTypeStructure[] } {
    let hasUndefinedMember = false;
    let hasNullMember = false;
    const otherMembers: NewTypeStructure[] = [];
    structure.flattenUnionMembers().forEach(member => {
      if (member.kind === NewPropertyKind.UNDEFINED) {
        hasUndefinedMember = true;
      } else if (member.kind === NewPropertyKind.NULL) {
        hasNullMember = true;
      } else {
        otherMembers.push(member);
      }
    });
    return { hasUndefinedMember, hasNullMember, otherMembers };
  }

  generateTypeDeclaration(structure: UnionTypeStructure): string {
    const memberComposableTypeDeclarations =
      GeneratorUtil.generateComposableTypeDeclarations(structure.flattenUnionMembers());
    return memberComposableTypeDeclarations.join(' | ');
  }

  generateInstantiation(structure: UnionTypeStructure): string {
    const { hasUndefinedMember, hasNullMember, otherMembers } = this.classifyUnionMembers(structure);
    const typeDeclaration = this.generateTypeDeclaration(structure);
    const selfTypeKey = this.generateTypeKey(structure);
    const adapterHandleResult = this.variationAdapter.generateInstantiation(
      hasUndefinedMember, hasNullMember, otherMembers, typeDeclaration, selfTypeKey);
    if (!adapterHandleResult.handled) {
      throw new CustomError(adapterHandleResult.reason, ErrorCodes.INTERNAL_ERROR);
    }
    return adapterHandleResult.result;
  }

  getEncodeMethod(_structure: UnionTypeStructure): string {
    return 'encodeSerializableElement';
  }

  getDecodeMethod(_structure: UnionTypeStructure): string {
    return 'deserialize';
  }

  generateComposableTypeDeclaration(structure: UnionTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(_structure: UnionTypeStructure): boolean {
    return false;
  }

  generateTypeKey(structure: UnionTypeStructure): string {
    return `[${GeneratorUtil.generateTypeKeys(structure.flattenUnionMembers()).join(', ')}]`;
  }

  generateSendableTypeDeclaration(structure: UnionTypeStructure): string {
    const memberSendableTypeDeclarations =
      GeneratorUtil.generateSendableTypeDeclarations(structure.flattenUnionMembers());
    return memberSendableTypeDeclarations.join(' | ');
  }

  generatePropertyConversion(
    _structure: UnionTypeStructure,
    sourceValue: string,
    _direction: ConversionDirection
  ): string {
    // 联合类型的转换无法在编译时确定具体类型，直接传递
    // 实际转换由运行时的具体类型决定
    // 注意：这可能需要在运行时检查类型并调用相应的转换方法
    return sourceValue;
  }
}

interface UnionTypeVariationAdapter {
  calcBuiltInSerializerImports(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[]
  ): HandleResult<string[]>;

  generateInstantiation(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[],
    typeDeclaration: string,
    typeKey: string
  ): HandleResult<string>;
}

type HandleResult<T> = { handled: true, result: T } | { handled: false, reason: string };

class ResponsibilityChainUnionTypeVariationAdapter implements UnionTypeVariationAdapter {

  private readonly chain: readonly UnionTypeVariationAdapter[];

  constructor(chain: readonly UnionTypeVariationAdapter[]) {
    this.chain = [...chain];
  }

  calcBuiltInSerializerImports(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[]
  ): HandleResult<string[]> {
    for (const chainNode of this.chain) {
      const nodeHandleResult = chainNode.calcBuiltInSerializerImports(hasUndefinedMember, hasNullMember, otherMembers);
      if (nodeHandleResult.handled) {
        return nodeHandleResult;
      }
    }
    return { handled: false, reason: 'Cannot find an variation adapter for the union type variation.' };
  }

  generateInstantiation(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[],
    typeDeclaration: string,
    typeKey: string
  ): HandleResult<string> {
    for (const chainNode of this.chain) {
      const nodeHandleResult = chainNode.generateInstantiation(
        hasUndefinedMember, hasNullMember, otherMembers, typeDeclaration, typeKey);
      if (nodeHandleResult.handled) {
        return nodeHandleResult;
      }
    }
    return { handled: false, reason: 'Cannot find an variation adapter for the union type variation.' };
  }
}

abstract class BaseSpecialUnionTypeAdapter implements UnionTypeVariationAdapter {

  calcBuiltInSerializerImports(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[]
  ): HandleResult<string[]> {
    if (!this.canHandle(hasUndefinedMember, hasNullMember, otherMembers)) {
      return { handled: false, reason: 'Cannot handle this union type.' };
    }
    return {
      handled: true,
      result: [this.getSerializerName(), ...GeneratorUtil.collectBuiltInSerializerImports(...otherMembers)]
    };
  }

  generateInstantiation(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[],
    _typeDeclaration: string,
    _typeKey: string
  ): HandleResult<string> {
    if (!this.canHandle(hasUndefinedMember, hasNullMember, otherMembers)) {
      return { handled: false, reason: 'Cannot handle this union type.' };
    }
    const registry = NewTypeHandlerRegistry.getInstance();
    const serializerGenericParameter = registry.generateTypeDeclaration(otherMembers[0]);
    const primarySerializer = registry.generateInstantiation(otherMembers[0]);
    return {
      handled: true,
      result: `new ${this.getSerializerName()}<${serializerGenericParameter}>(${primarySerializer})`
    };
  }

  abstract canHandle(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[]
  ): boolean;

  abstract getSerializerName(): string;
}

class OptionalAdapter extends BaseSpecialUnionTypeAdapter {
  canHandle(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[]
  ): boolean {
    return hasUndefinedMember && !hasNullMember && otherMembers.length === 1;
  }

  getSerializerName(): string {
    return 'OptionalSerializer';
  }
}

class NullableAdapter extends BaseSpecialUnionTypeAdapter {
  canHandle(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[]
  ): boolean {
    return !hasUndefinedMember && hasNullMember && otherMembers.length === 1;
  }

  getSerializerName(): string {
    return 'NullableSerializer';
  }
}

class OptionalNullableAdapter extends BaseSpecialUnionTypeAdapter {
  canHandle(
    hasUndefinedMember: boolean,
    hasNullMember: boolean,
    otherMembers: readonly NewTypeStructure[]
  ): boolean {
    return hasUndefinedMember && hasNullMember && otherMembers.length === 1;
  }

  getSerializerName(): string {
    return 'OptionalNullableSerializer';
  }
}

class PlainUnionTypeAdapter implements UnionTypeVariationAdapter {

  calcBuiltInSerializerImports(
    _hasUndefinedMember: boolean,
    _hasNullMember: boolean,
    _otherMembers: readonly NewTypeStructure[]
  ): HandleResult<string[]> {
    // 普通的联合类型, 是使用 TypeKey 进行实例化的, 所以把联合类型序列化器导入就行了
    return { handled: true, result: ['UnionTypeSerializer'] };
  }

  generateInstantiation(
    _hasUndefinedMember: boolean,
    _hasNullMember: boolean,
    _otherMembers: readonly NewTypeStructure[],
    typeDeclaration: string,
    typeKey: string
  ): HandleResult<string> {
    return {
      handled: true,
      result: `new UnionTypeSerializer<${typeDeclaration}>(${typeKey})`
    };
  }
}

/**
 * 创建联合类型生成器
 * @return 联合类型生成器
 */
export function createUnionTypeGenerator(): ITypeGenerator<UnionTypeStructure> {
  return new UnionTypeGenerator();
}