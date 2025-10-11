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

import { PropertyAnalysis, PropertyKind, SerializerMetadata, TypeStructure, StringConstants } from '..';

export class SerializerRegistry {
  private static readonly SERIALIZER_MAPPINGS = new Map<PropertyKind, SerializerMetadata>([
    // 基础类型序列化器 - 单例模式
    [PropertyKind.BOOLEAN, {
      name: StringConstants.BOOLEAN_SERIALIZER,
      typeDeclaration: StringConstants.BOOLEAN_SERIALIZER,
      instantiationTemplate: `${StringConstants.BOOLEAN_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`,
      dependencies: [StringConstants.BOOLEAN_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_BOOLEAN_ELEMENT,
      decodeMethod: StringConstants.DECODE_BOOLEAN,
      decoderType: `${StringConstants.TYPE_BIGINT} | ${StringConstants.TYPE_UNDEFINED}`,
      needsTypeAssertion: false
    }],

    [PropertyKind.NUMBER, {
      name: StringConstants.NUMBER_SERIALIZER,
      typeDeclaration: StringConstants.NUMBER_SERIALIZER,
      instantiationTemplate: `${StringConstants.NUMBER_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`,
      dependencies: [StringConstants.NUMBER_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_NUMBER_ELEMENT,
      decodeMethod: StringConstants.DECODE_NUMBER,
      decoderType: `${StringConstants.TYPE_NUMBER} | ${StringConstants.TYPE_UNDEFINED}`,
      needsTypeAssertion: false
    }],

    [PropertyKind.STRING, {
      name: StringConstants.STRING_SERIALIZER,
      typeDeclaration: StringConstants.STRING_SERIALIZER,
      instantiationTemplate: `${StringConstants.STRING_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`,
      dependencies: [StringConstants.STRING_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_STRING_ELEMENT,
      decodeMethod: StringConstants.DECODE_STRING,
      decoderType: `${StringConstants.TYPE_STRING} | ${StringConstants.TYPE_UNDEFINED}`,
      needsTypeAssertion: false
    }],

    [PropertyKind.BIGINT, {
      name: StringConstants.BIGINT_SERIALIZER,
      typeDeclaration: StringConstants.BIGINT_SERIALIZER,
      instantiationTemplate: `${StringConstants.BIGINT_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`,
      dependencies: [StringConstants.BIGINT_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_BIGINT_ELEMENT,
      decodeMethod: StringConstants.DECODE_BIGINT,
      decoderType: `${StringConstants.TYPE_BIGINT} | ${StringConstants.TYPE_UNDEFINED}`,
      needsTypeAssertion: false
    }],

    [PropertyKind.NULL, {
      name: StringConstants.NULL_SERIALIZER,
      typeDeclaration: StringConstants.NULL_SERIALIZER,
      instantiationTemplate: `${StringConstants.NULL_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`,
      dependencies: [StringConstants.NULL_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_NULL_ELEMENT,
      decodeMethod: StringConstants.DECODE_NULL,
      decoderType: `${StringConstants.TYPE_NULL} | ${StringConstants.TYPE_UNDEFINED}`,
      needsTypeAssertion: false
    }],

    [PropertyKind.UNDEFINED, {
      name: StringConstants.UNDEFINED_SERIALIZER,
      typeDeclaration: StringConstants.UNDEFINED_SERIALIZER,
      instantiationTemplate: `${StringConstants.UNDEFINED_SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`,
      dependencies: [StringConstants.UNDEFINED_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_UNDEFINED_ELEMENT,
      decodeMethod: StringConstants.DECODE_UNDEFINED,
      decoderType: `${StringConstants.TYPE_UNDEFINED} | ${StringConstants.TYPE_UNDEFINED}`,
      needsTypeAssertion: false
    }],

    // 集合类型序列化器 - 构造器模式
    [PropertyKind.ARRAY, {
      name: StringConstants.ARRAY_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.ARRAY_SERIALIZER}<{{elementType}}>({{elementSerializer}})`,
      dependencies: [StringConstants.ARRAY_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.COLLECTIONS_ARRAY, {
      name: StringConstants.COLLECTIONS_ARRAY_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.COLLECTIONS_ARRAY_SERIALIZER}<{{elementType}}>({{elementSerializer}})`,
      dependencies: [StringConstants.COLLECTIONS_ARRAY_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.SET, {
      name: StringConstants.SET_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.SET_SERIALIZER}<{{elementType}}>({{elementSerializer}})`,
      dependencies: [StringConstants.SET_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.COLLECTIONS_SET, {
      name: StringConstants.COLLECTIONS_SET_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.COLLECTIONS_SET_SERIALIZER}<{{elementType}}>({{elementSerializer}})`,
      dependencies: [StringConstants.COLLECTIONS_SET_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.MAP, {
      name: StringConstants.MAP_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.MAP_SERIALIZER}<{{keyType}}, {{valueType}}>({{keySerializer}}, {{valueSerializer}})`,
      dependencies: [StringConstants.MAP_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.COLLECTIONS_MAP, {
      name: StringConstants.COLLECTIONS_MAP_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.COLLECTIONS_MAP_SERIALIZER}<{{keyType}}, {{valueType}}>({{keySerializer}}, {{valueSerializer}})`,
      dependencies: [StringConstants.COLLECTIONS_MAP_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.RECORD, {
      name: StringConstants.RECORD_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.RECORD_SERIALIZER}<{{keyType}}, {{valueType}}>({{keySerializer}}, {{valueSerializer}})`,
      dependencies: [StringConstants.RECORD_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    // 复杂类型序列化器 - 构造器模式
    [PropertyKind.UNION, {
      name: StringConstants.UNION_TYPE_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.UNION_TYPE_SERIALIZER}<{{typeDeclaration}}>([{{unionTypes}}])`,
      dependencies: [StringConstants.UNION_TYPE_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.OPTIONAL, {
      name: StringConstants.OPTIONAL_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.OPTIONAL_SERIALIZER}({{innerSerializer}})`,
      dependencies: [StringConstants.OPTIONAL_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.NULLABLE, {
      name: StringConstants.NULLABLE_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.NULLABLE_SERIALIZER}({{innerSerializer}})`,
      dependencies: [StringConstants.NULLABLE_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.ENUM, {
      name: StringConstants.ENUM_SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `new ${StringConstants.ENUM_SERIALIZER}<{{enumType}}>({{enumName}}, [{{enumMembers}}])`,
      dependencies: [StringConstants.ENUM_SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    // 通用对象类型和泛型
    [PropertyKind.OBJECT, {
      name: StringConstants.SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `{{typeName}}${StringConstants.SERIALIZER}${StringConstants.INSTANCE_SUFFIX}`,
      dependencies: [StringConstants.SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }],

    [PropertyKind.GENERIC, {
      name: StringConstants.SERIALIZER,
      typeDeclaration: '',
      instantiationTemplate: `{{toLowerCase typeName}}Serializer`,
      dependencies: [StringConstants.SERIALIZER],
      encodeMethod: StringConstants.ENCODE_SERIALIZABLE_ELEMENT,
      decodeMethod: StringConstants.DESERIALIZABLE,
      decoderType: '',
      needsTypeAssertion: false
    }]
  ]);

  static getSerializerInfo(kind: PropertyKind): SerializerMetadata {
    const original = this.SERIALIZER_MAPPINGS.get(kind)!;
    // 深拷贝对象，避免后续有数据操作修改了最初的模板数据
    return {
      name: original.name,
      typeDeclaration: original.typeDeclaration,
      instantiationTemplate: original.instantiationTemplate,
      dependencies: [...original.dependencies],
      encodeMethod: original.encodeMethod,
      decodeMethod: original.decodeMethod,
      decoderType: original.decoderType,
      needsTypeAssertion: original.needsTypeAssertion
    };
  }

  static getSerializerName(kind: PropertyKind): string {
    return this.getSerializerInfo(kind).name;
  }

  static getAllRequiredSerializers(properties: PropertyAnalysis[]): string[] {
    const requiredSerializers = new Set<string>();

    properties.forEach(property => {
      // 递归检查所有属性中需要的序列化器
      const nestedSerializers = this.analyzeNestedSerializersInTypeText(property.type.structure);
      nestedSerializers.forEach(serializer => requiredSerializers.add(serializer))
    });

    return Array.from(requiredSerializers);
  }

  private static analyzeNestedSerializersInTypeText(type: TypeStructure): string[] {
    const requiredSerializers = new Set<string>();

    // 递归分析函数
    const analyzeType = (type: TypeStructure): void => {
      requiredSerializers.add(this.getSerializerName(type.kind))
      switch (type.kind) {
        case PropertyKind.ARRAY:
        case PropertyKind.COLLECTIONS_ARRAY:
        case PropertyKind.SET:
        case PropertyKind.COLLECTIONS_SET:
          analyzeType(type.args![0])
          return;
        case PropertyKind.MAP:
        case PropertyKind.COLLECTIONS_MAP:
        case PropertyKind.RECORD:
          analyzeType(type.args![0])
          analyzeType(type.args![1])
          return;
        case PropertyKind.UNION:
          type.unionDetails?.forEach((member) => {
            analyzeType(member)
          })
          return;
        case PropertyKind.NULLABLE:
        case PropertyKind.OPTIONAL:
          analyzeType(type.innerDetails!)
          return;
        case PropertyKind.OBJECT:
          type.args?.map((arg) => {
            analyzeType(arg)
          })
          return;
        default:
          // 其他情况只接添加自己的序列化器即可，无需关注children
          return;
      }
    };

    // 开始递归分析
    analyzeType(type);
    return Array.from(requiredSerializers);
  }
}