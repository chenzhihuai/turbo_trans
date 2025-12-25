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
  ClassDeclaration, ConstructorDeclaration, Decorator, Identifier, ImportDeclaration, ParameterDeclaration,
  PropertyDeclaration, SourceFile
} from 'ts-morph';
import {
  ClassAnalysis, ClassDetails, Logger, PropertyAnalysis, PropertyKind, TypeDependency, TypeKind, TypeStructure
} from '../../..';
import { ImportManager } from '../shared/ImportManager';
import { ClassAnalyzer } from '../../../analyzers/ClassAnalyzer';
import { TypeHandlerRegistry } from '../../../handlers';
import { ConversionDirection } from '../../../handlers/ITypeHandler';
import { TsMorphUtil } from '../../../utils/TsMorphUtil';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';

export class SendableClassGenerator {
  canHandle(result: ClassAnalysis): boolean {
    return !!result.decorators.serializable?.generateSendable;
  }

  generate(sourceFile: SourceFile, result: ClassAnalysis, importManager: ImportManager): void {
    // 1. 复制原始类结构
    const sendableClass = this.getOriginClassDeclaration(result);

    // 2. 修改类名
    this.renameSendableClass(sendableClass, result);

    // 3. 修改继承的类名
    this.updateInheritanceToSendable(sendableClass, result);

    // 4.移除实现关系，否则会出现属性类型变化，但是接口定义类型未修改情况
    this.removeImplements(sendableClass);

    // 4. 剔除所有装饰器
    this.removeAllDecorators(sendableClass);

    // 5. 转换属性类型
    this.convertPropertyTypesToSendable(sendableClass, result);

    // 6. 转换构造函数参数类型
    this.convertConstructorParameterTypes(sendableClass, result);

    // 7. 添加@Sendable装饰器和lang.ISendable接口
    this.addSendableConstraints(sendableClass);

    // 8. 添加toOrigin方法
    this.addToOriginMethod(sendableClass, result, importManager);

    // 9. 添加必要地导入语句
    this.addNecessaryImports(result, importManager);

    // 10. 将处理后的类添加到目标文件
    sourceFile.addClasses([sendableClass.getStructure()]);
  }

  private getOriginClassDeclaration(result: ClassAnalysis): ClassDeclaration {
    const originalContent = result.originalClass?.getFullText();
    const copiedSourceFile = TsMorphUtil.getProject()
      .createSourceFile('copied-file.ts', originalContent, { overwrite: true });
    return copiedSourceFile.getClassOrThrow(result.className);
  }

  private renameSendableClass(classDecl: ClassDeclaration, result: ClassAnalysis): void {
    const sendableClassName = this.getSendableClassName(result);
    classDecl.set({ name: sendableClassName });
  }

  private updateInheritanceToSendable(classDecl: ClassDeclaration, result: ClassAnalysis): void {
    if (!result.inheritance.isInherited) {
      return;
    }
    const extendsClause = classDecl.getExtendsOrThrow();
    const sendableBaseClassName = `Sendable${result.inheritance.baseClassAnalysis?.className}`;
    extendsClause.setExpression(sendableBaseClassName);
  }

  private removeImplements(classDecl: ClassDeclaration): void {
    const implementsClauses = classDecl.getImplements();
    implementsClauses.forEach(imple => {
      classDecl.removeImplements(imple);
    });
  }

  private removeAllDecorators(classDecl: ClassDeclaration): void {
    this.removeClassDecorators(classDecl);
    this.removePropertyDecorators(classDecl);
    this.removeMethodDecorators(classDecl);
  }

  private removeClassDecorators(classDecl: ClassDeclaration): void {
    classDecl.getDecorators().forEach((decorator) => {
      this.logAndRemoveDecorator(decorator);
    });
  }

  private removePropertyDecorators(classDecl: ClassDeclaration): void {
    classDecl.getProperties().forEach((property) => {
      property.getDecorators().forEach((decorator) => this.logAndRemoveDecorator(decorator));
    });
  }

  private removeMethodDecorators(classDecl: ClassDeclaration): void {
    classDecl.getMethods().forEach((method) => {
      method.getDecorators().forEach((decorator) => this.logAndRemoveDecorator(decorator));
    });
  }

  private logAndRemoveDecorator(decorator: Decorator): void {
    Logger.warn(
      `Remove the decorator ${decorator.getName()}, because @Sendable cannot coexist with other decorators`
    );
    decorator.remove();
  }

  private convertPropertyTypesToSendable(classDecl: ClassDeclaration, result: ClassAnalysis): void {
    const properties = classDecl.getProperties();
    properties.forEach((property) => {
      this.convertSinglePropertyToSendable(property, result);
    });
  }

  private convertSinglePropertyToSendable(
    property: PropertyDeclaration,
    result: ClassAnalysis
  ): void {
    const propertyName = property.getName();
    Logger.debug(`Converting property ${propertyName} to sendable`);

    const propertyAnalysis = result.properties.find((p) => p.name === propertyName);
    if (!propertyAnalysis) {
      Logger.warn(`未找到属性 ${propertyName} 的分析信息`);
      return;
    }

    Logger.debug(
      `Found property ${propertyName} analysis info: ${propertyAnalysis.name} ${propertyAnalysis.type.sourceText}`
    );

    this.updatePropertyType(property, propertyAnalysis);
    this.updatePropertyInitializer(property, propertyAnalysis.name);
  }

  private updatePropertyType(
    property: PropertyDeclaration,
    propertyAnalysis: PropertyAnalysis
  ): void {
    const sendableType = this.convertToSendableType(propertyAnalysis.type);
    Logger.debug(`Converted type ${propertyAnalysis.type.sourceText} to ${sendableType}`);

    if (sendableType !== propertyAnalysis.type.sourceText) {
      property.setType(sendableType);
      Logger.debug(`属性 ${propertyAnalysis.name} 类型从 ${propertyAnalysis.type.sourceText} 转换为 ${sendableType}`);
    }
  }

  private updatePropertyInitializer(
    property: PropertyDeclaration,
    propertyName: string
  ): void {
    const initializer = property.getInitializer();
    if (!initializer) {
      return;
    }
    const initializerText = initializer.getText();
    const convertedInitializer = this.convertInitializerToSendable(initializerText);
    if (convertedInitializer !== initializerText) {
      property.setInitializer(convertedInitializer);
      Logger.debug(`属性 ${propertyName} 默认值从 ${initializerText} 转换为 ${convertedInitializer}`);
    }
  }

  private addSendableConstraints(classDecl: ClassDeclaration): void {
    // 添加@Sendable装饰器
    classDecl.addDecorator({ name: 'Sendable' });

    // 实现lang.ISendable接口
    classDecl.addImplements('lang.ISendable');
  }

  private addToOriginMethod(classDecl: ClassDeclaration, result: ClassAnalysis, importManger: ImportManager): void {
    let returnType = result.className;
    if (result.generics.isGeneric) {
      returnType += `<${result.generics.parameters.join(', ')}>`;
    }
    const methodBody = this.generatedToOriginMethodBody(result, returnType);
    classDecl.addMethod({
      name: 'toOrigin',
      returnType,
      statements: [methodBody]
    });

    // 导入原始类
    importManger.registerCustomTypeImport(result.sourceFilePath, result.className);
  }

  private generatedToOriginMethodBody(result: ClassAnalysis, returnType: string): string {
    const statements: string[] = [];
    const constructorCall = this.getConstructorCall(result, returnType);
    statements.push(`const origin = ${constructorCall};`);

    const assignmentProps = result.properties.filter((p) => {
      return result.constructorParams.every((cp) => cp.name !== p.name);
    });
    // 生成属性赋值语句
    if (assignmentProps.length > 0) {
      statements.push('');
      statements.push('// 非构造函数属性赋值');
      assignmentProps.forEach((prop) => {
        const assignment = this.generatePropertyConversion(prop, 'this.');
        statements.push(`origin.${prop.name} = ${assignment};`);
      });
    }

    statements.push('');
    statements.push('return origin;');

    return statements.join('\n');
  }

  private getConstructorCall(result: ClassAnalysis, returnType: string): string {
    if (result.constructorParams.length > 0) {
      const constructorProps: PropertyAnalysis[] = [];
      result.properties.forEach((p) => {
        const isConstructorProp = result.constructorParams.find((cp) => cp.name === p.name);
        if (isConstructorProp) {
          constructorProps.push({
            ...p,
            type: {
              ...p.type,
              isOptional: isConstructorProp.isOptional
            }
          });
        }
      });

      const args = constructorProps
        .map((prop) => {
          return this.generatePropertyConversion(prop, 'this.');
        })
        .join(', ');

      return `new ${returnType}(${args})`;
    } else {
      return `new ${returnType}()`;
    }
  }

  private generatePropertyConversion(prop: PropertyAnalysis, prefix: string): string {
    const sourceValue = `${prefix}${prop.name}`;
    if (prop.type.kind === PropertyKind.UNKNOWN) {
      // UNKNOWN只接跳过
      return sourceValue;
    }
    const registry = TypeHandlerRegistry.getInstance();
    const handler = registry.getHandlerForKind(prop.type.kind);

    try {
      // TO_ORIGIN: Sendable对象 -> 普通对象
      return handler.generatePropertyConversion(prop.type, sourceValue, ConversionDirection.TO_ORIGIN);
    } catch (error) {
      Logger.error(`生成属性转换代码失败: ${error}`);
      return sourceValue;
    }
  }

  private getSendableClassName(result: ClassAnalysis): string {
    return `Sendable${result.className}`;
  }

  private addNecessaryImports(result: ClassAnalysis, importManager: ImportManager): void {
    this.processPropertyDependencyImports(result, importManager);
    this.processBaseClassImport(result, importManager);
    this.processCollectionsImport(result, importManager);
    this.copySourceFileImports(result, importManager);
  }

  private processPropertyDependencyImports(result: ClassAnalysis, importManager: ImportManager): void {
    result.properties.forEach((property) => {
      property.type.dependencies.forEach((dependency) => {
        this.registerDependencyImport(dependency, importManager);
      });
    });
  }

  private registerDependencyImport(
    dependency: TypeDependency,
    importManager: ImportManager
  ): void {
    if (dependency.typeKind !== TypeKind.CLASS) {
      importManager.registerCustomTypeImport(dependency.source.sourceFilePath!, dependency.typeName);
      return;
    }
    const classAnalysis = ClassAnalyzer.analyzeClass((dependency.details as ClassDetails).classDecl);
    if (classAnalysis.decorators.serializable?.generateSendable) {
      importManager.registerCustomImport('./Sendable' + dependency.typeName, 'Sendable' + dependency.typeName);
    } else {
      importManager.registerCustomTypeImport(dependency.source.sourceFilePath!, dependency.typeName);
    }
  }

  private processBaseClassImport(result: ClassAnalysis, importManager: ImportManager): void {
    const baseClass = result.inheritance.baseClassAnalysis;
    if (!baseClass) {
      return;
    }
    importManager.registerCustomImport('./Sendable' + baseClass.className, 'Sendable' + baseClass.className);
  }

  private processCollectionsImport(result: ClassAnalysis, importManager: ImportManager): void {
    const needsCollections = this.needsCollectionsImport(result);
    if (!needsCollections) {
      return;
    }
    importManager.registerArkTSImports(['collections']);
  }

  private copySourceFileImports(result: ClassAnalysis, importManager: ImportManager): void {
    const importDeclarations = result.originalClass?.getSourceFile().getImportDeclarations();
    if (!importDeclarations) {
      return;
    }
    importDeclarations.forEach((importDecl) => {
      this.processSingleImportDeclaration(importDecl, result, importManager);
    });
  }

  private processSingleImportDeclaration(
    importDecl: ImportDeclaration,
    result: ClassAnalysis,
    importManager: ImportManager
  ): void {
    const specifier = importDecl.getModuleSpecifierValue();
    const names = importDecl.getNamedImports().map((n) => n.getName());
    const defaultImport = importDecl.getDefaultImport();
    const originalDir = SerializationPathUtil.dirname(result.sourceFilePath);
    const importOriginAbs = SerializationPathUtil.pathResolve(originalDir, specifier);

    if (SerializationPathUtil.exist(importOriginAbs + '.ets')) {
      this.registerModuleImports(importOriginAbs + '.ets', names, defaultImport, importManager);
    } else {
      this.registerPackageImports(specifier, names, defaultImport, importManager);
    }
  }

  private registerModuleImports(
    absPath: string,
    names: string[],
    defaultImport: Identifier | undefined,
    importManager: ImportManager
  ): void {
    names.forEach((name) => {
      importManager.registerCustomTypeImport(absPath, name);
    });
    if (defaultImport) {
      importManager.registerDefaultImport(absPath, defaultImport.getText());
    }
  }

  private registerPackageImports(
    specifier: string,
    names: string[],
    defaultImport: Identifier | undefined,
    importManager: ImportManager
  ): void {
    names.forEach((name) => {
      importManager.registerCustomImport(specifier, name);
    });
    if (defaultImport) {
      importManager.registerDefaultImport(specifier, defaultImport.getText());
    }
  }

  private convertConstructorParameterTypes(classDecl: ClassDeclaration, result: ClassAnalysis): void {
    const constructors = classDecl.getConstructors();
    constructors.forEach((constructor) => {
      this.convertSingleConstructorParameters(constructor, result);
    });
  }

  private convertSingleConstructorParameters(
    constructor: ConstructorDeclaration,
    result: ClassAnalysis
  ): void {
    const parameters = constructor.getParameters();
    parameters.forEach((parameter) => {
      this.convertSingleParameter(parameter, result);
    });
  }

  private convertSingleParameter(
    parameter: ParameterDeclaration,
    result: ClassAnalysis
  ): void {
    const paramName = parameter.getName();
    const propertyAnalysis = result.properties.find((p) => p.name === paramName);
    if (!propertyAnalysis) {
      Logger.warn(`未找到构造函数参数 ${paramName} 的分析信息`);
      return;
    }

    const sendableType = this.convertToSendableType(propertyAnalysis.type);
    if (sendableType !== propertyAnalysis.type.sourceText) {
      parameter.setType(sendableType);
      Logger.debug(`构造函数参数 ${paramName} 类型从 ${propertyAnalysis.type.sourceText} 转换为 ${sendableType}`);
    }
  }

  private isObjectType(typeName: string): boolean {
    // 基础类型不需要转换
    const primitiveTypes = ['string', 'number', 'boolean', 'bigint', 'null', 'undefined'];
    if (primitiveTypes.includes(typeName)) {
      return false;
    }

    // 集合类型不需要转换（已经处理过）
    if (
      typeName.startsWith('collections.') ||
      typeName.startsWith('Array<') ||
      typeName.startsWith('Map<') ||
      typeName.startsWith('Set<')
    ) {
      return false;
    }

    // 已经是Sendable类型的不需要再转换
    if (typeName.startsWith('Sendable')) {
      return false;
    }

    // 其他情况认为是对象类型，需要转换
    return true;
  }

  public needsCollectionsImport(result: ClassAnalysis): boolean {
    return result.properties.some((prop) => {
      const typeText = this.convertToSendableType(prop.type);
      return typeText.includes('collections');
    });
  }

  private convertInitializerToSendable(initializerText: string): string {
    let convertedText = this.convertArrayLiteralToSendable(initializerText);
    convertedText = this.replaceCollectionTypes(convertedText);
    convertedText = this.replaceObjectConstructors(convertedText);

    Logger.debug(`初始化器转换: ${initializerText} -> ${convertedText}`);
    return convertedText;
  }

  private convertArrayLiteralToSendable(text: string): string {
    if (text === '[]') {
      return 'new collections.Array()';
    }
    if (!text.startsWith('[') || !text.endsWith(']')) {
      return text;
    }
    const arrayContent = text.slice(1, -1);
    if (arrayContent.trim()) {
      return `new collections.Array(${arrayContent})`;
    }
    return 'new collections.Array()';
  }

  private replaceObjectConstructors(text: string): string {
    const objectConstructorPattern = /new\s+(\w+)\s*\(/g;
    return text.replace(objectConstructorPattern, (match, className) => {
      return this.replaceObjectConstructorMatch(match, className);
    });
  }

  private replaceObjectConstructorMatch(match: string, className: string): string {
    if (className === 'collections' || match.includes('collections.')) {
      return match;
    }
    if (this.isObjectType(className)) {
      return match.replace(className, `Sendable${className}`);
    }
    return match;
  }

  private replaceCollectionTypes(text: string): string {
    let convertedText = text;
    convertedText = convertedText.replace(/new\s+Set\s*\(/g, 'new collections.Set(');
    convertedText = convertedText.replace(/new\s+Map\s*\(/g, 'new collections.Map(');
    convertedText = convertedText.replace(/new\s+Array\s*\(/g, 'new collections.Array(');
    return convertedText;
  }

  private convertToSendableType(structure: TypeStructure): string {
    if (structure.kind === PropertyKind.UNKNOWN) {
      // UNKNOWN只接跳过
      return structure.sourceText;
    }
    const registry = TypeHandlerRegistry.getInstance();
    const handler = registry.getHandlerForKind(structure.kind);
    return handler.generateSendableTypeDeclaration(structure);
  }
}
