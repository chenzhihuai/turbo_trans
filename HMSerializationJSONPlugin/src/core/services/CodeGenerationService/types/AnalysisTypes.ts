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

export enum PropertyKind {
  // ===== 基础类型（对应PrimitiveKind） =====
  STRING = 'string', // StringSerializer.INSTANCE
  NUMBER = 'number', // NumberSerializer.INSTANCE
  BOOLEAN = 'boolean', // BooleanSerializer.INSTANCE
  BIGINT = 'bigint', // BigintSerializer.INSTANCE

  // ===== 特殊原始类型 =====
  NULL = 'null', // NullSerializer.INSTANCE
  UNDEFINED = 'undefined', // UndefinedSerializer.INSTANCE

  // ===== 集合类型（泛型构造器） =====
  ARRAY = 'array', // new ArraySerializer<T>(elementSerializer)
  MAP = 'map', // new MapSerializer<K,V>(keySerializer, valueSerializer)
  SET = 'set', // new SetSerializer<T>(elementSerializer)

  // ===== 复杂对象类型 =====
  OBJECT = 'object', // 自定义序列化器 (XXXSerializer)
  GENERIC = 'generic', // 泛型类型参数

  // ===== 高级类型 =====
  UNION = 'union', // 联合类型 string | number（不支持字面量 'A'|'B'）

  // ==== 枚举类型 ====
  ENUM = 'enum',

  // ===== 兜底类型 =====
  ANY = 'any' // 未知类型，默认处理
}

/**
 * 类型分析错误
 */
export class TypeAnalysisError extends Error {
  constructor(message: string) {
    super(message);
    this.name = 'TypeAnalysisError';
  }
}

/**
 * 导入信息
 */
export interface ImportInfo {
  modulePath: string;
  importedNames: string[];
  isDefaultImport: boolean;
  isNamespaceImport: boolean;
}