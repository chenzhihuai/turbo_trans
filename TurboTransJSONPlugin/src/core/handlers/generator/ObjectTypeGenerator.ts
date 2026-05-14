/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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

import { ClassDeclaration, InterfaceDeclaration } from 'ts-morph';
import { BaseTypeGenerator } from '../BaseTypeHandler';
import { ConversionDirection, ITypeGenerator } from '../ITypeHandler';
import {
  ClassDetails, InterfaceDetails, ObjectTypeStructure, NewPropertyKind, TypeKind
} from '../../Types';
import { ClassAnalyzer } from '../../analyzers/ClassAnalyzer';
import { CustomError, ErrorCodes } from '../../utils/CustomError';
import { TempSerializerGenerator } from '../../services/CodeGenerationService/generators/TempSerializerGenerator';
import { NewTypeHandlerRegistry } from '../TypeHandlerRegistry';
import * as GeneratorUtil from './GeneratorUtil';

export class ObjectTypeGenerator extends BaseTypeGenerator<ObjectTypeStructure> {

  public readonly name = 'ObjectTypeGenerator';
  public readonly kind = NewPropertyKind.OBJECT;

  getBuiltInSerializerImports(structure: ObjectTypeStructure): string[] {
    return GeneratorUtil.collectBuiltInSerializerImports(...structure.typeArguments);
  }

  generateTypeDeclaration(structure: ObjectTypeStructure): string {
    if (structure.typeArguments.length === 0) {
      return structure.typeName;
    }
    const typeArgumentsClause = GeneratorUtil.generateTypeDeclarations(structure.typeArguments).join(', ');
    return `${structure.typeName}<${typeArgumentsClause}>`;
  }

  generateInstantiation(structure: ObjectTypeStructure): string {
    const tempSerializerEntryName = this.getTempSerializerEntryName(structure);
    if (structure.typeArguments.length === 0) {
      // ✅ 非泛型对象：UserSerializer.INSTANCE
      return this.generateSerializerInstanceText(tempSerializerEntryName, structure);
    }
    // ✅ 泛型对象：new UserSerializerFactory().getSerializer(T1Serializer, T2Serializer)
    const createSerializerClause = this.generateCreateSerializerText(tempSerializerEntryName, structure);
    const typeAssertionClause = this.generateTypeAssertionText(structure);
    return `${createSerializerClause}${typeAssertionClause}`;
  }

  private getTempSerializerEntryName(structure: ObjectTypeStructure): string | undefined {
    // 这里可能令人费解, 为什么不在 PropertyKind.INTERFACE case 中处理接口逻辑呢?
    // 因为目前接口在解析时, 也被归为了 PropertyKind.OBJECT
    if (structure.typeDetails.type === 'class') {
      const classAnalysis = ClassAnalyzer.analyzeClass(structure.typeDetails.details.classDecl);
      if (classAnalysis.decorators.serializable !== undefined) {
        return undefined;
      }
      return TempSerializerGenerator.getInstance().generateSerializer(
        classAnalysis, this.optCrossModuleImportPath(structure));
    } else {
      const interfaceAnalysis = ClassAnalyzer.analyzeInterface(structure.typeDetails.details.interfaceDecl);
      return TempSerializerGenerator.getInstance().generateSerializer(
        interfaceAnalysis, this.optCrossModuleImportPath(structure));
    }
  }

  private optCrossModuleImportPath(structure: ObjectTypeStructure): string | undefined {
    const selfTypeDependency = structure.dependencies[0];
    if (selfTypeDependency === undefined) {
      return undefined;
    }
    if (selfTypeDependency.source.type !== 'cross-module') {
      return undefined;
    }
    return selfTypeDependency.importPath;
  }

  private generateSerializerInstanceText(
    tempSerializerEntryName: string | undefined,
    structure: ObjectTypeStructure
  ): string {
    const serializerTypeText = this.generateSerializerTypeText(tempSerializerEntryName, structure);
    return `${serializerTypeText}.INSTANCE`;
  }

  private generateSerializerTypeText(
    tempSerializerEntryName: string | undefined,
    structure: ObjectTypeStructure
  ): string {
    if (tempSerializerEntryName !== undefined) {
      return tempSerializerEntryName;
    }
    const typeName = structure.typeName;
    return `${typeName}Serializer`;
  }

  private generateCreateSerializerText(
    tempSerializerEntryName: string | undefined,
    structure: ObjectTypeStructure
  ): string {
    const factoryClause = this.generateFactoryText(tempSerializerEntryName, structure);
    const argsSerializersClause = this.generateArgsSerializersText(structure);
    return `new ${factoryClause}().getSerializer(${argsSerializersClause})`;
  }

  private generateFactoryText(tempSerializerEntryName: string | undefined, structure: ObjectTypeStructure): string {
    if (tempSerializerEntryName !== undefined) {
      return tempSerializerEntryName;
    }
    const typeName = structure.typeName;
    return `${typeName}SerializerFactory`;
  }

  private generateArgsSerializersText(structure: ObjectTypeStructure): string {
    return structure.typeArguments
      .map(typeArgument => NewTypeHandlerRegistry.getInstance().generateInstantiation(typeArgument))
      .join(', ');
  }

  private generateTypeAssertionText(structure: ObjectTypeStructure): string {
    const declaration = this.getDeclaration(structure.typeDetails.details);
    if (!ClassAnalyzer.isSendable(declaration)) {
      return '';
    }
    return ` as ${this.generateSerializerTypeDeclaration(structure)}`;
  }

  private getDeclaration(details: ClassDetails | InterfaceDetails): ClassDeclaration | InterfaceDeclaration {
    if (details.kind === TypeKind.CLASS) {
      return details.classDecl;
    } else {
      return details.interfaceDecl;
    }
  }
  
  getEncodeMethod(_structure: ObjectTypeStructure): string {
    return 'encodeSerializableElement';
  }

  getDecodeMethod(_structure: ObjectTypeStructure): string {
    return 'deserialize';
  }

  generateComposableTypeDeclaration(structure: ObjectTypeStructure): string {
    return this.generateTypeDeclaration(structure);
  }

  getNeedsTypeAssertion(structure: ObjectTypeStructure): boolean {
    const declaration = this.getDeclaration(structure.typeDetails.details);
    return ClassAnalyzer.isSendable(declaration);
  }

  generateTypeKey(structure: ObjectTypeStructure): string {
    if (structure.typeArguments.length === 0) {
      // ✅ 非泛型对象：直接返回类名
      return structure.typeName;
    }
    // ✅ 泛型对象：{ classKey: 'User', genericTypes: [T1Key, T2Key] }
    const typeArgumentTypeKeys = GeneratorUtil.generateTypeKeys(structure.typeArguments);
    return `{ classKey: '${structure.typeName}', genericTypes: [${typeArgumentTypeKeys.join(', ')}] }`;
  }

  generateSendableTypeDeclaration(structure: ObjectTypeStructure): string {
    const typeDeclaration = this.generateTypeDeclaration(structure);
    if (structure.typeDetails.type !== 'class') {
      // 没有类声明信息，保持原类型
      return typeDeclaration;
    }

    // 检查 generateSendable 选项
    const classDeclaration = structure.typeDetails.details.classDecl;
    const classAnalysis = ClassAnalyzer.analyzeClass(classDeclaration);
    if (classAnalysis.decorators.serializable?.generateSendable) {
      // generateSendable: true，添加Sendable前缀
      // 泛型类：User<T> -> SendableUser<T>; 非泛型类：User -> SendableUser;
      // 在类型声明前统一添加 'Sendable' 前缀即可
      return `Sendable${typeDeclaration}`;
    }

    // 类上有 `@Sendable` 装饰器, 返回类型声明即可
    if (classDeclaration.getDecorator('Sendable')) {
      return typeDeclaration;
    }
    throw new CustomError(`Type ${classDeclaration.getName()} is not sendable.
        please add @Sendable or @Serializable({ generateSendable: true })`, ErrorCodes.NOT_SENDABLE);
  }

  generatePropertyConversion(
    structure: ObjectTypeStructure,
    sourceValue: string,
    direction: ConversionDirection
  ): string {
    if (structure.typeDetails.type !== 'class') {
      // 没有类声明信息，直接返回
      return sourceValue;
    }

    // 检查 generateSendable 选项
    const classDeclaration = structure.typeDetails.details.classDecl;
    const classAnalysis = ClassAnalyzer.analyzeClass(classDeclaration);
    if (classAnalysis.decorators.serializable?.generateSendable) {
      // generateSendable: true，需要调用转换方法
      if (direction === ConversionDirection.TO_SENDABLE) {
        // 普通对象 -> Sendable对象：调用toSendable方法
        return `${sourceValue}.toSendable()`;
      } else {
        // Sendable对象 -> 普通对象：调用toOrigin方法
        return `${sourceValue}.toOrigin()`;
      }
    }

    // generateSendable: false，直接传递
    return sourceValue;
  }
}

/**
 * 创建对象类型生成器
 */
export function createObjectTypeGenerator(): ITypeGenerator<ObjectTypeStructure> {
  return new ObjectTypeGenerator();
}