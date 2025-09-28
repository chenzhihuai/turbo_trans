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

import Handlebars from 'handlebars';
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
import SerializationPathUtil from '../../../../utils/SerializationPathUtil';
import { SyntaxKindTypeAnalyzer } from '../../../../analyzers/SyntaxKindTypeAnalyzer';

export class TemplateDataPreparer {
  prepareTemplateContext(result: ClassAnalysis, context: ITaskContext): GenerationContext {
    result.constructorParams = result.constructorParams.filter(param => !param.isOptional)
    return {
      class: result,
      properties:this.propertyAnalysisToPropertyGenerationInfo(result.properties),
      serialNameConstant: this.generateSerialNameConstant(result, context)
    };
  }

  private propertyAnalysisToPropertyGenerationInfo(properties: PropertyAnalysis[]): PropertyGenerationInfo[] {
    return properties.filter((prop) =>{
      // 排除@Transient的属性
      return !prop.decorators.isTransient
    }).map((prop) => {
      const serializer = this.createSerializerMetadataFromPropertyAnalysis(prop)
      return { analysis: prop, serializer, }
    })
  };

  private createSerializerMetadataFromPropertyAnalysis(prop: PropertyAnalysis): SerializerMetadata {
    const serializerInfo = SerializerRegistry.getSerializerInfo(prop.type.kind)

    serializerInfo.typeDeclaration = this.generateTypeDeclaration(prop.type.structure, serializerInfo.name)
    serializerInfo.instantiationTemplate = prop.decorators.with
      ? this.generateWithTemplate(prop.decorators.with, prop.type.structure)
      : this.generateInstantiationTemplate(prop.type.structure, serializerInfo.instantiationTemplate)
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
        return serializerName + `<${structure.innerDetails!.sourceText!}>`
      case PropertyKind.OBJECT:
        let objectKindTypeDeclaration = ''
        if (structure.args!.length > 0) {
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
      case PropertyKind.COLLECTIONS_ARRAY:
      case PropertyKind.SET:
      case PropertyKind.COLLECTIONS_SET:
        return serializerName + `<${structure.args![0].sourceText}>`;
      // Map类型：MapSerializer<KeyType, ValueType>
      case PropertyKind.MAP:
      case PropertyKind.COLLECTIONS_MAP:
      case PropertyKind.RECORD:
        const keyType = structure.args![0].sourceText!;
        const valueType = structure.args![1].sourceText!;
        return serializerName + `<${keyType}, ${valueType}>`;
      // 联合类型：UnionTypeSerializer<MemberType1 | MemberType2>
      case PropertyKind.UNION:
        return serializerName + `<${structure.unionDetails!.map(item=>item.sourceText).join(' | ')}>`
    }
  }

  private generateWithTemplate(withInitializer: string, structure: TypeStructure): string {
    if (SyntaxKindTypeAnalyzer.containsGenericType(structure)) {
      return `new WithEntrySerializer(${withInitializer}, [${this.generateTypeKeySerializers(structure)}])`
    } else {
      return `new WithEntryContextualSerializer(${withInitializer}, [${this.generateTypeKeys(structure)}])`
    }
  }

  private generateTypeKeySerializers(structure: TypeStructure): string {
    if (structure.args && structure.args.length > 0) {
      return structure.args.map((arg) =>{
        const instantiationTemplate = SerializerRegistry.getSerializerInfo(arg.kind).instantiationTemplate
        return this.generateInstantiationTemplate(arg, instantiationTemplate)
      }).join(',\n')
    } else {
      return ''
    }
  }

  private generateTypeKeys(structure: TypeStructure): string {
    if (structure.args && structure.args.length > 0) {
      return structure.args.map(arg => {
        let classKey: string
        let genericTypes: string[] = []
        if (arg.sourceText.indexOf('<') >= 0) {
          classKey = arg.sourceText.slice(0, arg.sourceText.indexOf('<'))
          genericTypes.push(this.generateTypeKeys(arg))
        } else {
          classKey = arg.sourceText
        }
        return this.generateTypeKeyExpression(arg, classKey, genericTypes)
      }).join(', ')
    } else {
      return ''
    }
  }

  private generateTypeKeyExpression(structure: TypeStructure, classKey: string, genericTypes: string[]): string {
    switch (structure.kind) {
      // 基础类型没有泛型参数，使用 INSTANCE
      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
      case PropertyKind.NULL:
      case PropertyKind.UNDEFINED:
        return `'${classKey}'`
      case PropertyKind.ENUM:
        return `${classKey}`
      case PropertyKind.OPTIONAL:
        return `[${this.generateTypeKeys(structure.innerDetails!)}, 'undefined']`
      case PropertyKind.NULLABLE:
        return `[${this.generateTypeKeys(structure.innerDetails!)}, 'null']`
      case PropertyKind.UNION:
        return `[${structure.unionDetails!.map(item=> this.generateTypeKeys(item)).join(', ')}]`
      case PropertyKind.ARRAY:
      case PropertyKind.COLLECTIONS_ARRAY:
      case PropertyKind.SET:
      case PropertyKind.COLLECTIONS_SET:
      case PropertyKind.MAP:
      case PropertyKind.COLLECTIONS_MAP:
      case PropertyKind.RECORD:
        return `{
  classKey: '${classKey}', 
  genericTypes: [${genericTypes.join(', ')}] 
}`
      case PropertyKind.OBJECT:
        let objectKindTypeDeclaration: string
        if (structure.args!.length > 0) {
          objectKindTypeDeclaration = `{
  classKey: '${classKey}', 
  genericTypes: [${genericTypes.join(', ')}] 
}`
        } else {
          objectKindTypeDeclaration = `${classKey}`
        }
        return objectKindTypeDeclaration;
      default:
        return `'${classKey}'`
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
      case PropertyKind.COLLECTIONS_ARRAY:
      case PropertyKind.SET:
      case PropertyKind.COLLECTIONS_SET:
        return this.generateArrayOrSetInstantiation(structure, instantiationTemplate);
      case PropertyKind.MAP:
      case PropertyKind.COLLECTIONS_MAP:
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

    const elementStructure = structure.args![0]
    const elementType = elementStructure.sourceText;
    const elementSerializerInfo = SerializerRegistry.getSerializerInfo(elementStructure.kind);
    const elementSerializer = this.generateInstantiationTemplate(elementStructure, elementSerializerInfo.instantiationTemplate);
    return template({elementType, elementSerializer});
  }

  private generateMapOrRecordInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true })

    const keyStructure = structure.args![0];
    const valueStructure = structure.args![1];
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
    const unionTypes = structure.unionDetails!.map(type => {
      return primitiveTypes.includes(type.sourceText) ? `'${type.sourceText}'` : type.sourceText;
    }).join(', ');
    const typeDeclaration = structure.unionDetails!.map(item=>item.sourceText).join(' | ');

    return template({ unionTypes, typeDeclaration });
  }

  private generateOptionalOrNullableInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    const template = Handlebars.compile(instantiationTemplate, { noEscape: true });
    const innerSerializer = this.generateInstantiationTemplate(
      structure.innerDetails!,
      SerializerRegistry.getSerializerInfo(structure.innerDetails!.kind).instantiationTemplate
    );

    return template({ innerSerializer });
  }

  private generateObjectInstantiation(structure: TypeStructure, instantiationTemplate: string): string {
    if (structure.args!.length! > 0) {
      const template = Handlebars.compile(
        `new {{typeName}}${StringConstants.SERIALIZER_FACTORY}().getSerializer({{argsSerializer}})`,
        { noEscape: true });
      const argsSerializer = structure.args!.map((arg)=> {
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
    const relativePath = context.calculateSourceRootToModuleRoot(result.sourceFilePath)
    const serialName = SerializationPathUtil.join(context.getPackageName(), relativePath, result.className + '.class').replaceAll(SerializationPathUtil.sep, '/');
    return result.decorators.serialName || serialName
  }
}