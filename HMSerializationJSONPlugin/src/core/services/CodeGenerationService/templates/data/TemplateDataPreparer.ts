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

import {
  ClassAnalysis,
  GenerationContext,
  PropertyAnalysis,
  PropertyGenerationInfo,
  SerializerMetadata,
  TypeKind,
  TypeStructure,
  PropertyKind,
  StringConstants,
  ITaskContext
} from '../../../..';
import { SerializerRegistry } from '../../../../utils/SerializerRegistry';
import Handlebars from 'handlebars';
import SerializationPathUtil from '../../../../utils/SerializationPathUtil';

export class TemplateDataPreparer {
  prepareTemplateContext(result: ClassAnalysis, context: ITaskContext): GenerationContext {
    return {
      class: result,
      properties:this.propertyAnalysisToPropertyGenerationInfo(result.properties),
      serialNameConstant: this.generateSerialNameConstant(result, context)
    };
  }

  private propertyAnalysisToPropertyGenerationInfo(properties: PropertyAnalysis[]): PropertyGenerationInfo[] {
    return properties.map((prop) => {
      const serializer = this.createSerializerMetadataFromPropertyAnalysis(prop)
      return { analysis: prop, serializer, }
    })
  };

  private createSerializerMetadataFromPropertyAnalysis(prop: PropertyAnalysis): SerializerMetadata {
    const serializerInfo = SerializerRegistry.getSerializerInfo(prop.type.kind)

    serializerInfo.typeDeclaration = this.generateTypeDeclaration(prop.type.structure, serializerInfo.name)
    serializerInfo.instantiationTemplate =
      this.generateInstantiationTemplate(prop.type.structure, serializerInfo.instantiationTemplate)
    serializerInfo.decoderType = prop.type.structure.sourceText + ' | ' + StringConstants.TYPE_UNDEFINED
    const dependencies = prop.type.dependencies.filter((item)=>{
      return item.typeKind === TypeKind.CLASS
    }).map((item)=> item.typeName + 'Serializer')
    serializerInfo.dependencies.push(...dependencies)
    serializerInfo.needsTypeAssertion = this.needsTypeAssertion(prop.type.structure)

    return serializerInfo
  }

  private generateTypeDeclaration(structure: TypeStructure, serializerName: string): string {
    switch (structure.kind) {
      // 基础类型没有泛型参数，使用 INSTANCE
      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
      case PropertyKind.NULL:
      case PropertyKind.UNDEFINED:
        return serializerName
      case PropertyKind.OPTIONAL:
      case PropertyKind.NULLABLE:
        return serializerName + `<${structure.children!.inner!.sourceText!}>`
      case PropertyKind.OBJECT:
        let objectKindTypeDeclaration = ''
        if (structure.children && structure.children.args?.length! > 0) {
          objectKindTypeDeclaration = serializerName + `<${structure.sourceText}>`
        } else {
          objectKindTypeDeclaration = structure.sourceText + serializerName
        }
        return objectKindTypeDeclaration;
      case PropertyKind.ENUM:
        return serializerName + `<${structure.enumDetails!.valueType!}>`
      case PropertyKind.GENERIC:
        return serializerName + `<${structure.sourceText}>`;
      // 数组类型：ArraySerializer<ElementType>
      case PropertyKind.ARRAY:
      case PropertyKind.SET:
        return serializerName + `<${structure.children?.element?.sourceText!}>`;
      // Map类型：MapSerializer<KeyType, ValueType>
      case PropertyKind.MAP:
      case PropertyKind.RECORD:
        const keyType = structure.children?.key?.sourceText!;
        const valueType = structure.children?.value?.sourceText!;
        return serializerName + `<${keyType}, ${valueType}>`;
      // 联合类型：UnionTypeSerializer<MemberType1 | MemberType2>
      case PropertyKind.UNION:
        return serializerName + `<${structure.children!.members!.map(item=>item.sourceText).join(' | ')}>`
    }
  }

  private generateInstantiationTemplate(structure: TypeStructure, instantiationTemplate: string): string {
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
      case PropertyKind.RECORD:
        return this.generateMapOrRecordInstantiation(structure, instantiationTemplate);
      case PropertyKind.ENUM:
        return this.generateEnumInstantiation(structure, instantiationTemplate);
      case PropertyKind.UNION:
        return this.generateUnionInstantiation(structure, instantiationTemplate);
      case PropertyKind.OPTIONAL:
      case PropertyKind.NULLABLE:
        return this.generateOptionalOrNullableInstantiation(structure, instantiationTemplate);
      case PropertyKind.OBJECT:
        return this.generateObjectInstantiation(structure, instantiationTemplate);
      case PropertyKind.GENERIC:
        return this.generateGenericInstantiation(structure, instantiationTemplate);
    }
  }

  private generateArrayOrSetInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });

    const elementStructure = structure.children?.element!
    const elementType = elementStructure.sourceText;
    const elementSerializerInfo = SerializerRegistry.getSerializerInfo(elementStructure.kind);
    const elementSerializer = this.generateInstantiationTemplate(elementStructure, elementSerializerInfo.instantiationTemplate);
    return template({elementType, elementSerializer});
  }

  private generateMapOrRecordInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true })

    const keyStructure = structure.children?.key!;
    const valueStructure = structure.children?.value!;
    const keyType = keyStructure.sourceText;
    const valueType = valueStructure.sourceText;
    const keySerializer = this.generateInstantiationTemplate(keyStructure, SerializerRegistry.getSerializerInfo(keyStructure.kind).instantiationTemplate);
    const valueSerializer = this.generateInstantiationTemplate(valueStructure, SerializerRegistry.getSerializerInfo(valueStructure.kind).instantiationTemplate);

    return template({keyType, valueType, keySerializer, valueSerializer});
  }

  private generateEnumInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });

    const enumType = structure.enumDetails!.valueType!;
    const enumName = `'${structure.sourceText}'`;
    const enumMembers = structure.enumDetails!.members.map(member =>
      `['${member.name}', ${member.literalValue}]`
    ).join(', ');

    return template({enumType, enumName, enumMembers});
  }

  private generateUnionInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });

    // 区分基础类型（需要引号）和对象类型（不需要引号）
    const primitiveTypes = ['undefined', 'null', 'boolean', 'number', 'string', 'bigint'];
    const unionTypes = structure.children?.members!.map(type => {
      return primitiveTypes.includes(type.sourceText) ? `'${type.sourceText}'` : type.sourceText;
    }).join(', ');
    const typeDeclaration = structure.children!.members!.map(item=>item.sourceText).join(' | ');

    return template({ unionTypes, typeDeclaration });
  }

  private generateOptionalOrNullableInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });
    const innerSerializer = this.generateInstantiationTemplate(
      structure.children!.inner!,
      SerializerRegistry.getSerializerInfo(structure.children!.inner!.kind).instantiationTemplate
    );

    return template({ innerSerializer });
  }

  private generateObjectInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    if (structure.children?.args?.length! > 0) {
      const template = Handlebars.compile(
        `new {{typeName}}${StringConstants.SERIALIZER_FACTORY}().getSerializer({{argsSerializer}})`,
        { noEscape: true });
      const argsSerializer = structure.children!.args!.map((arg)=> {
        const argInstantiationTemplate = SerializerRegistry.getSerializerInfo(arg.kind).instantiationTemplate
        return this.generateInstantiationTemplate(arg, argInstantiationTemplate);
      })
      const typeName = structure.sourceText.slice(0, structure.sourceText.indexOf('<'))
      return template({typeName: typeName, argsSerializer: argsSerializer.join(', ')})
    }
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });
    return template({typeName: structure.sourceText});
  }

  private generateGenericInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });
    return template({typeName: structure.sourceText});
  }

  private needsTypeAssertion(structure: TypeStructure): boolean {
    return structure.kind === PropertyKind.ENUM && structure.enumDetails?.valueType === 'string';
  }

  private generateSerialNameConstant(result: ClassAnalysis, context: ITaskContext): string {
    const basename = SerializationPathUtil.basename(context.calculateSourceRootToModuleRoot(result.sourceFilePath), '.ets')
    const dirname = SerializationPathUtil.dirname(context.calculateSourceRootToModuleRoot(result.sourceFilePath))
    const serialName = SerializationPathUtil.join(context.getPackageName(), dirname, basename + '.class').replaceAll(SerializationPathUtil.sep, '/');
    return result.decorators.serialName || serialName
  }
}