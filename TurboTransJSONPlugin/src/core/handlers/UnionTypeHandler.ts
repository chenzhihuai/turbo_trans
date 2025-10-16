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

import { TypeNode, SyntaxKind, UnionTypeNode } from 'ts-morph';
import { PropertyKind, TypeStructure, SerializerMetadata, TypeDependency } from '../Types';
import { ITypeHandler, TypeContext, ConversionDirection } from './ITypeHandler';
import { BaseTypeHandler } from './BaseTypeHandler';
import { CustomError, ErrorCodes } from '../utils/CustomError';

type UnionPattern = 'optional' | 'nullable' | 'union';

abstract class UnionTypeHandler extends BaseTypeHandler implements ITypeHandler {
  abstract readonly name: string;
  abstract readonly kind: PropertyKind;
  abstract readonly priority: number;

  /**
   * 子类指定支持的联合类型模式
   */
  protected abstract readonly supportedPattern: UnionPattern;

  // ==================== 阶段1: 类型识别 ====================

  matches(typeNode: TypeNode): boolean {
    // 必须是UnionType
    if (typeNode.getKind() !== SyntaxKind.UnionType) {
      return false;
    }

    const unionType = typeNode as UnionTypeNode;
    const memberTypes = unionType.getTypeNodes();

    // 根据supportedPattern匹配不同的联合类型模式
    switch (this.supportedPattern) {
      case 'optional':
        // T | undefined （必须是2个成员，其中一个是undefined）
        return memberTypes.length === 2 &&
               memberTypes.some(t => t.getKind() === SyntaxKind.UndefinedKeyword);

      case 'nullable':
        // T | null （必须是2个成员，其中一个是null）
        return memberTypes.length === 2 &&
               memberTypes.some(t =>
                 t.getKind() === SyntaxKind.LiteralType && t.getText() === 'null'
               );

      case 'union':
        // 普通联合类型（其他所有联合类型）
        return true;

      default:
        return false;
    }
  }

  // ==================== 阶段2: 类型解析 ====================

  parse(typeNode: TypeNode, context: TypeContext): TypeStructure {
    const unionType = typeNode as UnionTypeNode;

    // 统一解析所有成员类型
    const members = this.parseUnionMembers(unionType, context);

    // 收集所有依赖
    const allDependencies: TypeDependency[] = [];
    let maxDepth = 0;
    members.forEach(member => {
      allDependencies.push(...member.dependencies);
      maxDepth = Math.max(maxDepth, member.depth);
    });

    return {
      kind: this.kind,
      depth: this.supportedPattern === 'union' ? 0 : maxDepth + 1,
      sourceText: typeNode.getText(),
      args: [],
      dependencies: allDependencies,
      unionDetails: members
    };
  }

  // ==================== 阶段3: 序列化器配置 ====================

  getSerializerMetadata(structure: TypeStructure, withParam?: string): SerializerMetadata {
    const serializerName = this.getSerializerName();
    const defaultInstantiation = this.generateInstantiation(structure);

    return {
      name: serializerName,
      typeDeclaration: this.generateTypeDeclaration(structure),
      instantiationTemplate: this.applyWithParam(withParam, defaultInstantiation, structure),
      encodeMethod: 'encodeSerializableElement',
      decodeMethod: 'deserialize',
      decoderType: `${structure.sourceText} | undefined`,
      needsTypeAssertion: false
    };
  }

  // ==================== 阶段4: 代码生成 ====================

  generateInstantiation(structure: TypeStructure): string {
    if (!structure.unionDetails || structure.unionDetails.length === 0) {
      throw new CustomError(`${this.name}: missing unionDetails`, ErrorCodes.UNION_STRUCTURE_NOT_FOUND);
    }

    const serializerName = this.getSerializerName();

    // Optional/Nullable: 找到非null/undefined的成员
    if (this.supportedPattern === 'optional' || this.supportedPattern === 'nullable') {
      if (structure.unionDetails.length !== 2) {
        throw new CustomError(`${this.name}: expected 2 union members`, ErrorCodes.UNION_EXPEDTED_TWO);
      }

      const excludeKind = this.supportedPattern === 'optional'
        ? PropertyKind.UNDEFINED
        : PropertyKind.NULL;

      const innerMember = structure.unionDetails.find(m => m.kind !== excludeKind);
      if (!innerMember) {
        throw new CustomError(`${this.name}: cannot find inner member`, ErrorCodes.UNION_INNER_NOT_FOUND);
      }

      const innerType = innerMember.sourceText;
      const { TypeHandlerRegistry } = require('./TypeHandlerRegistry');
      const innerHandler = TypeHandlerRegistry.getInstance().getHandlerForKind(innerMember.kind);

      const innerSerializer = innerHandler.generateInstantiation(innerMember);
      return `new ${serializerName}<${innerType}>(${innerSerializer})`;
    }

    // Union: 所有成员类型
    const primitiveTypes = ['undefined', 'null', 'boolean', 'number', 'string', 'bigint'];
    const unionTypes = structure.unionDetails.map(member => {
      return primitiveTypes.includes(member.sourceText)
        ? `'${member.sourceText}'`
        : member.sourceText;
    }).join(', ');

    const typeDeclaration = structure.unionDetails.map(member => member.sourceText).join(' | ');
    return `new ${serializerName}<${typeDeclaration}>([${unionTypes}])`;
  }

  generateTypeDeclaration(structure: TypeStructure): string {
    if (!structure.unionDetails || structure.unionDetails.length === 0) {
      throw new CustomError(`${this.name}: missing unionDetails`, ErrorCodes.UNION_STRUCTURE_NOT_FOUND);
    }

    const serializerName = this.getSerializerName();

    // Optional/Nullable: 找到非null/undefined的成员
    if (this.supportedPattern === 'optional' || this.supportedPattern === 'nullable') {
      const excludeKind = this.supportedPattern === 'optional'
        ? PropertyKind.UNDEFINED
        : PropertyKind.NULL;

      const innerMember = structure.unionDetails.find(m => m.kind !== excludeKind);
      if (!innerMember) {
        throw new CustomError(`${this.name}: cannot find inner member`, ErrorCodes.UNION_INNER_NOT_FOUND);
      }

      return `${serializerName}<${innerMember.sourceText}>`;
    }

    // Union: 所有成员类型
    const typeDeclaration = structure.unionDetails.map(member => member.sourceText).join(' | ');
    return `${serializerName}<${typeDeclaration}>`;
  }

  generateTypeKey(structure: TypeStructure): string {
    if (!structure.unionDetails || structure.unionDetails.length === 0) {
      throw new CustomError(`${this.name}: missing unionDetails`, ErrorCodes.UNION_STRUCTURE_NOT_FOUND);
    }

    // Optional/Nullable: [innerTypeKey, 'undefined'] 或 [innerTypeKey, 'null']
    if (this.supportedPattern === 'optional' || this.supportedPattern === 'nullable') {
      const excludeKind = this.supportedPattern === 'optional'
        ? PropertyKind.UNDEFINED
        : PropertyKind.NULL;
      const suffixKey = this.supportedPattern === 'optional' ? "'undefined'" : "'null'";

      const innerMember = structure.unionDetails.find(m => m.kind !== excludeKind);
      if (!innerMember) {
        throw new CustomError(`${this.name}: cannot find inner member`, ErrorCodes.UNION_INNER_NOT_FOUND);
      }

      const { TypeHandlerRegistry } = require('./TypeHandlerRegistry');
      const innerHandler = TypeHandlerRegistry.getInstance().getHandlerForKind(innerMember.kind);
      const innerTypeKey = innerHandler.generateTypeKey(innerMember);
      return `[${innerTypeKey}, ${suffixKey}]`;
    }

    // Union: 所有成员typeKey的数组
    const memberTypeKeys = structure.unionDetails.map(member => {
      const { TypeHandlerRegistry } = require('./TypeHandlerRegistry');
      const handler = TypeHandlerRegistry.getInstance().getHandlerForKind(member.kind);
      return handler.generateTypeKey(member);
    });

    return `[${memberTypeKeys.join(', ')}]`;
  }

  // ==================== Protected 工具方法 ====================

  /**
   * 解析联合类型的所有成员
   */
  protected parseUnionMembers(typeNode: UnionTypeNode, context: TypeContext): TypeStructure[] {
    const memberTypes = typeNode.getTypeNodes();
    const members: TypeStructure[] = [];

    for (const memberType of memberTypes) {
      const { TypeHandlerRegistry } = require('./TypeHandlerRegistry');
      const memberStructure = TypeHandlerRegistry.getInstance().parseType(memberType, {
        ...context,
        depth: context.depth + 1
      });
      members.push(memberStructure);
    }

    return members;
  }

  // ==================== Sendable转换 ====================

  generateSendableTypeDeclaration(structure: TypeStructure): string {
    if (!structure.unionDetails || structure.unionDetails.length === 0) {
      throw new CustomError(`${this.name}: missing unionDetails for Sendable type declaration`, ErrorCodes.UNION_STRUCTURE_NOT_FOUND);
    }

    // 递归获取TypeHandlerRegistry
    const registry = require('./TypeHandlerRegistry').TypeHandlerRegistry.getInstance();

    // 递归转换每个成员类型为Sendable类型
    const sendableMemberTypes = structure.unionDetails.map(member => {
      const handler = registry.getHandlerForKind(member.kind);
      if (!handler) {
        throw new CustomError(`${this.name}: no handler for member type: ${member.kind}`, ErrorCodes.HANDLER_NOT_FOUND);
      }
      return handler.generateSendableTypeDeclaration(member);
    });

    // 联合所有Sendable成员类型
    return sendableMemberTypes.join(' | ');
  }

  generatePropertyConversion(structure: TypeStructure, sourceValue: string, direction: ConversionDirection): string {
    // 联合类型的转换无法在编译时确定具体类型，直接传递
    // 实际转换由运行时的具体类型决定
    // 注意：这可能需要在运行时检查类型并调用相应的转换方法
    return sourceValue;
  }
}

class NullableHandler extends UnionTypeHandler {
  readonly name = 'NullableHandler';
  readonly kind = PropertyKind.NULLABLE;
  readonly priority = 95; // 高于普通UnionHandler
  protected readonly supportedPattern = 'nullable' as const;

  protected getSerializerName(): string {
    return 'NullableSerializer';
  }
}

class OptionalHandler extends UnionTypeHandler {
  readonly name = 'OptionalHandler';
  readonly kind = PropertyKind.OPTIONAL;
  readonly priority = 95; // 高于普通UnionHandler
  protected readonly supportedPattern = 'optional' as const;

  protected getSerializerName(): string {
    return 'OptionalSerializer';
  }
}

class UnionHandler extends UnionTypeHandler {
  readonly name = 'UnionHandler';
  readonly kind = PropertyKind.UNION;
  readonly priority = 85; // 低于Optional和Nullable，作为fallback
  protected readonly supportedPattern = 'union' as const;

  protected getSerializerName(): string {
    return 'UnionTypeSerializer';
  }
}

/**
 * 工厂函数：创建所有联合类型Handler
 * @returns 3个联合类型Handler实例
 *
 * 优先级顺序（从高到低）：
 * 1. OptionalHandler (95) - T | undefined
 * 2. NullableHandler (95) - T | null
 * 3. UnionHandler (85) - T | U | V (fallback)
 */
export function createUnionTypeHandlers(): ITypeHandler[] {
  return [
    new OptionalHandler(),
    new NullableHandler(),
    new UnionHandler()
  ];
}
