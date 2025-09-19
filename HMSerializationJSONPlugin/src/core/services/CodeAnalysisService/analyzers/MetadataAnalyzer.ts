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

import * as Handlebars from 'handlebars';
import {StringConstants} from '../../../constants'
import {
  GenerationMetadata,
  GenericStructure,
  PropertyInfo,
  PropertyKind
} from '../../../Types'
import { SerializerRegistry } from '../../../utils/SerializerRegistry'

export class MetadataAnalyzer {
  static generatePropertyMetadata(property: PropertyInfo, genericContext?: Map<string, string>): GenerationMetadata {
    const serializerInfo = SerializerRegistry.getSerializerInfo(property.kind);

    // 应用泛型参数替换
    const resolvedProperty = this.applyGenericParameterSubstitution(property, genericContext);
    
    // 生成专属的实例化模板
    const instantiationTemplate = this.generateInstantiationTemplate(resolvedProperty.genericStructure!, serializerInfo.instantiationTemplate);
    
    // 提取依赖信息
    const dependencies = this.extractDependencies(resolvedProperty);
    
    const decoderType = this.makeTypeNullable(property.tsTypeText)
    
    const serializerTypeDeclaration = this.generateSerializerTypeDeclaration(property.genericStructure!, serializerInfo.name)
    
    // 检查是否需要类型断言（字符串枚举）
    const needsTypeAssertion = this.needsTypeAssertion(resolvedProperty);

    return {
      serializerName: serializerInfo.name,
      serializerTypeDeclaration: serializerTypeDeclaration,
      instantiationTemplate: instantiationTemplate,
      dependencies: dependencies,
      encodeMethod: serializerInfo.encodeMethod,
      decodeMethod: serializerInfo.decodeMethod,
      decoderType,
      needsTypeAssertion: needsTypeAssertion
    };
  }

  private static generateSerializerTypeDeclaration(structure: GenericStructure, serializerName: string): string {
    const typeParams = this.generateSerializerTypeParameters(structure);

    if (typeParams) {
      return `${serializerName}<${typeParams}>`;
    } else {
      return serializerName;
    }
  }

  private static generateSerializerTypeParameters(structure: GenericStructure): string | null {
    switch (structure.kind) {
      // 基础类型没有泛型参数，使用 INSTANCE
      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
      case PropertyKind.NULL:
      case PropertyKind.UNDEFINED:
        return null;
      case PropertyKind.ENUM:
        return structure.enumInfo!.valueType!
      case PropertyKind.OBJECT:
      case PropertyKind.GENERIC:
        return structure.originalTypeText;

      // 数组类型：ArraySerializer<ElementType>
      case PropertyKind.ARRAY:
        return structure.elementType!;

      // Set类型：SetSerializer<ElementType>
      case PropertyKind.SET:
        return structure.elementType!;

      // Map类型：MapSerializer<KeyType, ValueType>
      case PropertyKind.MAP:
        const keyType = structure.keyType;
        const valueType = structure.valueType;
        return `${keyType}, ${valueType}`;

      // 联合类型：UnionTypeSerializer<MemberType1 | MemberType2>
      case PropertyKind.UNION:
        return structure.unionTypeInfo!.memberTypes!.join(' | ');

      // Optional类型：OptionalSerializer<T> - 不需要泛型参数
      case PropertyKind.OPTIONAL:
      case PropertyKind.NULLABLE:
        return ''; // OptionalSerializer 和 NullableSerializer 不需要显式泛型参数
    }
  }

  private static makeTypeNullable(typeText: string): string {
    // 如果已经包含undefined，直接返回
    if (typeText.includes(StringConstants.TYPE_UNDEFINED)) {
      return typeText;
    }

    // 否则添加undefined
    return `${typeText} | ${StringConstants.TYPE_UNDEFINED}`;
  }

  private static generateInstantiationTemplate(structure: GenericStructure, instantiationTemplate: string): string {
    if (!structure || !structure.kind) {
      throw new Error(`Invalid structure passed to generateInstantiationTemplate: ${JSON.stringify(structure)}`);
    }

    switch (structure.kind) {
      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
      case PropertyKind.NULL:
      case PropertyKind.UNDEFINED:
        return instantiationTemplate;

      case PropertyKind.ARRAY:
      case PropertyKind.SET:
        return this.generateArrayOrSetInstantiation(structure, instantiationTemplate);

      case PropertyKind.MAP:
        return this.generateMapInstantiation(structure, instantiationTemplate);

      case PropertyKind.ENUM:
        return this.generateEnumInstantiation(structure, instantiationTemplate);

      case PropertyKind.UNION:
        return this.generateUnionInstantiation(structure, instantiationTemplate);

      case PropertyKind.OPTIONAL:
      case PropertyKind.NULLABLE:
        return this.generateOptionalOrNullableInstantiation(structure, instantiationTemplate);

      case PropertyKind.OBJECT:
      case PropertyKind.GENERIC:
        return this.generateObjectOrGenericInstantiation(structure, instantiationTemplate);
    }
  }

  private static generateArrayOrSetInstantiation(structure: GenericStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });

    const elementType = structure.elementType!;
    if (!structure.nestedStructure) {
      throw new Error(`Array/Set structure missing nestedStructure: ${JSON.stringify(structure)}`);
    }
    const elementSerializerInfo = SerializerRegistry.getSerializerInfo(structure.nestedStructure.kind);
    const elementSerializer = this.generateInstantiationTemplate(structure.nestedStructure, elementSerializerInfo.instantiationTemplate);

    return template({elementType, elementSerializer});
  }

  private static generateMapInstantiation(structure: GenericStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true })

    const keyType = structure.keyType!;
    const valueType = structure.valueType!;
    const keySerializer = this.generateInstantiationTemplate(structure.keyStructure!, SerializerRegistry.getSerializerInfo(structure.keyStructure!.kind).instantiationTemplate);
    const valueSerializer = this.generateInstantiationTemplate(structure.valueStructure!, SerializerRegistry.getSerializerInfo(structure.valueStructure!.kind).instantiationTemplate);

    return template({keyType, valueType, keySerializer, valueSerializer});
  }

  private static generateObjectOrGenericInstantiation(structure: GenericStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });
    return template({typeName: structure.originalTypeText});
  }

  private static generateUnionInstantiation(structure: GenericStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });

    // 区分基础类型（需要引号）和对象类型（不需要引号）
    const primitiveTypes = ['undefined', 'null', 'boolean', 'number', 'string', 'bigint'];
    const unionTypes = structure.unionTypeInfo!.memberTypes!.map(type => {
      return primitiveTypes.includes(type) ? `'${type}'` : type;
    }).join(', ');
    const typeDeclaration = structure.unionTypeInfo!.memberTypes!.join(' | ');

    return template({ unionTypes, typeDeclaration });
  }

  private static generateOptionalOrNullableInstantiation(structure: GenericStructure, instantiationTemplate: string): string {
    if (!structure.nestedStructure) {
      throw new Error(`OptionalSerializer/NullableSerializer requires nestedStructure`);
    }

    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });
    const innerSerializer = this.generateInstantiationTemplate(structure.nestedStructure, SerializerRegistry.getSerializerInfo(structure.nestedStructure.kind).instantiationTemplate);

    return template({ innerSerializer });
  }

  private static generateEnumInstantiation(structure: GenericStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });

    const enumType = structure.enumInfo!.valueType!;
    const enumName = `'${structure.enumInfo!.enumName!}'`;
    const enumMembers = structure.enumInfo!.members.map(member =>
      `['${member.name}', ${member.literalValue}]`
    ).join(', ');

    return template({enumType, enumName, enumMembers});
  }

  private static extractDependencies(property: PropertyInfo): string[] {
    const dependencies: string[] = [];
    
    // 从泛型结构提取依赖
    if (property.genericStructure) {
      dependencies.push(...property.genericStructure.dependencies);
    }
    
    // 从联合类型提取依赖
    if (property.unionTypeInfo) {
      dependencies.push(...property.unionTypeInfo.memberTypes);
    }
    
    // 对象类型依赖
    if (property.kind === PropertyKind.OBJECT) {
      dependencies.push(property.tsTypeText);
    }
    
    // 枚举类型依赖
    if (property.kind === PropertyKind.ENUM && property.enumInfo) {
      dependencies.push(property.enumInfo.enumName);
    }
    
    // 去重并过滤原始类型
    const primitiveTypes = ['string', 'number', 'boolean', 'bigint', 'null', 'undefined'];
    return [...new Set(dependencies)].filter(dep => !primitiveTypes.includes(dep.toLowerCase()));
  }

  // ============= 泛型参数上下文处理 =============

  /**
   * 应用泛型参数替换
   * @param property 原始属性信息
   * @param genericContext 泛型参数映射 T -> User, K -> string
   * @returns 替换后的属性信息
   */
  private static applyGenericParameterSubstitution(property: PropertyInfo, genericContext?: Map<string, string>): PropertyInfo {
    if (!genericContext || genericContext.size === 0) {
      return property;
    }

    // 深拷贝属性对象以避免修改原始数据
    const resolvedProperty: PropertyInfo = {
      ...property,
      tsTypeText: this.substituteGenericParameters(property.tsTypeText, genericContext)
    };

    // 处理泛型结构的参数替换
    if (property.genericStructure) {
      resolvedProperty.genericStructure = this.substituteGenericStructure(property.genericStructure, genericContext);
    }

    // 处理联合类型的参数替换
    if (property.unionTypeInfo) {
      resolvedProperty.unionTypeInfo = {
        ...property.unionTypeInfo,
        memberTypes: property.unionTypeInfo.memberTypes.map(type => 
          this.substituteGenericParameters(type, genericContext)
        )
      };
    }

    return resolvedProperty;
  }

  /**
   * 在字符串中替换泛型参数
   * @param typeText 类型文本 "Array<T>"
   * @param genericContext 泛型映射 T -> User
   * @returns 替换后的类型文本 "Array<User>"
   */
  private static substituteGenericParameters(typeText: string, genericContext: Map<string, string>): string {
    let result = typeText;
    
    for (const [genericParam, concreteType] of genericContext) {
      // 使用精确的单词边界匹配，避免部分匹配（如T不应该匹配到TUser）
      const regex = new RegExp(`\\b${genericParam}\\b`, 'g');
      result = result.replace(regex, concreteType);
    }
    
    return result;
  }

  /**
   * 递归替换泛型结构中的参数
   * @param structure 原始泛型结构
   * @param genericContext 泛型映射
   * @returns 替换后的泛型结构
   */
  private static substituteGenericStructure(structure: GenericStructure, genericContext: Map<string, string>): GenericStructure {
    const substituted: GenericStructure = {
      ...structure,
      dependencies: structure.dependencies.map(dep => 
        this.substituteGenericParameters(dep, genericContext)
      )
    };

    // 替换各种类型字段
    if (structure.elementType) {
      substituted.elementType = this.substituteGenericParameters(structure.elementType, genericContext);
    }
    
    if (structure.keyType) {
      substituted.keyType = this.substituteGenericParameters(structure.keyType, genericContext);
    }
    
    if (structure.valueType) {
      substituted.valueType = this.substituteGenericParameters(structure.valueType, genericContext);
    }

    // 递归处理嵌套结构
    if (structure.nestedStructure) {
      substituted.nestedStructure = this.substituteGenericStructure(structure.nestedStructure, genericContext);
    }

    return substituted;
  }

  /**
   * 检查是否需要类型断言
   * 字符串枚举需要类型断言：(decoded as EnumType)
   */
  private static needsTypeAssertion(property: PropertyInfo): boolean {
    return property.kind === PropertyKind.ENUM &&
           property.enumInfo?.valueType === 'string';
  }
}