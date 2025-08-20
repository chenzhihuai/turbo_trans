/**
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

import { PropertyKind } from '../type';
import { Logger } from '../../framework';
import { StringConstants } from '../constants/StringConstants';

/**
 * 类型映射工具类
 * 提供类型与序列化器、编解码器方法之间的映射关系
 */
export class TypeMappingUtils {

  /**
   * 根据属性类型获取对应的序列化器类名
   */
  static getSerializerForType(kind: PropertyKind): string {
    switch (kind) {
      case PropertyKind.BOOLEAN: return StringConstants.BOOLEAN_SERIALIZER;
      case PropertyKind.NUMBER: return StringConstants.NUMBER_SERIALIZER;
      case PropertyKind.STRING: return StringConstants.STRING_SERIALIZER;
      case PropertyKind.BIGINT: return StringConstants.BIGINT_SERIALIZER;
      default:
        Logger.warn(`未知类型 ${kind}，使用StringSerializer作为默认值`);
        return StringConstants.STRING_SERIALIZER;
    }
  }

  /**
   * 根据属性类型获取对应的序列化器类名（可空返回版本，用于ImportManager）
   */
  static getSerializerForTypeNullable(kind: PropertyKind): string | null {
    switch (kind) {
      case PropertyKind.BOOLEAN: return StringConstants.BOOLEAN_SERIALIZER;
      case PropertyKind.NUMBER: return StringConstants.NUMBER_SERIALIZER;
      case PropertyKind.STRING: return StringConstants.STRING_SERIALIZER;
      case PropertyKind.BIGINT: return StringConstants.BIGINT_SERIALIZER;
      default: return null;
    }
  }

  /**
   * 根据属性类型获取对应的编码方法名
   */
  static getEncodeMethod(kind: PropertyKind): string {
    switch (kind) {
      case PropertyKind.BOOLEAN: return StringConstants.ENCODE_BOOLEAN_ELEMENT;
      case PropertyKind.NUMBER: return StringConstants.ENCODE_NUMBER_ELEMENT;
      case PropertyKind.STRING: return StringConstants.ENCODE_STRING_ELEMENT;
      case PropertyKind.BIGINT: return StringConstants.ENCODE_BIGINT_ELEMENT;
      case PropertyKind.OBJECT:
      case PropertyKind.ARRAY:
      case PropertyKind.MAP:
      case PropertyKind.GENERIC:
        return StringConstants.ENCODE_SERIALIZABLE_ELEMENT;
      default:
        Logger.warn(`未知类型 ${kind}，使用encodeSerializableElement作为默认值`);
        return StringConstants.ENCODE_SERIALIZABLE_ELEMENT;
    }
  }

  /**
   * 根据属性类型获取对应的解码方法名
   */
  static getDecodeMethod(kind: PropertyKind): string {
    switch (kind) {
      case PropertyKind.BOOLEAN: return StringConstants.DECODE_BOOLEAN_ELEMENT;
      case PropertyKind.NUMBER: return StringConstants.DECODE_NUMBER_ELEMENT;
      case PropertyKind.STRING: return StringConstants.DECODE_STRING_ELEMENT;
      case PropertyKind.BIGINT: return StringConstants.DECODE_BIGINT_ELEMENT;
      case PropertyKind.OBJECT:
      case PropertyKind.ARRAY:
      case PropertyKind.MAP:
      case PropertyKind.GENERIC:
        return StringConstants.DECODE_SERIALIZABLE_ELEMENT;
      default:
        Logger.warn(`未知类型 ${kind}，使用decodeSerializableElement作为默认值`);
        return StringConstants.DECODE_SERIALIZABLE_ELEMENT;
    }
  }

  /**
   * 根据TypeScript类型获取默认值
   */
  static getDefaultValueForType(tsTypeText: string): string {
    const cleanType = tsTypeText.trim().toLowerCase();
    
    switch (cleanType) {
      case StringConstants.TYPE_BOOLEAN: return StringConstants.DEFAULT_VALUE_FALSE;
      case StringConstants.TYPE_NUMBER: return StringConstants.DEFAULT_VALUE_ZERO;
      case StringConstants.TYPE_STRING: return StringConstants.DEFAULT_VALUE_EMPTY_STRING;
      case StringConstants.TYPE_BIGINT: return StringConstants.DEFAULT_VALUE_ZERO_BIGINT;
      default: return StringConstants.DEFAULT_VALUE_UNDEFINED;
    }
  }

  /**
   * 创建 TypeScript 类型到 SerialKind 的映射
   */
  static createTypeKindMapping(): Map<PropertyKind, string> {
    return new Map([
      [PropertyKind.STRING, 'PrimitiveKind.STRING'],
      [PropertyKind.NUMBER, 'PrimitiveKind.Number'],
      [PropertyKind.BOOLEAN, 'PrimitiveKind.BOOLEAN'],
      [PropertyKind.BIGINT, 'PrimitiveKind.BIGINT'],
      [PropertyKind.OBJECT, 'StructureKind.CLASS'],
      [PropertyKind.ARRAY, 'StructureKind.ARRAY'],
      [PropertyKind.ANY, 'StructureKind.CLASS'] // 未知类型默认为 CLASS
    ]);
  }

  /**
   * 检查属性是否与 Sendable 兼容
   */
  static isSendableCompatible(kind: PropertyKind): boolean {
    const sendableTypes = [
      PropertyKind.STRING,
      PropertyKind.NUMBER,
      PropertyKind.BOOLEAN,
      PropertyKind.BIGINT
    ];
    
    return sendableTypes.includes(kind);
  }

  /**
   * 检查是否为基础类型
   */
  static isPrimitiveType(kind: PropertyKind): boolean {
    return [
      PropertyKind.STRING,
      PropertyKind.NUMBER,
      PropertyKind.BOOLEAN,
      PropertyKind.BIGINT
    ].includes(kind);
  }

  /**
   * 检查是否为复杂类型
   */
  static isComplexType(kind: PropertyKind): boolean {
    return [
      PropertyKind.OBJECT,
      PropertyKind.ARRAY,
      PropertyKind.MAP,
      PropertyKind.GENERIC
    ].includes(kind);
  }

  /**
   * 根据TypeScript类型文本判断是否为数组类型
   */
  static isArrayType(tsTypeText: string): boolean {
    const cleanType = tsTypeText.trim();
    return cleanType.endsWith('[]') || cleanType.startsWith('Array<');
  }

  /**
   * 根据TypeScript类型文本判断是否为Map类型
   */
  static isMapType(tsTypeText: string): boolean {
    const cleanType = tsTypeText.trim();
    return cleanType.startsWith('Map<');
  }

  /**
   * 从TypeScript类型文本中提取基础类型名
   */
  static extractBaseTypeName(tsTypeText: string): string {
    const cleanType = tsTypeText.trim();
    
    // 处理数组类型 T[] -> T
    if (cleanType.endsWith('[]')) {
      return cleanType.slice(0, -2).trim();
    }
    
    // 处理泛型类型 Array<T> -> T, Map<K,V> -> Map
    const genericMatch = cleanType.match(/^([^<]+)<.*>$/);
    if (genericMatch) {
      const baseType = genericMatch[1].trim();
      if (baseType === 'Array') {
        // Array<T> -> 提取 T
        const typeParams = this.extractGenericTypeParameters(cleanType);
        return typeParams[0] || 'unknown';
      }
      return baseType; // Map<K,V> -> Map
    }
    
    return cleanType;
  }

  /**
   * 从泛型类型中提取类型参数
   */
  static extractGenericTypeParameters(tsTypeText: string): string[] {
    const cleanType = tsTypeText.trim();
    const match = cleanType.match(/^[^<]+<(.+)>$/);
    if (!match) return [];
    
    const typeParams = match[1];
    const result: string[] = [];
    let depth = 0;
    let current = '';
    
    for (let i = 0; i < typeParams.length; i++) {
      const char = typeParams[i];
      if (char === '<') {
        depth++;
        current += char;
      } else if (char === '>') {
        depth--;
        current += char;
      } else if (char === ',' && depth === 0) {
        result.push(current.trim());
        current = '';
      } else {
        current += char;
      }
    }
    
    if (current.trim()) {
      result.push(current.trim());
    }
    
    return result;
  }

  /**
   * 生成序列化器名称（对于自定义类型）
   */
  static generateSerializerName(className: string): string {
    return `${className}Serializer`;
  }

  /**
   * 生成序列化器实例访问表达式
   */
  static generateSerializerInstance(className: string): string {
    const serializerName = this.generateSerializerName(className);
    return `${serializerName}.INSTANCE`;
  }
}