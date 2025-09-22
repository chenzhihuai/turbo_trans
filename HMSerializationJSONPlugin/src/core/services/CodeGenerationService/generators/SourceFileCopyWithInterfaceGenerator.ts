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
import { ICodeGenerator } from '../types/GeneratorTypes';
import { AnalysisResult, Logger, PropertyInfo, PropertyKind } from '../../..';
import { ImportManager } from '../shared/ImportManager';
import { SendableCompatibilityChecker } from '../shared/SendableCompatibilityChecker';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';

export class SourceFileCopyWithInterfaceGenerator implements ICodeGenerator {
  private readonly project: Project;
  private readonly importManager: ImportManager;
  private readonly compatibilityChecker

  constructor(importManager: ImportManager) {
    this.project = new Project();
    this.importManager = importManager;
    this.compatibilityChecker = new SendableCompatibilityChecker()
  }

  canHandle(result: AnalysisResult): boolean {
    // 只要sourceFilePathAbs有效就需要拷贝
    return SerializationPathUtil.exist(result.sourceFilePathAbs)
  }

  generate(sourceFile: SourceFile, results: AnalysisResult[]): void {
    this.registerImports()

    // 1. 获取原始源文件的完整内容并移除原始import语句
    const contentWithoutImports = this.copySourceFileContentWithTransformedImports(results[0]);

    // 2. 创建临时源文件进行AST操作
    const tempSourceFile = this.project.createSourceFile('temp.ts', contentWithoutImports, { overwrite: true });

    for (const result of results) {
      const className = result.className;
      // 3. 找到目标类并添加接口实现
      const targetClass = tempSourceFile.getClassOrThrow(className);

      // 4. 检查方法冲突
      this.checkMethodConflicts(targetClass, className);

      // 5. 添加IHMSerializable接口
      this.addIHMSerializableInterface(targetClass);

      // 6. 生成三个核心方法
      this.generateGetTypeMethod(targetClass, result);
      this.generateConvertToSendableMethod(targetClass, result);
      this.generateToJsonMethod(targetClass, result);
    }

    // 8. 将修改后的内容写入目标文件
    sourceFile.addStatements(tempSourceFile.getFullText());
  }

  private copySourceFileContentWithTransformedImports(result: AnalysisResult): string {
    if (!result.originalClass) {
      throw new Error(`Missing originalClass for ${result.className}. Cannot copy source file content.`);
    }

    const originalSourceFile = result.originalClass.getSourceFile();
    const originalFilePath = originalSourceFile.getFilePath();
    const originalDir = SerializationPathUtil.dirname(originalFilePath)

    // 创建临时源文件用于AST操作
    const tempSourceFile = this.project.createSourceFile('temp-original.ts', originalSourceFile.getFullText(), { overwrite: true });
    
    // 移除所有import声明
    const importDeclarations = tempSourceFile.getImportDeclarations();
    importDeclarations.forEach(importDecl => {
      const specifier = importDecl.getModuleSpecifierValue()
      const names = importDecl.getNamedImports().map((names)=> names.getName())

      const importOriginAbs = SerializationPathUtil.pathResolve(originalDir, specifier);
      if (SerializationPathUtil.exist(importOriginAbs + '.ets')) {
        // 路径存在，使用模块化路径计算
        const importOriginAbsWithExt = importOriginAbs + '.ets';
        names.forEach(name => {
          this.importManager.registerCustomTypeImport(importOriginAbsWithExt, name);
        })
      } else {
        // 不存在该路径，说明可能为包名，暂时不动
        names.forEach(name => {
          this.importManager.registerCustomImport(specifier, name)
        })
      }
      // 先删除源文件导入，统一注册到importManger中处理
      importDecl.remove()
    });
    
    const contentWithoutImports = tempSourceFile.getFullText();
    
    if (!contentWithoutImports || contentWithoutImports.trim().length === 0) {
      throw new Error(`Source file content is empty after removing imports for ${result.className}`);
    }

    Logger.debug(`成功拷贝 ${originalFilePath} 文件内容并替换import语句`);
    return contentWithoutImports;
  }

  private addIHMSerializableInterface(classDecl: ClassDeclaration): void {
    // 检查是否已经实现了接口
    const existingImplements = classDecl.getImplements().map(impl => impl.getText());
    if (existingImplements.some(impl => impl.includes('IHMSerializable'))) {
      Logger.warn(`类 ${classDecl.getName()} 已经实现了IHMSerializable接口, 跳过接口添加`);
      return;
    }

    // 添加接口实现
    classDecl.addImplements('IHMSerializable');
    Logger.debug(`为类 ${classDecl.getName()} 添加IHMSerializable接口实现`);
  }

  private checkMethodConflicts(classDecl: ClassDeclaration, className: string): void {
    const existingMethods = classDecl.getMethods().map(method => method.getName());
    const methodsToAdd = ['getType', 'convertToSendable', 'toJson'];
    
    const conflicts = methodsToAdd.filter(methodName => existingMethods.includes(methodName));
    
    if (conflicts.length > 0) {
      Logger.warn(`类 ${className} 中存在方法名冲突：${conflicts.join(', ')}。将跳过这些方法的生成。`);
    }
  }

  private generateGetTypeMethod(classDecl: ClassDeclaration, result: AnalysisResult): void {
    // 检查是否已存在该方法
    if (classDecl.getMethod('getType')) {
      Logger.warn(`类 ${result.className} 已存在getType方法，跳过生成`);
      return;
    }

    const methodBody = `return ${result.className};`;

    classDecl.addMethod({
      name: 'getType',
      returnType: 'Function',
      statements: [methodBody]
    });
  }

  private generateConvertToSendableMethod(classDecl: ClassDeclaration, result: AnalysisResult): void {
    // 检查是否已存在该方法
    if (classDecl.getMethod('convertToSendable')) {
      Logger.warn(`类 ${result.className} 已存在convertToSendable方法，跳过生成`);
      return;
    }

    const isSendable = this.compatibilityChecker.shouldGenerateSendableClass(result)

    if (!isSendable) {
      // 如果不需要生成Sendable类，返回undefined
      classDecl.addMethod({
        name: 'convertToSendable',
        returnType: 'undefined',
        statements: ['return undefined;']
      });
      return;
    }

    // 分类属性
    const { constructorProps, assignmentProps } = this.categorizePropertiesByConstructor(result);
    // 生成方法体
    const methodBody = this.generateConvertToSendableMethodBody(result, constructorProps, assignmentProps);

    let sendableClassName = `Sendable${result.className}`;
    if (result.getGenericParameters().length > 0) {
      sendableClassName += `<${result.getGenericParameters().join(', ')}>`
    }
    classDecl.addMethod({
      name: 'convertToSendable',
      returnType: sendableClassName,
      statements: [methodBody]
    });
  }

  private generateToJsonMethod(classDecl: ClassDeclaration, result: AnalysisResult): void {
    // 检查是否已存在该方法
    if (classDecl.getMethod('toJson')) {
      Logger.warn(`类 ${result.className} 已存在toJson方法，跳过生成`);
      return;
    }

    const methodBody = 'return HMJSON.encodeToString(this, typeKey)';

    // 获取类的泛型参数
    const genericParameters = result.getGenericParameters();

    // 构建完整的类型名（包含泛型参数）
    let fullTypeName: string;
    if (genericParameters.length > 0) {
      // 对于泛型类：ClassName<T, U>
      fullTypeName = `${classDecl.getNameOrThrow()}<${genericParameters.join(', ')}>`;
    } else {
      // 对于非泛型类：ClassName
      fullTypeName = classDecl.getNameOrThrow();
    }

    classDecl.addMethod({
      name: 'toJson',
      returnType: 'string',
      typeParameters: [{
        name: 'R',  // 使用 R 避免与类的泛型参数冲突
        default: fullTypeName
      }],
      parameters: [{
        name: 'typeKey',
        type: 'TypeKey<R>',
        hasQuestionToken: true
      }],
      statements: [methodBody]
    });
  }

  private registerImports(): void {
    this.importManager.registerArkTSImports(['collections', 'lang'])

    this.importManager.registerJsonImports(['IHMSerializable', 'HMJSON']);

    this.importManager.registerCoreImports(['TypeKey']);
  }


  // ============= convertToSendable方法生成 =============

  /**
   * 根据构造函数分类属性
   */
  private categorizePropertiesByConstructor(result: AnalysisResult): {
    constructorProps: PropertyInfo[],
    assignmentProps: PropertyInfo[]
  } {
    const constructorProps: PropertyInfo[] = [];
    const assignmentProps: PropertyInfo[] = [];

    // 获取兼容的属性
    const compatibleProperties = result.properties.filter(prop => {
      if (prop.isTransient) return false;
      const compatibility = this.compatibilityChecker.checkProperty(prop);
      return compatibility.isCompatible;
    });

    for (const prop of compatibleProperties) {
      if (this.isConstructorParameter(prop, result.constructorParams)) {
        constructorProps.push(prop);
      } else {
        assignmentProps.push(prop);
      }
    }

    return { constructorProps, assignmentProps };
  }

  private isConstructorParameter(property: PropertyInfo, constructorParams?: any[]): boolean {
    if (!constructorParams || constructorParams.length === 0) {
      return false;
    }

    return constructorParams.some(param => param.name === property.name);
  }

  private generateConvertToSendableMethodBody(
    result: AnalysisResult,
    constructorProps: PropertyInfo[],
    assignmentProps: PropertyInfo[]
  ): string {
    const sendableClassName = `Sendable${result.className}`;
    const statements: string[] = [];

    // 生成构造函数调用
    const constructorCall = this.generateConstructorCall(constructorProps, sendableClassName, result.getGenericParameters());
    statements.push(`const sendable = ${constructorCall};`);

    // 生成属性赋值语句
    if (assignmentProps.length > 0) {
      statements.push('');
      statements.push('// 非构造函数属性赋值');
      assignmentProps.forEach(prop => {
        const assignment = this.generatePropertyAssignment(prop);
        statements.push(`sendable.${prop.name} = ${assignment};`);
      });
    }

    statements.push('');
    statements.push('return sendable;');

    return statements.join('\n');
  }

  private generateConstructorCall(constructorProps: PropertyInfo[], sendableClassName: string, genericParameters: string[]): string {
    if (constructorProps.length === 0) {
      return `new ${sendableClassName}${genericParameters.length > 0 ? '<' + genericParameters.join(', ') + '>' : ''}()`;
    }

    const args = constructorProps.map(prop => {
      return this.generatePropertyConversion(prop, 'this.');
    }).join(', ');

    return `new ${sendableClassName}${genericParameters.length > 0 ? '<' + genericParameters.join(', ') + '>' : ''}(${args})`;
  }

  private generatePropertyAssignment(prop: PropertyInfo): string {
    return this.generatePropertyConversion(prop, 'this.');
  }

  private generatePropertyConversion(prop: PropertyInfo, prefix: string): string {
    const sourceValue = `${prefix}${prop.name}`;

    switch (prop.kind) {
      case PropertyKind.ARRAY:
        return `new collections.Array(...${sourceValue})`;

      case PropertyKind.MAP:
        return `new collections.Map(${sourceValue}.entries())`;

      case PropertyKind.SET:
        return `new collections.Set(${sourceValue})`;

      case PropertyKind.OBJECT:
        // 嵌套对象调用其convertToSendable方法
        return prop.isMust
          ? `${sourceValue}?.convertToSendable()`
          : `${sourceValue}.convertToSendable()`;

      default:
        // 基础类型直接传递，包括 @Transient 属性
        return sourceValue;
    }
  }
}