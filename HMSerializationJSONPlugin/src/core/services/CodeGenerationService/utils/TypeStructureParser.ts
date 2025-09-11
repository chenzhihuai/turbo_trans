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

import { TypeMappingUtils } from '../analyzers/TypeMappingUtils';
import { PropertyKind } from '../types/AnalysisTypes';
import { PropertyInfo } from '../../../Types';

/**
 * 类型结构信息接口
 */
export interface TypeStructureInfo {
  category: 'array' | 'set' | 'map' | 'generic' | 'object' | 'union' | 'enum';

  // Array/Set 相关
  elementType?: string;

  // Map 相关
  keyType?: string;
  valueType?: string;
  keyIsGeneric?: boolean;
  valueIsGeneric?: boolean;

  // Generic 相关
  genericParam?: string;
  paramIndex?: number;

  // Object 相关
  objectType?: string;

  // Union 相关
  unionTypes?: string[];

  // Enum相关
  enumTypes?: string;  // 枚举类型名称

  // 通用字段
  isGeneric: boolean;
}

/**
 * 增强的类型结构定义 - 支持复杂嵌套类型解析
 */
export interface ComplexTypeStructure {
  type: 'array' | 'set' | 'map' | 'union' | 'primitive' | 'object';
  
  // Array 类型
  elementType?: ComplexTypeStructure;
  isReadonly?: boolean;
  
  // Set 类型
  // elementType 复用上面的
  
  // Map 类型
  keyType?: ComplexTypeStructure;
  valueType?: ComplexTypeStructure;
  
  // Union 类型
  unionTypes?: string[];
  
  // Primitive/Object 类型
  typeName?: string;
}

/**
 * TypeStructureParser - 类型结构解析工具
 *
 * 职责：
 * 1. 解析TypeScript类型文本为结构化信息
 * 2. 识别泛型参数和集合类型
 * 3. 生成序列化器初始化代码
 * 4. 支持Array、Set、Map、泛型等复杂类型
 */
export class TypeStructureParser {
  static generatePropertySerializerInit(propertyName: string, property: PropertyInfo, genericParams: string[]): string {
    // 1. 解析类型结构，获取通用的类型信息
    const typeInfo = this.parseTypeStructure(property, genericParams);

    // 2. 根据类型信息生成相应的序列化器初始化代码
    return this.generateSerializerInitCode(propertyName, typeInfo, property);
  }

  private static generateSerializerInitCode(propertyName: string, typeInfo: TypeStructureInfo, property: PropertyInfo): string {
    switch (typeInfo.category) {
      case PropertyKind.ARRAY:
        return this.generateArraySerializerInit(propertyName, typeInfo);
      case PropertyKind.SET:
        return this.generateSetSerializerInit(propertyName, typeInfo);
      case PropertyKind.MAP:
        return this.generateMapSerializerInit(propertyName, typeInfo);
      case PropertyKind.GENERIC:
        return this.generateGenericSerializerInit(propertyName, typeInfo);
      case PropertyKind.UNION:
        return this.generateUnionSerializerInit(propertyName, typeInfo);
      case PropertyKind.OBJECT:
        return this.generateObjectSerializerInit(propertyName, typeInfo);
      case PropertyKind.ENUM:
        return this.generateEnumSerializerInit(propertyName, typeInfo, property);
      default:
        // 兜底逻辑，理论上不应该到达这里
        return `this.${propertyName} = /* TODO: Unknown type */ null;`;
    }
  }

  private static parseTypeStructure(property: PropertyInfo, genericParams: string[]): TypeStructureInfo {
    const cleanType = property.tsTypeText.trim();

    // Array类型：Array<T>, T[], ReadonlyArray<T>
    const arrayElementType = TypeMappingUtils.extractGenericArguments(cleanType);
    if (property.kind === 'array') {
      return {
        category: 'array',
        elementType: arrayElementType[0],
        isGeneric: genericParams.includes(arrayElementType[0])
      };
    }

    // Set类型：Set<T>, ReadonlySet<T>
    const setElementType = TypeMappingUtils.extractGenericArguments(cleanType);
    if (property.kind === 'set') {
      return {
        category: 'set',
        elementType: setElementType[0],
        isGeneric: genericParams.includes(setElementType[0])
      };
    }

    // Map类型：Map<K,V>, ReadonlyMap<K,V>
    const mapTypes = TypeMappingUtils.extractGenericArguments(cleanType);
    if (property.kind === 'map') {
      return {
        category: 'map',
        keyType: mapTypes[0],
        valueType: mapTypes[1],
        isGeneric: genericParams.includes(mapTypes[0]) || genericParams.includes(mapTypes[1]),
        keyIsGeneric: genericParams.includes(mapTypes[0]),
        valueIsGeneric: genericParams.includes(mapTypes[1])
      };
    }

    // Union类型：string | undefined, string | null, number | string 等
    const unionTypes = TypeMappingUtils.parseUnionType(cleanType);
    if (unionTypes) {
      return {
        category: 'union',
        unionTypes,
        isGeneric: unionTypes.some(type => genericParams.includes(type))
      };
    }

    // 枚举类型：处理枚举信息
    if (property.kind === 'enum') {
      return {
        category: 'enum',
        enumTypes: cleanType,
        isGeneric: false
      };
    }

    // 纯泛型参数
    if (genericParams.includes(cleanType)) {
      const paramIndex = genericParams.indexOf(cleanType);
      return {
        category: 'generic',
        genericParam: cleanType,
        paramIndex,
        isGeneric: true
      };
    }

    // 自定义对象类型
    return {
      category: 'object',
      objectType: cleanType,
      isGeneric: false
    };
  }

  private static generateArraySerializerInit(propertyName: string, typeInfo: TypeStructureInfo): string {
    const elementType = typeInfo.elementType!;

    if (typeInfo.isGeneric) {
      // 泛型数组：Array<T> -> new ArraySerializer<T>(tSerializer)
      const serializerParam = this.getGenericSerializerParamName(elementType);
      return `this.${propertyName} = new ArraySerializer<${elementType}>(${serializerParam});`;
    } else {
      // 使用增强的类型解析系统处理复杂嵌套
      try {
        const complexType = this.parseComplexType(elementType);
        const elementSerializer = this.generateSerializerForComplexType(complexType);
        return `this.${propertyName} = new ArraySerializer<${elementType}>(${elementSerializer});`;
      } catch (error) {
        // 兜底：使用原有逻辑
        const elementSerializer = this.resolveSerializerInstance(elementType);
        return `this.${propertyName} = new ArraySerializer<${elementType}>(${elementSerializer});`;
      }
    }
  }

  private static generateSetSerializerInit(propertyName: string, typeInfo: TypeStructureInfo): string {
    const elementType = typeInfo.elementType!;

    if (typeInfo.isGeneric) {
      const serializerParam = this.getGenericSerializerParamName(elementType);
      return `this.${propertyName} = new SetSerializer<${elementType}>(${serializerParam});`;
    } else {
      // 使用增强的类型解析系统处理复杂嵌套
      try {
        const complexType = this.parseComplexType(elementType);
        const elementSerializer = this.generateSerializerForComplexType(complexType);
        return `this.${propertyName} = new SetSerializer<${elementType}>(${elementSerializer});`;
      } catch (error) {
        // 兜底：使用原有逻辑
        const elementSerializer = this.resolveSerializerInstance(elementType);
        return `this.${propertyName} = new SetSerializer<${elementType}>(${elementSerializer});`;
      }
    }
  }

  private static generateMapSerializerInit(propertyName: string, typeInfo: TypeStructureInfo): string {
    const keyType = typeInfo.keyType!;
    const valueType = typeInfo.valueType!;

    let keySerializer: string;
    let valueSerializer: string;

    if (typeInfo.keyIsGeneric) {
      keySerializer = this.getGenericSerializerParamName(keyType);
    } else {
      try {
        const complexKeyType = this.parseComplexType(keyType);
        keySerializer = this.generateSerializerForComplexType(complexKeyType);
      } catch (error) {
        keySerializer = this.resolveSerializerInstance(keyType);
      }
    }

    if (typeInfo.valueIsGeneric) {
      valueSerializer = this.getGenericSerializerParamName(valueType);
    } else {
      try {
        const complexValueType = this.parseComplexType(valueType);
        valueSerializer = this.generateSerializerForComplexType(complexValueType);
      } catch (error) {
        valueSerializer = this.resolveSerializerInstance(valueType);
      }
    }

    return `this.${propertyName} = new MapSerializer<${keyType}, ${valueType}>(${keySerializer}, ${valueSerializer});`;
  }

  private static generateGenericSerializerInit(propertyName: string, typeInfo: TypeStructureInfo): string {
    const genericParam = typeInfo.genericParam!;
    const serializerParam = this.getGenericSerializerParamName(genericParam);
    return `this.${propertyName} = ${serializerParam};`;
  }

  private static generateUnionSerializerInit(propertyName: string, typeInfo: TypeStructureInfo): string {
    const unionTypes = typeInfo.unionTypes!;

    // 将联合类型转换为字符串数组格式，供 UnionTypeSerializer 使用
    const unionTypeStrings = unionTypes.map(type => {
      // 处理基础类型名称
      const normalizedType = type.trim().toLowerCase();
      switch (normalizedType) {
        case 'undefined':
          return 'undefined';
        case 'null':
          return 'null';
        case 'string':
          return 'string';
        case 'number':
          return 'number';
        case 'boolean':
          return 'boolean';
        case 'bigint':
          return 'bigint';
        default:
          return type.trim(); // 保持原始类型名称
      }
    });

    const unionTypeArray = unionTypeStrings.map(t => `'${t}'`).join(', ');
    const unionTypeGeneric = unionTypes.join(' | ');
    
    // 修复：添加泛型参数
    return `this.${propertyName} = new UnionTypeSerializer<${unionTypeGeneric}>([${unionTypeArray}]);`;
  }

  private static generateObjectSerializerInit(propertyName: string, typeInfo: TypeStructureInfo): string {
    const objectType = typeInfo.objectType!;
    const serializerInstance = this.resolveSerializerInstance(objectType);
    return `this.${propertyName} = ${serializerInstance};`;
  }

  /**
   * 生成枚举序列化器初始化代码
   * 
   * 数值枚举示例:
   * enum Habit { HAVE_FUN = 0, READING = 1, SPORT = 2 }
   * 生成: new EnumSerializer<number>('Habit', [['HAVE_FUN', 0], ['READING', 1], ['SPORT', 2]]);
   * 
   * 字符串枚举示例:
   * enum Sport { FOOTBALL = 'football', BASKETBALL = 'basketball', TENNIS = 'tennis' }
   * 生成: new EnumSerializer<string>('Sport', [['FOOTBALL', "football"], ['BASKETBALL', "basketball"], ['TENNIS', "tennis"]]);
   */
  private static generateEnumSerializerInit(propertyName: string, typeInfo: TypeStructureInfo, property: PropertyInfo): string {
    const enumType = typeInfo.enumTypes!;
    
    // 从属性中获取枚举信息
    const enumInfo = property.enumInfo;
    if (!enumInfo) {
      // 如果没有枚举信息，回退到通用处理（理论上不应该发生）
      console.warn(`枚举类型 ${enumType} 缺少枚举信息，使用通用序列化器`);
      return `this.${propertyName} = ${enumType}Serializer.INSTANCE;`;
    }

    // 生成枚举成员数组：[['HAVE_FUN', 0], ['READING', 1], ['SPORT', 2]]
    // 或 [['FOOTBALL', "football"], ['BASKETBALL', "basketball"]]
    const enumMembers = enumInfo.members.map(member => {
      return `['${member.name}', ${member.literalValue}]`;
    }).join(', ');

    // 根据枚举值类型确定泛型参数 (string | number)
    const genericType = enumInfo.valueType;
    
    // 生成完整的 EnumSerializer 初始化代码
    return `this.${propertyName} = new EnumSerializer<${genericType}>('${enumInfo.enumName}', [${enumMembers}]);`;
  }

  // ============= 工具方法 =============

  private static getGenericSerializerParamName(genericParam: string): string {
    return TypeMappingUtils.getGenericSerializerParamName(genericParam);
  }

  private static resolveSerializerInstance(typeName: string): string {
    const cleanType = typeName.trim();

    // 基础类型映射
    const primitiveSerializers: { [key: string]: string } = {
      'string': 'StringSerializer.INSTANCE',
      'number': 'NumberSerializer.INSTANCE',
      'boolean': 'BooleanSerializer.INSTANCE',
      'bigint': 'BigintSerializer.INSTANCE',
      'undefined': 'UndefinedSerializer.INSTANCE',
      'null': 'NullSerializer.INSTANCE'
    };

    const lowerType = cleanType.toLowerCase();
    if (primitiveSerializers[lowerType]) {
      return primitiveSerializers[lowerType];
    }

    // 自定义类型
    return `${cleanType}Serializer.INSTANCE`;
  }

  // ============= 增强类型解析系统 =============

  /**
   * 通用的复杂类型解析器 - 支持嵌套和多种数组语法
   */
  private static parseComplexType(typeText: string): ComplexTypeStructure {
    const cleanType = typeText.trim();
    
    // 1. 数组类型解析 - 支持多种语法
    if (this.isComplexArrayType(cleanType)) {
      return this.parseArrayType(cleanType);
    }
    
    // 2. Set类型解析
    if (this.isComplexSetType(cleanType)) {
      return this.parseSetType(cleanType);
    }
    
    // 3. Map类型解析  
    if (this.isComplexMapType(cleanType)) {
      return this.parseMapType(cleanType);
    }
    
    // 4. 联合类型解析
    if (this.isComplexUnionType(cleanType)) {
      return this.parseUnionTypeStructure(cleanType);
    }
    
    // 5. 基础类型和对象类型
    return this.parsePrimitiveOrObjectType(cleanType);
  }

  /**
   * 增强的数组类型检测
   */
  private static isComplexArrayType(typeText: string): boolean {
    return typeText.endsWith('[]') ||
      typeText.match(/^(?:ReadonlyArray|Array)<.+>$/) !== null;
  }

  /**
   * 增强的Set类型检测
   */
  private static isComplexSetType(typeText: string): boolean {
    return typeText.match(/^(?:ReadonlySet|Set)<.+>$/) !== null;
  }

  /**
   * 增强的Map类型检测
   */
  private static isComplexMapType(typeText: string): boolean {
    return typeText.match(/^(?:ReadonlyMap|Map)<.+,.+>$/) !== null;
  }

  /**
   * 增强的联合类型检测
   */
  private static isComplexUnionType(typeText: string): boolean {
    return typeText.includes('|') && !this.isComplexArrayType(typeText) && 
           !this.isComplexSetType(typeText) && !this.isComplexMapType(typeText);
  }

  /**
   * 解析数组类型 - 支持number[][][]和Array<Array<number>>语法
   */
  private static parseArrayType(typeText: string): ComplexTypeStructure {
    // 处理 number[][][] 语法
    const bracketMatch = typeText.match(/^(.+?)(\[\])+$/);
    if (bracketMatch) {
      const baseType = bracketMatch[1].trim();
      const bracketCount = (typeText.match(/\[\]/g) || []).length;
      return this.buildNestedArrayStructure(baseType, bracketCount);
    }
    
    // 处理 Array<T> 和 ReadonlyArray<T> 语法
    const genericMatch = typeText.match(/^(ReadonlyArray|Array)<(.+)>$/);
    if (genericMatch) {
      const isReadonly = genericMatch[1] === 'ReadonlyArray';
      const elementType = this.extractTypeFromGeneric(genericMatch[2]);
      return {
        type: 'array',
        elementType: this.parseComplexType(elementType),
        isReadonly
      };
    }
    
    throw new Error(`无法解析数组类型: ${typeText}`);
  }

  /**
   * 构建嵌套数组结构 - 处理number[][][]这样的语法
   */
  private static buildNestedArrayStructure(baseType: string, depth: number): ComplexTypeStructure {
    if (depth === 1) {
      return {
        type: 'array',
        elementType: this.parseComplexType(baseType)
      };
    }
    
    return {
      type: 'array', 
      elementType: this.buildNestedArrayStructure(baseType, depth - 1)
    };
  }

  /**
   * 解析Set类型
   */
  private static parseSetType(typeText: string): ComplexTypeStructure {
    const match = typeText.match(/^(ReadonlySet|Set)<(.+)>$/);
    if (match) {
      const isReadonly = match[1] === 'ReadonlySet';
      const elementType = this.extractTypeFromGeneric(match[2]);
      return {
        type: 'set',
        elementType: this.parseComplexType(elementType),
        isReadonly
      };
    }
    throw new Error(`无法解析Set类型: ${typeText}`);
  }

  /**
   * 解析Map类型 - 支持复杂嵌套
   */
  private static parseMapType(typeText: string): ComplexTypeStructure {
    const match = typeText.match(/^(ReadonlyMap|Map)<(.+)>$/);
    if (match) {
      const isReadonly = match[1] === 'ReadonlyMap';
      const genericContent = match[2];
      const [keyType, valueType] = this.splitMapTypeArguments(genericContent);
      
      return {
        type: 'map',
        keyType: this.parseComplexType(keyType),
        valueType: this.parseComplexType(valueType),
        isReadonly
      };
    }
    throw new Error(`无法解析Map类型: ${typeText}`);
  }

  /**
   * 解析联合类型结构
   */
  private static parseUnionTypeStructure(typeText: string): ComplexTypeStructure {
    const unionTypes = typeText.split('|').map(t => t.trim());
    return {
      type: 'union',
      unionTypes
    };
  }

  /**
   * 解析基础类型和对象类型
   */
  private static parsePrimitiveOrObjectType(typeText: string): ComplexTypeStructure {
    const primitiveTypes = ['string', 'number', 'boolean', 'bigint', 'null', 'undefined'];
    
    if (primitiveTypes.includes(typeText.toLowerCase())) {
      return {
        type: 'primitive',
        typeName: typeText
      };
    }
    
    return {
      type: 'object',
      typeName: typeText
    };
  }

  /**
   * 从泛型中提取类型 - 处理嵌套泛型
   */
  private static extractTypeFromGeneric(genericContent: string): string {
    // 简单情况直接返回
    if (!genericContent.includes('<') && !genericContent.includes(',')) {
      return genericContent.trim();
    }
    
    // 复杂情况需要正确处理嵌套
    let depth = 0;
    let result = '';
    for (let i = 0; i < genericContent.length; i++) {
      const char = genericContent[i];
      if (char === '<') {
        depth++;
      } else if (char === '>') {
        depth--;
      } else if (char === ',' && depth === 0) {
        // 顶层逗号，停止
        break;
      }
      result += char;
    }
    
    return result.trim();
  }

  /**
   * 分割Map类型参数 - 正确处理嵌套泛型
   */
  private static splitMapTypeArguments(genericContent: string): [string, string] {
    let depth = 0;
    let splitIndex = -1;
    
    for (let i = 0; i < genericContent.length; i++) {
      const char = genericContent[i];
      if (char === '<') {
        depth++;
      } else if (char === '>') {
        depth--;
      } else if (char === ',' && depth === 0) {
        splitIndex = i;
        break;
      }
    }
    
    if (splitIndex === -1) {
      throw new Error(`无法分割Map类型参数: ${genericContent}`);
    }
    
    const keyType = genericContent.substring(0, splitIndex).trim();
    const valueType = genericContent.substring(splitIndex + 1).trim();
    
    return [keyType, valueType];
  }

  /**
   * 统一的序列化器生成方法 - 基于ComplexTypeStructure
   */
  private static generateSerializerForComplexType(typeStructure: ComplexTypeStructure): string {
    switch (typeStructure.type) {
      case 'array':
        const elementSerializer = this.generateSerializerForComplexType(typeStructure.elementType!);
        return `new ArraySerializer(${elementSerializer})`;
        
      case 'set':
        const setElementSerializer = this.generateSerializerForComplexType(typeStructure.elementType!);
        return `new SetSerializer(${setElementSerializer})`;
        
      case 'map':
        const keySerializer = this.generateSerializerForComplexType(typeStructure.keyType!);
        const valueSerializer = this.generateSerializerForComplexType(typeStructure.valueType!);
        return `new MapSerializer(${keySerializer}, ${valueSerializer})`;
        
      case 'union':
        const unionTypes = typeStructure.unionTypes!.map(t => `'${t}'`).join(', ');
        const unionTypeGeneric = typeStructure.unionTypes!.join(' | ');
        return `new UnionTypeSerializer<${unionTypeGeneric}>([${unionTypes}])`;
        
      case 'primitive':
        return this.resolveSerializerInstance(typeStructure.typeName!);
        
      case 'object':
        return `${typeStructure.typeName!}Serializer.INSTANCE`;
        
      default:
        throw new Error(`不支持的类型结构: ${typeStructure.type}`);
    }
  }
}