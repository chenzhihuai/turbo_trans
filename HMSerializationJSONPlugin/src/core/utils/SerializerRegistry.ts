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

import { PropertyInfo, PropertyKind, SerializerMetadata } from '../Types';
import { StringConstants } from '../constants';
import { TypeDetectionUtils } from './TypeDetectionUtils';

export class SerializerRegistry {
  private static readonly SERIALIZER_MAPPINGS = new Map<PropertyKind, SerializerMetadata>([
    // 基础类型序列化器 - 单例模式
    [PropertyKind.BOOLEAN, {
      name: StringConstants.BOOLEAN_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_BOOLEAN_ELEMENT,
      decodeMethod: StringConstants.DECODE_BOOLEAN,
      instantiationTemplate: `${StringConstants.BOOLEAN_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`
    }],

    [PropertyKind.NUMBER, {
      name: StringConstants.NUMBER_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_NUMBER_ELEMENT,
      decodeMethod: StringConstants.DECODE_NUMBER,
      instantiationTemplate: `${StringConstants.NUMBER_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`
    }],

    [PropertyKind.STRING, {
      name: StringConstants.STRING_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_STRING_ELEMENT,
      decodeMethod: StringConstants.DECODE_STRING,
      instantiationTemplate: `${StringConstants.STRING_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`
    }],

    [PropertyKind.BIGINT, {
      name: StringConstants.BIGINT_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_BIGINT_ELEMENT,
      decodeMethod: StringConstants.DECODE_BIGINT,
      instantiationTemplate: `${StringConstants.BIGINT_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`
    }],

    [PropertyKind.NULL, {
      name: StringConstants.NULL_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_NULL_ELEMENT,
      decodeMethod: StringConstants.DECODE_NULL,
      instantiationTemplate: `${StringConstants.NULL_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`
    }],

    [PropertyKind.UNDEFINED, {
      name: StringConstants.UNDEFINED_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_UNDEFINED_ELEMENT,
      decodeMethod: StringConstants.DECODE_UNDEFINED,
      instantiationTemplate: `${StringConstants.UNDEFINED_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`
    }],

    // 集合类型序列化器 - 构造器模式
    [PropertyKind.ARRAY, {
      name: StringConstants.ARRAY_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      instantiationTemplate: `new ${StringConstants.ARRAY_SERIALIZER}<{{elementType}}>({{elementSerializer}})`
    }],

    [PropertyKind.SET, {
      name: StringConstants.SET_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      instantiationTemplate: `new ${StringConstants.SET_SERIALIZER}<{{elementType}}>({{elementSerializer}})`
    }],

    [PropertyKind.MAP, {
      name: StringConstants.MAP_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      instantiationTemplate: `new ${StringConstants.MAP_SERIALIZER}<{{keyType}}, {{valueType}}>({{keySerializer}}, {{valueSerializer}})`
    }],

    // 复杂类型序列化器 - 构造器模式
    [PropertyKind.UNION, {
      name: StringConstants.UNION_TYPE_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      instantiationTemplate: `new ${StringConstants.UNION_TYPE_SERIALIZER}<{{typeDeclaration}}>([{{unionTypes}}])`
    }],

    [PropertyKind.OPTIONAL, {
      name: StringConstants.OPTIONAL_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      instantiationTemplate: `new ${StringConstants.OPTIONAL_SERIALIZER}({{innerSerializer}})`
    }],

    [PropertyKind.NULLABLE, {
      name: StringConstants.NULLABLE_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      instantiationTemplate: `new ${StringConstants.NULLABLE_SERIALIZER}({{innerSerializer}})`
    }],

    [PropertyKind.ENUM, {
      name: StringConstants.ENUM_SERIALIZER,
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      instantiationTemplate: `new ${StringConstants.ENUM_SERIALIZER}<{{enumType}}>({{enumName}}, [{{enumMembers}}])`
    }],

    // 通用对象类型和泛型
    [PropertyKind.OBJECT, {
      name: StringConstants.SERIALIZER,
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      instantiationTemplate: `{{typeName}}${StringConstants.SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`
    }],

    [PropertyKind.GENERIC, {
      name: StringConstants.SERIALIZER,
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      instantiationTemplate: `{{toLowerCase typeName}}Serializer`
    }]
  ]);

  private static readonly TYPE_NAME_MAPPINGS = new Map<string, PropertyKind>([
    [StringConstants.TYPE_BOOLEAN, PropertyKind.BOOLEAN],
    [StringConstants.TYPE_NUMBER, PropertyKind.NUMBER],
    [StringConstants.TYPE_STRING, PropertyKind.STRING],
    [StringConstants.TYPE_BIGINT, PropertyKind.BIGINT],
    [StringConstants.TYPE_NULL, PropertyKind.NULL],
    [StringConstants.TYPE_UNDEFINED, PropertyKind.UNDEFINED],
    [StringConstants.TYPE_ARRAY, PropertyKind.ARRAY],
    [StringConstants.TYPE_SET, PropertyKind.SET],
    [StringConstants.TYPE_MAP, PropertyKind.MAP],
    [StringConstants.TYPE_UNION, PropertyKind.UNION],
    [StringConstants.TYPE_ENUM, PropertyKind.ENUM]
  ]);

  // ============= 核心查询接口 =============

  static getSerializerInfo(kind: PropertyKind): SerializerMetadata {
    return this.SERIALIZER_MAPPINGS.get(kind)!;
  }

  static getSerializerName(kind: PropertyKind): string {
    return this.getSerializerInfo(kind).name;
  }

  static getKindForTypeText(typeText: string): PropertyKind {
    return this.TYPE_NAME_MAPPINGS.get(typeText)!
  }

  // ============= 批量分析接口 =============

  static getAllRequiredSerializers(properties: PropertyInfo[]): string[] {
    const requiredSerializers = new Set<string>();

    properties.forEach(property => {
      // 1. 主属性的序列化器
      const mainSerializer = this.getSerializerName(property.kind);
      if (mainSerializer !== StringConstants.SERIALIZER) {
        requiredSerializers.add(mainSerializer);
      }

      // 2. 嵌套类型的序列化器（通过类型文本分析）
      if (property.tsTypeText) {
        const nestedSerializers = this.analyzeNestedSerializersInTypeText(property.tsTypeText);
        nestedSerializers.forEach(serializer => requiredSerializers.add(serializer));
      }
    });

    return Array.from(requiredSerializers);
  }

  private static analyzeNestedSerializersInTypeText(typeText: string): string[] {
    const requiredSerializers = new Set<string>();
    const cleanType = typeText.trim();

    // 递归分析函数
    const analyzeType = (type: string): void => {
      const normalizedType = type.trim();

      // 基础类型检查 - 使用注册中心查询
      const basicTypeKind = this.TYPE_NAME_MAPPINGS.get(normalizedType.toLowerCase());
      if (basicTypeKind) {
        const serializerName = this.getSerializerName(basicTypeKind);
        if (serializerName !== StringConstants.SERIALIZER) {
          requiredSerializers.add(serializerName);
        }
        return;
      }

      // 联合类型分析
      if (normalizedType.includes(' | ')) {
        requiredSerializers.add(StringConstants.UNION_TYPE_SERIALIZER);
        const unionTypes = normalizedType.split(' | ').map(t => t.trim());
        unionTypes.forEach(unionType => analyzeType(unionType));
        return;
      }

      // 数组类型分析
      if (TypeDetectionUtils.isArrayType(normalizedType)) {
        requiredSerializers.add(StringConstants.ARRAY_SERIALIZER);
        const elementType = TypeDetectionUtils.extractArrayElementType(normalizedType);
        if (elementType !== 'unknown') {
          analyzeType(elementType);
        }
        return;
      }

      // Set类型分析
      if (TypeDetectionUtils.isSetType(normalizedType)) {
        requiredSerializers.add(StringConstants.SET_SERIALIZER);
        const elementType = TypeDetectionUtils.extractSetElementType(normalizedType);
        if (elementType !== 'unknown') {
          analyzeType(elementType);
        }
        return;
      }

      // Map类型分析
      if (TypeDetectionUtils.isMapType(normalizedType)) {
        requiredSerializers.add(StringConstants.MAP_SERIALIZER);
        const mapTypes = TypeDetectionUtils.extractMapTypes(normalizedType);
        if (mapTypes.keyType !== 'unknown') analyzeType(mapTypes.keyType);
        if (mapTypes.valueType !== 'unknown') analyzeType(mapTypes.valueType);
        return;
      }

      // 其他情况不添加序列化器（可能是自定义类型）
    };

    // 开始递归分析
    analyzeType(cleanType);
    return Array.from(requiredSerializers);
  }
}