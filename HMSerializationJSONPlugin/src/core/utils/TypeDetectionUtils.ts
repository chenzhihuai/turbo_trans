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

import { StringConstants } from '../constants';

export class TypeDetectionUtils {
  // ============= 正则表达式常量（性能优化） =============
  private static readonly ARRAY_TYPE_REGEX = /^(?:ReadonlyArray|Array)<.+>$/;
  private static readonly SET_TYPE_REGEX = /^(?:ReadonlySet|Set)<.+>$/;
  private static readonly MAP_TYPE_REGEX = /^(?:ReadonlyMap|Map)<.+,.+>$/;
  private static readonly ARRAY_EXTRACT_REGEX = /^(?:ReadonlyArray|Array)<(.+)>$/;
  private static readonly SET_EXTRACT_REGEX = /^(?:ReadonlySet|Set)<(.+)>$/;
  private static readonly MAP_EXTRACT_REGEX = /^(?:ReadonlyMap|Map)<(.+),\s*(.+)>$/;
  private static readonly NUMBER_LITERAL_REGEX = /^\d+$/;
  /**
   * 检测数组类型
   * 支持：T[], Array<T>, ReadonlyArray<T>
   */
  static isArrayType(typeText: string): boolean {
    return typeText.endsWith('[]') ||
      TypeDetectionUtils.ARRAY_TYPE_REGEX.test(typeText);
  }

  /**
   * 检测Set类型
   * 支持：Set<T>, ReadonlySet<T>
   */
  static isSetType(typeText: string): boolean {
    return TypeDetectionUtils.SET_TYPE_REGEX.test(typeText);
  }

  /**
   * 检测Map类型
   * 支持：Map<K,V>, ReadonlyMap<K,V>
   */
  static isMapType(typeText: string): boolean {
    return TypeDetectionUtils.MAP_TYPE_REGEX.test(typeText);
  }

  /**
   * 检测基础类型
   */
  static isPrimitiveType(typeText: string): boolean {
    const primitives = [
      StringConstants.TYPE_STRING,
      StringConstants.TYPE_NUMBER,
      StringConstants.TYPE_BOOLEAN,
      StringConstants.TYPE_BIGINT,
      StringConstants.TYPE_UNDEFINED,
      StringConstants.TYPE_NULL
    ];
    return primitives.includes(typeText.toLowerCase());
  }

  /**
   * 检测联合类型
   * 只检测顶层的联合类型，忽略泛型参数内部的联合类型
   */
  static isUnionType(typeText: string): boolean {
    if (!typeText.includes('|')) {
      return false;
    }

    let depth = 0;
    for (let i = 0; i < typeText.length; i++) {
      const char = typeText[i];

      if (char === '<') {
        depth++;
      } else if (char === '>') {
        depth--;
      } else if (char === '|' && depth === 0) {
        // 找到顶层的联合类型符号
        return true;
      }
    }

    return false;
  }

  /**
   * 检测字面量类型
   */
  static isLiteralType(typeText: string): boolean {
    return (typeText.startsWith('"') && typeText.endsWith('"')) ||
      (typeText.startsWith("'") && typeText.endsWith("'")) ||
      TypeDetectionUtils.NUMBER_LITERAL_REGEX.test(typeText) ||
      typeText === 'true' ||
      typeText === 'false';
  }

  /**
   * 提取数组元素类型
   */
  static extractArrayElementType(typeText: string): string {
    // Array<T> 或 ReadonlyArray<T>
    const genericMatch = typeText.match(TypeDetectionUtils.ARRAY_EXTRACT_REGEX);
    if (genericMatch) {
      return genericMatch[1].trim();
    }

    // T[] 格式
    if (typeText.endsWith('[]')) {
      return typeText.slice(0, -2).trim();
    }

    return 'unknown';
  }

  /**
   * 提取Set元素类型
   */
  static extractSetElementType(typeText: string): string {
    const match = typeText.match(TypeDetectionUtils.SET_EXTRACT_REGEX);
    return match ? match[1].trim() : 'unknown';
  }

  /**
   * 提取Map的键值类型
   */
  static extractMapTypes(typeText: string): { keyType: string; valueType: string } {
    const match = typeText.match(TypeDetectionUtils.MAP_EXTRACT_REGEX);
    if (match) {
      return {
        keyType: match[1].trim(),
        valueType: match[2].trim()
      };
    }
    return { keyType: 'unknown', valueType: 'unknown' };
  }

  /**
   * 分割泛型参数
   */
  static splitGenericArguments(argumentsText: string): string[] {
    const args: string[] = [];
    let current = '';
    let depth = 0;

    for (let i = 0; i < argumentsText.length; i++) {
      const char = argumentsText[i];

      if (char === '<') {
        depth++;
      } else if (char === '>') {
        depth--;
      } else if (char === ',' && depth === 0) {
        if (current.trim()) {
          args.push(current.trim());
        }
        current = '';
        continue;
      }

      current += char;
    }

    if (current.trim()) {
      args.push(current.trim());
    }

    return args.filter(arg => arg.length > 0);
  }
}