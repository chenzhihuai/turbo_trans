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

import { PropertyKind } from '../types/AnalysisTypes';
import { PropertyInfo, Logger } from '../../..';

/**
 * TypeMappingUtils - 类型映射服务
 *
 * 负责PropertyKind到HarmonyOS序列化器的完整映射：
 * - 支持全部12个内置序列化器
 * - 提供编解码方法映射
 * - 生成序列化器配置
 * - 处理联合类型和多态类型的特殊映射
 */
export class TypeMappingUtils {
  static getSerializerForType(kind: PropertyKind, propertyName: string): string {
    switch (kind) {
      // 基础类型（单例INSTANCE模式）
      case PropertyKind.BOOLEAN:
        return 'BooleanSerializer';
      case PropertyKind.NUMBER:
        return 'NumberSerializer';
      case PropertyKind.STRING:
        return 'StringSerializer';
      case PropertyKind.BIGINT:
        return 'BigintSerializer';

      // 特殊原始类型（单例INSTANCE模式）
      case PropertyKind.NULL:
        return 'NullSerializer';
      case PropertyKind.UNDEFINED:
        return 'UndefinedSerializer';

      // 集合类型（泛型构造器模式）
      case PropertyKind.ARRAY:
        return 'ArraySerializer';
      case PropertyKind.MAP:
        return 'MapSerializer';
      case PropertyKind.SET:
        return 'SetSerializer';

      // 高级类型（特殊构造器模式）
      case PropertyKind.UNION:
        return 'UnionTypeSerializer';
      case PropertyKind.ENUM:
        return 'EnumSerializer';

      // 泛型与其他类
      case PropertyKind.OBJECT:
        return 'Serializer';
      case PropertyKind.GENERIC:
        return 'Serializer';

      default:
        Logger.warn(`${propertyName}====未知类型 ${kind}，使用Serializer作为默认值`);
        return 'Serializer';
    }
  }

  static getEncodeMethodForType(kind: PropertyKind, propertyName: string): string {
    switch (kind) {
      // 基础类型专用编码方法
      case PropertyKind.BOOLEAN:
        return 'encodeBooleanElement';
      case PropertyKind.NUMBER:
        return 'encodeNumberElement';
      case PropertyKind.STRING:
        return 'encodeStringElement';
      case PropertyKind.BIGINT:
        return 'encodeBigintElement';

      // 特殊原始类型专用方法
      case PropertyKind.NULL:
        return 'encodeNullElement';
      case PropertyKind.UNDEFINED:
        return 'encodeUndefinedElement';

      // 复合类型使用通用序列化方法
      case PropertyKind.OBJECT:
      case PropertyKind.ENUM:
      case PropertyKind.ARRAY:
      case PropertyKind.MAP:
      case PropertyKind.SET:
      case PropertyKind.GENERIC:
      case PropertyKind.UNION:
        return 'encodeSerializableElement';

      default:
        Logger.warn(`${propertyName}====未知类型 ${kind}，使用encodeSerializableElement作为默认值`);
        return 'encodeSerializableElement';
    }
  }

  static getDecodeMethodForType(kind: PropertyKind, propertyName: string): string {
    switch (kind) {
      // 基础类型专用解码方法
      case PropertyKind.BOOLEAN:
        return 'decodeBooleanElement';
      case PropertyKind.NUMBER:
        return 'decodeNumberElement';
      case PropertyKind.STRING:
        return 'decodeStringElement';
      case PropertyKind.BIGINT:
        return 'decodeBigintElement';

      // 特殊原始类型专用方法
      case PropertyKind.NULL:
        return 'decodeNullElement';
      case PropertyKind.UNDEFINED:
        return 'decodeUndefinedElement';

      // 复合类型使用通用反序列化方法
      case PropertyKind.OBJECT:
      case PropertyKind.ENUM:
      case PropertyKind.ARRAY:
      case PropertyKind.MAP:
      case PropertyKind.SET:
      case PropertyKind.GENERIC:
      case PropertyKind.UNION:
        return 'decodeSerializableElement';

      default:
        Logger.warn(`${propertyName}====未知类型 ${kind}，使用decodeSerializableElement作为默认值`);
        return 'decodeSerializableElement';
    }
  }

  // ============= 导入依赖分析 =============

  static analyzeRequiredSerializers(properties: PropertyInfo[]): string[] {
    const requiredImports = new Set<string>();

    properties.forEach(property => {
      switch (property.kind) {
        // 基础类型序列化器
        case PropertyKind.STRING:
          requiredImports.add('StringSerializer');
          break;
        case PropertyKind.NUMBER:
          requiredImports.add('NumberSerializer');
          break;
        case PropertyKind.BOOLEAN:
          requiredImports.add('BooleanSerializer');
          break;
        case PropertyKind.BIGINT:
          requiredImports.add('BigintSerializer');
          break;

        // 特殊原始类型序列化器
        case PropertyKind.NULL:
          requiredImports.add('NullSerializer');
          break;
        case PropertyKind.UNDEFINED:
          requiredImports.add('UndefinedSerializer');
          break;

        // 集合类型序列化器
        case PropertyKind.ARRAY:
          requiredImports.add('ArraySerializer');
          break;
        case PropertyKind.MAP:
          requiredImports.add('MapSerializer');
          break;
        case PropertyKind.SET:
          requiredImports.add('SetSerializer');
          break;

        // 高级类型序列化器
        case PropertyKind.UNION:
          requiredImports.add('UnionTypeSerializer');
          break;
        case PropertyKind.ENUM:
          requiredImports.add('EnumSerializer');
          break;
      }

      // 递归分析属性的类型文本，提取嵌套类型所需的序列化器
      if (property.tsTypeText) {
        const nestedSerializers = this.analyzeNestedTypesInTypeText(property.tsTypeText);
        nestedSerializers.forEach(serializer => requiredImports.add(serializer));
      }
    });

    return Array.from(requiredImports);
  }

  // ============= 类型检查工具 =============

  static isPrimitiveType(kind: PropertyKind): boolean {
    const primitiveTypes = [
      PropertyKind.STRING,
      PropertyKind.NUMBER,
      PropertyKind.BOOLEAN,
      PropertyKind.BIGINT,
      PropertyKind.NULL,
      PropertyKind.UNDEFINED
    ];
    return primitiveTypes.includes(kind);
  }

  static isBuiltInObjectsType(kind: PropertyKind): boolean {
    const builtInObjectsTypes = [
      PropertyKind.ARRAY,
      PropertyKind.MAP,
      PropertyKind.SET,
      PropertyKind.UNION
    ];
    return builtInObjectsTypes.includes(kind);
  }

  /**
   * 提取内置对象类型的泛型参数
   * 例如：Array<Person> -> Person, Map<string, Place> -> string, Place
   */
  static extractGenericArguments(typeText: string): string[] {
    const cleanType = typeText.trim();

    // Array类型：Array<T>, T[], ReadonlyArray<T>
    const arrayMatch = cleanType.match(/^(?:ReadonlyArray<(.+)>|Array<(.+)>|(.+)\[])$/);
    if (arrayMatch) {
      const elementType = arrayMatch[1] || arrayMatch[2] || arrayMatch[3];
      return [elementType.trim()];
    }

    // Set类型：Set<T>, ReadonlySet<T>
    const setMatch = cleanType.match(/^(?:ReadonlySet<(.+)>|Set<(.+)>)$/);
    if (setMatch) {
      const elementType = setMatch[1] || setMatch[2];
      return [elementType.trim()];
    }

    // Map类型：Map<K,V>, ReadonlyMap<K,V>
    const mapMatch = cleanType.match(/^(?:ReadonlyMap<(.+),\s*(.+)>|Map<(.+),\s*(.+)>)$/);
    if (mapMatch) {
      const keyType = (mapMatch[1] || mapMatch[3]).trim();
      const valueType = (mapMatch[2] || mapMatch[4]).trim();
      return [keyType, valueType];
    }

    // 其他情况返回原始类型
    return [cleanType];
  }

  // ============= 默认值生成工具 =============

  static getDefaultValueForKind(kind: PropertyKind, forConstructor: boolean = false): string {
    switch (kind) {
      // 基础类型默认值
      case PropertyKind.BOOLEAN:
        return 'false';
      case PropertyKind.NUMBER:
        return '0';
      case PropertyKind.STRING:
        return "''";
      case PropertyKind.BIGINT:
        return '0n';

      // 特殊原始类型
      case PropertyKind.NULL:
        return 'null';
      case PropertyKind.UNDEFINED:
        return 'undefined';

      // 内置对象类型默认值
      case PropertyKind.ARRAY:
        return '[]';
      case PropertyKind.MAP:
        return 'new Map()';
      case PropertyKind.SET:
        return 'new Set()';

      // 复杂类型
      case PropertyKind.UNION:
      case PropertyKind.ENUM:
      case PropertyKind.OBJECT:
      case PropertyKind.GENERIC:
      default:
        // 对象类型和未知类型
        return forConstructor ? 'undefined' : 'undefined';
    }
  }

  static getPropertyDefaultValue(property: PropertyInfo, forConstructor: boolean = false): string {
    // 如果属性已有默认值，直接使用
    if (property.defaultValue !== undefined && property.defaultValue !== null) {
      return property.defaultValue;
    }

    // 根据类型文本和种类获取默认值
    return this.getDefaultValueForKind(property.kind, forConstructor);
  }

  // ============= 类型解析工具 =============

  /**
   * 解析联合类型，返回类型数组
   */
  static parseUnionType(typeText: string): string[] | null {
    const cleanType = typeText.trim();
    if (cleanType.includes(' | ')) {
      return cleanType.split(' | ').map(t => t.trim());
    }
    return null;
  }

  // ============= 序列化器实例获取工具 =============

  static getGenericSerializerParamName(genericParam: string): string {
    // 使用通用的命名规则：T -> tSerializer, U -> uSerializer
    return `${genericParam.toLowerCase()}Serializer`;
  }

  // ============= 递归类型分析工具 =============

  /**
   * 递归分析类型文本中的嵌套类型，提取所需的序列化器
   * 例如：Array<Array<Array<number>>> -> [NumberSerializer, ArraySerializer]
   *      Map<string, null | number | string | bigint> -> [StringSerializer, NumberSerializer, UnionTypeSerializer, MapSerializer]
   */
  static analyzeNestedTypesInTypeText(typeText: string): string[] {
    const requiredSerializers = new Set<string>();
    const cleanType = typeText.trim();

    // 递归分析函数
    const analyzeType = (type: string): void => {
      const normalizedType = type.trim();
      
      // 基础类型检查
      if (normalizedType === 'string') {
        requiredSerializers.add('StringSerializer');
        return;
      }
      if (normalizedType === 'number') {
        requiredSerializers.add('NumberSerializer');
        return;
      }
      if (normalizedType === 'boolean') {
        requiredSerializers.add('BooleanSerializer');
        return;
      }
      if (normalizedType === 'bigint') {
        requiredSerializers.add('BigintSerializer');
        return;
      }
      if (normalizedType === 'null') {
        requiredSerializers.add('NullSerializer');
        return;
      }
      if (normalizedType === 'undefined') {
        requiredSerializers.add('UndefinedSerializer');
        return;
      }

      // 联合类型分析：null | number | string | bigint
      if (normalizedType.includes(' | ')) {
        requiredSerializers.add('UnionTypeSerializer');
        const unionTypes = normalizedType.split(' | ').map(t => t.trim());
        unionTypes.forEach(unionType => analyzeType(unionType));
        return;
      }

      // Array类型分析：Array<T>, ReadonlyArray<T>
      const genericArrayMatch = normalizedType.match(/^(?:ReadonlyArray<(.+)>|Array<(.+)>)$/);
      if (genericArrayMatch) {
        requiredSerializers.add('ArraySerializer');
        const elementType = genericArrayMatch[1] || genericArrayMatch[2];
        if (elementType) {
          analyzeType(elementType);
        }
        return;
      }

      // Array括号类型分析：T[], T[][], T[][][], 等等（任意深度）
      if (normalizedType.endsWith('[]')) {
        requiredSerializers.add('ArraySerializer');
        // 移除最后的 [] 并递归分析元素类型
        const elementType = normalizedType.slice(0, -2);
        if (elementType) {
          analyzeType(elementType);
        }
        return;
      }

      // Set类型分析：Set<T>, ReadonlySet<T>
      const setMatch = normalizedType.match(/^(?:ReadonlySet<(.+)>|Set<(.+)>)$/);
      if (setMatch) {
        requiredSerializers.add('SetSerializer');
        const elementType = setMatch[1] || setMatch[2];
        if (elementType) {
          analyzeType(elementType);
        }
        return;
      }

      // Map类型分析：Map<K,V>, ReadonlyMap<K,V>
      const mapMatch = normalizedType.match(/^(?:ReadonlyMap<(.+),\s*(.+)>|Map<(.+),\s*(.+)>)$/);
      if (mapMatch) {
        requiredSerializers.add('MapSerializer');
        const keyType = mapMatch[1] || mapMatch[3];
        const valueType = mapMatch[2] || mapMatch[4];
        if (keyType) {
          analyzeType(keyType.trim());
        }
        if (valueType) {
          analyzeType(valueType.trim());
        }
        return;
      }

      // 其他情况不添加任何序列化器（可能是自定义类型）
    };

    // 开始递归分析
    analyzeType(cleanType);

    return Array.from(requiredSerializers);
  }
}
