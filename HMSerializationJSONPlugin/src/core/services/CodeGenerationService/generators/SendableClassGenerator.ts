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
import { AnalysisResult, Logger, PropertyInfo, PropertyKind, GenericStructure } from '../../..';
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

    // 使用GenericStructure进行类型转换
    return this.convertTypeByStructure(property.genericStructure, property);
  }

  /**
   * 根据GenericStructure递归转换类型
   */
  private convertTypeByStructure(structure: GenericStructure | undefined, property: PropertyInfo): string {
    if (!structure) {
      // 如果没有GenericStructure，则根据PropertyKind进行基本处理
      return this.convertBasicType(property);
    }

    switch (structure.kind) {
      case PropertyKind.ARRAY:
        return this.convertArrayTypeFromStructure(structure);

      case PropertyKind.MAP:
        return this.convertMapTypeFromStructure(structure);

      case PropertyKind.SET:
        return this.convertSetTypeFromStructure(structure);

      case PropertyKind.OBJECT:
        return this.convertObjectTypeFromStructure(structure);

      case PropertyKind.UNION:
        return this.convertUnionTypeFromStructure(structure);

      case PropertyKind.OPTIONAL:
        return this.convertOptionalTypeFromStructure(structure);

      case PropertyKind.NULLABLE:
        return this.convertNullableTypeFromStructure(structure);

      case PropertyKind.ENUM:
        return structure.originalTypeText;

      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
      case PropertyKind.NULL:
      case PropertyKind.UNDEFINED:
        return structure.originalTypeText;

      default:
        Logger.warn(`未知类型: ${structure.kind}, 使用原始类型`);
        return structure.originalTypeText;
    }
  }

  /**
   * 转换基本类型（没有GenericStructure的情况）
   */
  private convertBasicType(property: PropertyInfo): string {
    switch (property.kind) {
      case PropertyKind.OBJECT:
        // 如果是对象但没有GenericStructure，尝试从类型文本推断
        if (this.isObjectType(property.tsTypeText)) {
          return `Sendable${property.tsTypeText}`;
        }
        return property.tsTypeText;

      default:
        return property.tsTypeText;
    }
  }

  private getSendableClassName(result: AnalysisResult): string {
    return `Sendable${result.className}`;
  }

  private addNecessaryImports(targetSourceFile: SourceFile, result: AnalysisResult): void {
    // 1. 根据属性中使用的对象类型添加Sendable导入
    const usedSendableClasses = this.extractUsedSendableClasses(result);

    usedSendableClasses.forEach(className => {
      targetSourceFile.addImportDeclaration({
        moduleSpecifier: `./${className}`,
        namedImports: [className]
      });
    });

    // 2. 检查是否需要collections导入
    const needsCollections = this.needsCollectionsImport(result);
    if (needsCollections) {
      targetSourceFile.addImportDeclaration({
        moduleSpecifier: '@kit.ArkTS',
        namedImports: ['collections']
      });
      Logger.debug('添加了collections导入语句');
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
          Logger.debug(`构造函数参数 ${paramName} 类型从 ${propertyInfo.tsTypeText} 转换为 ${sendableType}`);
        }
      });
    });
  }

  /**
   * 基于GenericStructure转换数组类型
   */
  private convertArrayTypeFromStructure(structure: GenericStructure): string {
    if (!structure.nestedStructure) {
      Logger.warn('数组类型缺少nestedStructure，使用默认类型');
      return 'collections.Array<ESObject>';
    }

    const elementType = this.convertTypeByStructure(structure.nestedStructure, {
      name: 'arrayElement',
      tsTypeText: structure.nestedStructure.originalTypeText,
      kind: structure.nestedStructure.kind,
      isOptional: false,
      isRequired: false,
      isTransient: false,
      genericStructure: structure.nestedStructure
    });

    return `collections.Array<${elementType}>`;
  }

  /**
   * 基于GenericStructure转换对象类型
   */
  private convertObjectTypeFromStructure(structure: GenericStructure): string {
    if (!structure.objectInfo) {
      Logger.warn('对象类型缺少objectInfo，使用原始类型');
      return structure.originalTypeText;
    }

    return `Sendable${structure.objectInfo.objectName}`;
  }

  /**
   * 基于GenericStructure转换联合类型
   */
  private convertUnionTypeFromStructure(structure: GenericStructure): string {
    if (!structure.unionTypeInfo) {
      Logger.warn('联合类型缺少unionTypeInfo，使用原始类型');
      return structure.originalTypeText;
    }

    const { memberTypes, memberKinds } = structure.unionTypeInfo;
    const convertedTypes: string[] = [];

    Logger.debug(`转换联合类型: ${structure.originalTypeText}, 成员: [${memberTypes.join(', ')}]`);

    for (let i = 0; i < memberTypes.length; i++) {
      const memberType = memberTypes[i];
      const memberKind = memberKinds[i];

      Logger.debug(`处理联合成员 ${i}: ${memberType} (kind: ${memberKind})`);

      // 为每个成员类型创建临时的GenericStructure
      const memberStructure: GenericStructure = {
        kind: memberKind,
        originalTypeText: memberType,
        dependencies: [],
        depth: 0
      };

      // 如果是对象类型，转换为Sendable版本
      if (memberKind === PropertyKind.OBJECT && this.isObjectType(memberType)) {
        const convertedType = `Sendable${memberType}`;
        convertedTypes.push(convertedType);
        Logger.debug(`对象类型转换: ${memberType} -> ${convertedType}`);
      } else {
        // 其他类型递归处理
        const convertedType = this.convertTypeByStructure(memberStructure, {
          name: 'unionMember',
          tsTypeText: memberType,
          kind: memberKind,
          isOptional: false,
          isRequired: false,
          isTransient: false,
          genericStructure: memberStructure
        });
        convertedTypes.push(convertedType);
        Logger.debug(`其他类型处理: ${memberType} -> ${convertedType}`);
      }
    }

    const result = convertedTypes.join(' | ');
    Logger.debug(`联合类型转换结果: ${structure.originalTypeText} -> ${result}`);
    return result;
  }

  /**
   * 基于GenericStructure转换Map类型
   */
  private convertMapTypeFromStructure(structure: GenericStructure): string {
    if (!structure.keyStructure || !structure.valueStructure) {
      Logger.warn('Map类型缺少keyStructure或valueStructure，使用默认类型');
      return 'collections.Map<string, ESObject>';
    }

    const keyType = this.convertTypeByStructure(structure.keyStructure, {
      name: 'mapKey',
      tsTypeText: structure.keyStructure.originalTypeText,
      kind: structure.keyStructure.kind,
      isOptional: false,
      isRequired: false,
      isTransient: false,
      genericStructure: structure.keyStructure
    });

    const valueType = this.convertTypeByStructure(structure.valueStructure, {
      name: 'mapValue',
      tsTypeText: structure.valueStructure.originalTypeText,
      kind: structure.valueStructure.kind,
      isOptional: false,
      isRequired: false,
      isTransient: false,
      genericStructure: structure.valueStructure
    });

    return `collections.Map<${keyType}, ${valueType}>`;
  }

  /**
   * 基于GenericStructure转换Set类型
   */
  private convertSetTypeFromStructure(structure: GenericStructure): string {
    if (!structure.nestedStructure) {
      Logger.warn('Set类型缺少nestedStructure，使用默认类型');
      return 'collections.Set<ESObject>';
    }

    const elementType = this.convertTypeByStructure(structure.nestedStructure, {
      name: 'setElement',
      tsTypeText: structure.nestedStructure.originalTypeText,
      kind: structure.nestedStructure.kind,
      isOptional: false,
      isRequired: false,
      isTransient: false,
      genericStructure: structure.nestedStructure
    });

    return `collections.Set<${elementType}>`;
  }

  /**
   * 基于GenericStructure转换Optional类型 (T | undefined)
   */
  private convertOptionalTypeFromStructure(structure: GenericStructure): string {
    if (!structure.nestedStructure) {
      Logger.warn('Optional类型缺少nestedStructure，使用原始类型');
      return structure.originalTypeText;
    }

    const innerType = this.convertTypeByStructure(structure.nestedStructure, {
      name: 'optionalInner',
      tsTypeText: structure.nestedStructure.originalTypeText,
      kind: structure.nestedStructure.kind,
      isOptional: false,
      isRequired: false,
      isTransient: false,
      genericStructure: structure.nestedStructure
    });

    // Optional类型保持联合形式: T | undefined
    return `${innerType} | undefined`;
  }

  /**
   * 基于GenericStructure转换Nullable类型 (T | null)
   */
  private convertNullableTypeFromStructure(structure: GenericStructure): string {
    if (!structure.nestedStructure) {
      Logger.warn('Nullable类型缺少nestedStructure，使用原始类型');
      return structure.originalTypeText;
    }

    const innerType = this.convertTypeByStructure(structure.nestedStructure, {
      name: 'nullableInner',
      tsTypeText: structure.nestedStructure.originalTypeText,
      kind: structure.nestedStructure.kind,
      isOptional: false,
      isRequired: false,
      isTransient: false,
      genericStructure: structure.nestedStructure
    });

    // Nullable类型保持联合形式: T | null
    return `${innerType} | null`;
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
      return typeText.includes('collections');
    });
  }

  private convertInitializerToSendable(initializerText: string): string {
    let convertedText = initializerText;

    // 1. 处理数组字面量（最优先）
    if (convertedText === '[]') {
      convertedText = 'new collections.Array()';
    } else if (convertedText.startsWith('[') && convertedText.endsWith(']')) {
      // 处理 [1, 2, 3] 这种情况
      const arrayContent = convertedText.slice(1, -1);
      if (arrayContent.trim()) {
        convertedText = `new collections.Array(${arrayContent})`;
      } else {
        convertedText = 'new collections.Array()';
      }
    }

    // 2. 处理集合类型构造函数（优先于对象类型）
    convertedText = convertedText.replace(/new\s+Set\s*\(/g, 'new collections.Set(');
    convertedText = convertedText.replace(/new\s+Map\s*\(/g, 'new collections.Map(');
    convertedText = convertedText.replace(/new\s+Array\s*\(/g, 'new collections.Array(');

    // 3. 处理对象构造函数：new Person(...) -> new SendablePerson(...)
    const objectConstructorPattern = /new\s+(\w+)\s*\(/g;
    convertedText = convertedText.replace(objectConstructorPattern, (match, className) => {
      // 跳过已经转换的集合类型
      if (className === 'collections' || match.includes('collections.')) {
        return match;
      }

      if (this.isObjectType(className)) {
        return match.replace(className, `Sendable${className}`);
      }
      return match;
    });

    Logger.debug(`初始化器转换: ${initializerText} -> ${convertedText}`);
    return convertedText;
  }
}