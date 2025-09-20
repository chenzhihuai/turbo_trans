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

import { ClassDeclaration, Project, SourceFile } from 'ts-morph';
import { AnalysisResult, Logger, PropertyInfo, PropertyKind } from '../../..';
import { ICodeGenerator } from '../types/GeneratorTypes';
import { SendableCompatibilityChecker } from '../shared/SendableCompatibilityChecker';

export class SendableClassGenerator implements ICodeGenerator {
  private readonly compatibilityChecker: SendableCompatibilityChecker;

  constructor() {
    this.compatibilityChecker = new SendableCompatibilityChecker();
  }

  canHandle(result: AnalysisResult): boolean {
    return this.compatibilityChecker.shouldGenerateSendableClass(result);
  }

  generate(sourceFile: SourceFile, result: AnalysisResult): void {
    // 1. 复制原始类结构
    const originClass = this.getOriginClassDeclaration(result);

    // 2. 修改类名
    this.renameSendableClass(originClass, result);

    // 3. 修改继承的类名
    this.updateInheritanceToSendable(originClass, result);

    // 4. 剔除所有装饰器
    this.removeAllDecorators(originClass);

    // 5. 转换属性类型
    this.convertPropertyTypesToSendable(originClass, result);

    // 6. 转换构造函数参数类型
    this.convertConstructorParameterTypes(originClass, result);

    // 7. 添加@Sendable装饰器和lang.ISendable接口
    this.addSendableConstraints(originClass);

    // 8. 添加必要地导入语句
    this.addNecessaryImports(sourceFile, result);

    // 9. 将处理后的类添加到目标文件
    sourceFile.addClasses([originClass.getStructure()]);
  }

  private getOriginClassDeclaration(result: AnalysisResult): ClassDeclaration {
    // 创建独立的Project实例来加载源文件
    const project = new Project({
      useInMemoryFileSystem: false,
      compilerOptions: { allowJs: true }
    });

    let sourceFile = project.addSourceFileAtPath(result.sourceFilePathAbs);

    return sourceFile.getClassOrThrow(result.className);
  }

  private renameSendableClass(classDecl: ClassDeclaration, result: AnalysisResult): void {
    const sendableClassName = this.getSendableClassName(result);
    classDecl.set({ name: sendableClassName });
  }

  private updateInheritanceToSendable(classDecl: ClassDeclaration, result: AnalysisResult): void {
    const extendsClause = classDecl.getExtends();
    if (extendsClause && result.inheritanceInfo?.isInherited && result.inheritanceInfo.baseClassName) {
      const sendableBaseClassName = `Sendable${result.inheritanceInfo.baseClassName}`;
      extendsClause.setExpression(sendableBaseClassName);
    }
  }

  private removeAllDecorators(classDecl: ClassDeclaration): void {
    // 剔除类级别装饰器
    classDecl.getDecorators().forEach(decorator => {
      decorator.remove();
    });

    // 剔除属性装饰器，@Sendable无法与其他装饰器共存
    classDecl.getProperties().forEach(property => {
      property.getDecorators().forEach(decorator => {
        decorator.remove();
      });
    });
  }

  private convertPropertyTypesToSendable(classDecl: ClassDeclaration, result: AnalysisResult): void {
    const properties = classDecl.getProperties();

    properties.forEach(property => {
      const propertyName = property.getName();

      // 从分析结果中找到对应的属性信息
      const propertyInfo = result.properties.find(p => p.name === propertyName);
      if (!propertyInfo) {
        Logger.warn(`未找到属性 ${propertyName} 的分析信息`);
        return;
      }

      // 转换类型为Sendable兼容类型
      const sendableType = this.convertToSendableType(propertyInfo);
      if (sendableType !== propertyInfo.tsTypeText) {
        property.setType(sendableType);
        Logger.debug(`属性 ${propertyName} 类型从 ${propertyInfo.tsTypeText} 转换为 ${sendableType}`);
      }

      // 处理默认值中的构造函数调用
      const initializer = property.getInitializer();
      if (initializer) {
        const initializerText = initializer.getText();
        const convertedInitializer = this.convertInitializerToSendable(initializerText);
        if (convertedInitializer !== initializerText) {
          property.setInitializer(convertedInitializer);
          Logger.debug(`属性 ${propertyName} 默认值从 ${initializerText} 转换为 ${convertedInitializer}`);
        }
      }
    });
  }

  private addSendableConstraints(classDecl: ClassDeclaration): void {
    // 添加@Sendable装饰器
    classDecl.addDecorator({
      name: 'Sendable'
    });

    // 实现lang.ISendable接口
    classDecl.addImplements('lang.ISendable');
  }

  private convertToSendableType(property: PropertyInfo): string {
    const compatibility = this.compatibilityChecker.checkProperty(property);

    if (!compatibility.isCompatible) {
      Logger.warn(`属性 ${property.name} 不兼容，使用原始类型`);
      return property.tsTypeText;
    }

    if (compatibility.suggestedType) {
      return compatibility.suggestedType;
    }

    // 处理不同类型的转换
    switch (property.kind) {
      case PropertyKind.ARRAY:
        return this.convertArrayType(property);

      case PropertyKind.OBJECT:
        return this.convertObjectType(property);

      case PropertyKind.UNION:
        return this.convertUnionType(property);

      case PropertyKind.MAP:
        return this.convertMapType(property);

      case PropertyKind.SET:
        return this.convertSetType(property);

      default:
        // 基础类型直接返回
        return property.tsTypeText;
    }
  }

  private getSendableClassName(result: AnalysisResult): string {
    return `Sendable${result.className}`;
  }

  private addNecessaryImports(targetSourceFile: SourceFile, result: AnalysisResult): void {
    // 1. 添加lang导入（@Sendable装饰器和ISendable接口）
    targetSourceFile.addImportDeclaration({
      moduleSpecifier: '@kit.ArkTS',
      namedImports: ['lang']
    });

    // 2. 根据属性中使用的对象类型添加Sendable导入
    const usedSendableClasses = this.extractUsedSendableClasses(result);

    usedSendableClasses.forEach(className => {
      targetSourceFile.addImportDeclaration({
        moduleSpecifier: `./${className}`,
        namedImports: [className]
      });
    });

    // 3. 检查是否需要collections导入
    const needsCollections = this.needsCollectionsImport(result);
    if (needsCollections) {
      // 不需要显式导入collections，它是全局可用的
      // 但为了明确性，可以添加注释
    }
  }

  private extractUsedSendableClasses(result: AnalysisResult): string[] {
    const usedClasses = new Set<string>();

    result.properties.forEach(prop => {
      // 检查属性是否使用了对象类型
      if (prop.kind === PropertyKind.OBJECT && prop.genericStructure?.objectInfo) {
        const objectName = prop.genericStructure.objectInfo.objectName;
        const sendableClassName = `Sendable${objectName}`;
        usedClasses.add(sendableClassName);
      }
    });

    // 检查继承关系
    if (result.inheritanceInfo?.isInherited && result.inheritanceInfo.baseClassName) {
      const sendableBaseClassName = `Sendable${result.inheritanceInfo.baseClassName}`;
      usedClasses.add(sendableBaseClassName);
    }

    return Array.from(usedClasses);
  }

  private convertConstructorParameterTypes(classDecl: ClassDeclaration, result: AnalysisResult): void {
    const constructors = classDecl.getConstructors();

    constructors.forEach(constructor => {
      const parameters = constructor.getParameters();

      parameters.forEach(parameter => {
        const paramName = parameter.getName();

        // 从分析结果中找到对应的属性信息
        const propertyInfo = result.properties.find(p => p.name === paramName);
        if (!propertyInfo) {
          Logger.warn(`未找到构造函数参数 ${paramName} 的分析信息`);
          return;
        }

        // 转换参数类型为Sendable兼容类型
        const sendableType = this.convertToSendableType(propertyInfo);
        if (sendableType !== propertyInfo.tsTypeText) {
          parameter.setType(sendableType);
        }
      });
    });
  }

  private convertArrayType(property: PropertyInfo): string {
    if (property.elementType) {
      const elementType = this.convertToSendableType(property.elementType);
      return `collections.Array<${elementType}>`;
    }

    // 处理 Person[] 这种形式的数组类型
    const typeText = property.tsTypeText;
    if (typeText.endsWith('[]')) {
      const elementTypeName = typeText.slice(0, -2);
      // 如果是已知的对象类型，转换为Sendable版本
      if (this.isObjectType(elementTypeName)) {
        return `collections.Array<Sendable${elementTypeName}>`;
      }
      return `collections.Array<${elementTypeName}>`;
    }

    return 'collections.Array<ESObject>';
  }

  /**
   * 转换对象类型
   */
  private convertObjectType(property: PropertyInfo): string {
    if (property.genericStructure?.objectInfo) {
      const objectName = property.genericStructure.objectInfo.objectName;
      return `Sendable${objectName}`;
    }
    return property.tsTypeText;
  }

  private convertUnionType(property: PropertyInfo): string {
    if (property.unionTypeInfo?.memberTypes) {
      const convertedTypes = property.unionTypeInfo.memberTypes.map(type => {
        // 移除空格并处理类型
        const cleanType = type.trim();

        // 如果是对象类型，转换为Sendable版本
        if (this.isObjectType(cleanType)) {
          return `Sendable${cleanType}`;
        }

        return cleanType;
      });
      return convertedTypes.join(' | ');
    }

    // 如果没有详细的联合类型信息，尝试从原始类型文本解析
    const typeText = property.tsTypeText;
    if (typeText.includes('|')) {
      const types = typeText.split('|').map(type => {
        const cleanType = type.trim();
        if (this.isObjectType(cleanType)) {
          return `Sendable${cleanType}`;
        }
        return cleanType;
      });
      return types.join(' | ');
    }

    return property.tsTypeText;
  }

  private convertMapType(property: PropertyInfo): string {
    const structure = property.genericStructure;
    if (structure?.keyStructure && structure?.valueStructure) {
      const keyType = structure.keyStructure.originalTypeText;
      const valueType = this.convertTypeByStructure(structure.valueStructure);
      return `collections.Map<${keyType}, ${valueType}>`;
    }
    return 'collections.Map<string, ESObject>';
  }

  private convertSetType(property: PropertyInfo): string {
    const structure = property.genericStructure;
    if (structure?.nestedStructure) {
      const elementType = this.convertTypeByStructure(structure.nestedStructure);
      return `collections.Set<${elementType}>`;
    }
    return 'collections.Set<ESObject>';
  }

  private convertTypeByStructure(structure: any): string {
    if (structure.kind === PropertyKind.OBJECT && structure.objectInfo) {
      return `Sendable${structure.objectInfo.objectName}`;
    }
    return structure.originalTypeText;
  }

  private isObjectType(typeName: string): boolean {
    // 基础类型不需要转换
    const primitiveTypes = ['string', 'number', 'boolean', 'bigint', 'null', 'undefined'];
    if (primitiveTypes.includes(typeName)) {
      return false;
    }

    // 集合类型不需要转换（已经处理过）
    if (typeName.startsWith('collections.') || typeName.startsWith('Array<') ||
        typeName.startsWith('Map<') || typeName.startsWith('Set<')) {
      return false;
    }

    // 已经是Sendable类型的不需要再转换
    if (typeName.startsWith('Sendable')) {
      return false;
    }

    // 其他情况认为是对象类型，需要转换
    return true;
  }

  private needsCollectionsImport(result: AnalysisResult): boolean {
    return result.properties.some(prop => {
      const typeText = this.convertToSendableType(prop);
      return typeText.includes('collections.');
    });
  }

  private convertInitializerToSendable(initializerText: string): string {
    // 处理 new Person(...) 的情况
    const objectConstructorPattern = /new\s+(\w+)\s*\(/g;
    let convertedText = initializerText;

    convertedText = convertedText.replace(objectConstructorPattern, (match, className) => {
      if (this.isObjectType(className)) {
        return match.replace(className, `Sendable${className}`);
      }
      return match;
    });

    // 处理 new Set() -> new collections.Set()
    convertedText = convertedText.replace(/new\s+Set\s*\(/g, 'new collections.Set(');
    convertedText = convertedText.replace(/new\s+Map\s*\(/g, 'new collections.Map(');
    convertedText = convertedText.replace(/new\s+Array\s*\(/g, 'new collections.Array(');

    // 处理数组字面量 []
    if (convertedText === '[]') {
      convertedText = 'new collections.Array()';
    }

    return convertedText;
  }
}