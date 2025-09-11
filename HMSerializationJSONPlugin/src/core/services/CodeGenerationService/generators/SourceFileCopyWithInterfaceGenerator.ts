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
import { AnalysisResult, Logger } from '../../..';
import { ImportManager } from '../shared/ImportManager';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';

/**
 * SourceFileCopyWithInterfaceGenerator - 源文件拷贝接口扩展生成器
 *
 * 职责：
 * 1. 完整复制原始源文件内容（解决类型依赖问题）
 * 2. 添加IHMSerializable接口实现
 * 3. 生成三个扩展方法
 * 4. 保持与原始文件的完全兼容性
 */
export class SourceFileCopyWithInterfaceGenerator implements ICodeGenerator {
  private readonly project: Project;
  private readonly importManager: ImportManager;

  constructor(importManager: ImportManager) {
    this.project = new Project();
    this.importManager = importManager;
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

      // 7. 如果有 with 参数，生成注册代码
      if (result.serializableOptions?.with) {
        this.generateCustomSerializerRegistration(tempSourceFile, result);
      }
    }

    // 8. 将修改后的内容写入目标文件
    sourceFile.addStatements(tempSourceFile.getFullText());
  }

  // ============= 核心生成方法 =============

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

    Logger.debug(`为类 ${result.className} 生成getType方法`);
  }

  private generateConvertToSendableMethod(classDecl: ClassDeclaration, result: AnalysisResult): void {
    // 检查是否已存在该方法
    if (classDecl.getMethod('convertToSendable')) {
      Logger.warn(`类 ${result.className} 已存在convertToSendable方法，跳过生成`);
      return;
    }

    // TODO: 后续需要实现具体的Sendable转换逻辑
    const methodBody = `throw new Error('Sendable support not enabled for ${result.className}');`;

    classDecl.addMethod({
      name: 'convertToSendable',
      returnType: 'lang.ISendable',
      statements: [methodBody]
    });

    Logger.debug(`为类 ${result.className} 生成convertToSendable方法`);
  }

  private generateToJsonMethod(classDecl: ClassDeclaration, result: AnalysisResult): void {
    // 检查是否已存在该方法
    if (classDecl.getMethod('toJson')) {
      Logger.warn(`类 ${result.className} 已存在toJson方法，跳过生成`);
      return;
    }

    // TODO: 后续需要实现具体的JSON序列化逻辑
    const methodBody = 'return \'\'';

    classDecl.addMethod({
      name: 'toJson',
      returnType: 'string',
      statements: [methodBody]
    });

    Logger.debug(`为类 ${result.className} 生成toJson方法`);
  }

  private generateCustomSerializerRegistration(sourceFile: SourceFile, result: AnalysisResult): void {
    const withExpression = result.serializableOptions!.with!;
    const registerCode = `registerAutoGeneratedSerializerEntry(${result.className}, ${withExpression})`;
    
    sourceFile.addStatements(registerCode);
    this.importManager.registerCoreImports(['registerAutoGeneratedSerializerEntry'])
    Logger.debug(`为类 ${result.className} 生成自定义序列化器注册代码`);
  }

  // ============= 工具方法 =============

  private registerImports(): void {
    this.importManager.registerArkTSImports(['lang'])

    this.importManager.registerJsonImports(['IHMSerializable']);
  }
}