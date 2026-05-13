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
  ClassDeclaration, EnumDeclaration, InterfaceDeclaration, EnumMember,
  ImportDeclaration, SourceFile, TypeAliasDeclaration
} from 'ts-morph';
import {
  ClassDetails, EnumDetails, EnumMemberInfo, InterfaceDetails, TypeAliasDetails, TypeDependency, TypeDetails, TypeKind
} from '..';
import { ArkAnalyzerUtil, ClassInfo } from '../utils/ArkAnalyzerUtil';
import SerializationPathUtil from '../utils/SerializationPathUtil';
import { TsMorphUtil } from '../utils/TsMorphUtil';
import { Logger } from '../logger/Logger';
import { TypeHandlerRegistry } from '../handlers';

export class CustomTypeAnalyzer {
  private static readonly INSTANCE: CustomTypeAnalyzer = new CustomTypeAnalyzer();
  /** 类型查找缓存 <名称+路径，依赖地址> */
  private searchCache = new Map<string, TypeDependency | null>();

  private constructor() {
  }

  public static getInstance(): CustomTypeAnalyzer {
    return this.INSTANCE;
  }

  /**
   * 类型查找方法-实现本文件-->本模块-->跨模块三步走查找逻辑
   *
   * @param targetName 目标类型名称
   * @param sourceFile 起始源文件
   * @returns 查找结果，未找到时返回 null
   */
  public findDefinition(targetName: string, sourceFile: SourceFile): TypeDependency | null {
    const cacheKey = `${sourceFile.getFilePath()}:${targetName}`;

    // 检查缓存
    if (cacheKey && this.searchCache.has(cacheKey)) {
      const cached = this.searchCache.get(cacheKey);
      return cached !== undefined ? cached : null;
    }

    let result: TypeDependency | null;

    // 步骤1：在当前文件中查找
    result = this.findInCurrentFile(targetName, sourceFile);
    if (result) {
      if (cacheKey) {
        this.searchCache.set(cacheKey, result);
      }
      return result;
    }

    // 步骤2：根据导入语句查找本模块内的类型定义
    result = this.findInImports(targetName, sourceFile);
    if (result) {
      if (cacheKey) {
        this.searchCache.set(cacheKey, result);
      }
      return result;
    }

    // 步骤3：查找oh_modules中的跨模块类型定义
    result = this.findInCrossModule(targetName, sourceFile);
    if (result) {
      if (cacheKey) {
        this.searchCache.set(cacheKey, result);
      }
      return result;
    }

    // 缓存未找到的结果
    if (cacheKey) {
      this.searchCache.set(cacheKey, null);
    }
    return null;
  }

  public findClassDeclFromClassName(className: string,
    sourceFile: SourceFile): ClassDeclaration | InterfaceDeclaration | null {
    const res = this.findDefinition(className, sourceFile);
    if (res && res.typeKind === TypeKind.CLASS) {
      return (res.details as ClassDetails).classDecl;
    }
    if (res && res.typeKind === TypeKind.INTERFACE) {
      return (res.details as InterfaceDetails).interfaceDecl;
    }
    return null;
  }

  public clearCache(): void {
    this.searchCache.clear();
  }

  private findInCurrentFile(targetName: string, sourceFile: SourceFile): TypeDependency | null {
    const typeDetail = this.searchInSourceFile(targetName, sourceFile);
    if (typeDetail) {
      return {
        typeName: targetName,
        typeKind: typeDetail.kind,
        importPath: '',
        source: {
          type: 'local',
          sourceFilePath: sourceFile.getFilePath()
        },
        details: typeDetail
      };
    }
    return null;
  }

  private findInImports(targetName: string, sourceFile: SourceFile): TypeDependency | null {
    const imports = sourceFile.getImportDeclarations();

    for (const importDecl of imports) {
      // TODO:当前实现只处理命名导入，default导入和命名空间导入暂未支持
      const namedImports = importDecl.getNamedImports();
      const matchedImport = namedImports.find(ni => ni.getName() === targetName);

      if (!matchedImport) {
        continue;
      }

      const specifierValue = importDecl.getModuleSpecifierValue();
      const result = this.processImportMatch(importDecl, targetName, sourceFile, specifierValue);

      if (result) {
        return result;
      }
    }

    return null;
  }

  /**
   * 处理导入匹配，解析外部文件中的类型定义
   *
   * 处理流程：
   * 1. 解析模块路径 → 路径无效则返回 null
   * 2. 加载外部源文件 → 加载失败则返回 null
   * 3. 在外部文件中查找类型 → 未找到则返回 null
   * 4. 构建并返回类型依赖信息
   */
  private processImportMatch(
    importDecl: ImportDeclaration,
    targetName: string,
    sourceFile: SourceFile,
    specifierValue: string
  ): TypeDependency | null {
    const moduleSpecifier = importDecl.getModuleSpecifierValue();
    const resolvedPath = this.resolveImportPath(moduleSpecifier, sourceFile);

    // 条件1：路径解析失败或文件不存在，无法继续处理
    if (!resolvedPath || !SerializationPathUtil.exist(resolvedPath)) {
      return null;
    }

    // 条件2：无法加载外部源文件（文件损坏或格式不支持）
    const externalSourceFile = this.getOrLoadSourceFile(resolvedPath);
    if (!externalSourceFile) {
      return null;
    }

    // 条件3：在外部文件中未找到目标类型定义
    const typeDetail = this.searchInSourceFile(targetName, externalSourceFile);
    if (!typeDetail) {
      return null;
    }

    // 所有条件通过，构建类型依赖结果
    return {
      typeName: targetName,
      typeKind: typeDetail.kind,
      importPath: specifierValue,
      source: {
        type: 'imported',
        sourceFilePath: externalSourceFile.getFilePath(),
        originalImport: specifierValue
      },
      details: typeDetail
    };
  }

  private findInCrossModule(targetName: string, sourceFile: SourceFile): TypeDependency | null {
    const crossModuleImport = this.findCrossModuleImport(targetName, sourceFile);
    if (!crossModuleImport) {
      return null;
    }

    const classInfo = this.findClassByArkAnalyzer(targetName, crossModuleImport.moduleName);
    if (!classInfo) {
      Logger.warn(`[TurboTrans] Cross-module class not found: ${targetName} in ${crossModuleImport.moduleName}`);
      return null;
    }

    return this.loadAndParseTypeFromPath(targetName, classInfo, crossModuleImport.importPath);
  }

  private findCrossModuleImport(targetName: string, sourceFile: SourceFile): {
    moduleName: string;
    importPath: string
  } | null {
    const imports = sourceFile.getImportDeclarations();

    for (const importDecl of imports) {
      const specifierValue = importDecl.getModuleSpecifierValue();

      if (!this.isCrossModuleImport(specifierValue)) {
        continue;
      }

      const namedImports = importDecl.getNamedImports();
      const matchedImport = namedImports.find(ni => ni.getName() === targetName);

      if (matchedImport) {
        return {
          moduleName: this.extractModuleName(specifierValue),
          importPath: specifierValue
        };
      }
    }

    return null;
  }

  /**
   * 判断是否为跨模块导入
   * 跨模块导入特征：
   * 1. 非相对路径（不以 ./ 或 ../ 开头）
   * 2. 非系统模块（@kit.*, @ohos.*, @arkts.*, @system.*）
   * 3. 包括普通模块名（如 'common'）和组织模块（如 '@hadss/turbo-trans-core'）
   */
  private isCrossModuleImport(moduleSpecifier: string): boolean {
    const isRelative = moduleSpecifier.startsWith('./') || moduleSpecifier.startsWith('../');
    if (isRelative) {
      return false;
    }

    if (moduleSpecifier.startsWith('@')) {
      return !this.isSystemModule(moduleSpecifier);
    }

    return true;
  }

  /**
   * 判断是否为系统模块
   * 系统模块特征：@kit.*, @ohos.*, @arkts.*, @system.*
   */
  private isSystemModule(moduleSpecifier: string): boolean {
    const systemPrefixes = ['@kit.', '@ohos.', '@arkts.', '@system.'];
    return systemPrefixes.some(prefix => moduleSpecifier.startsWith(prefix));
  }

  /**
   * 从模块路径中提取模块名
   * 支持格式：
   * - 'common' -> 'common'
   * - 'common/models' -> 'common'
   * - '@hadss/turbo-trans-core' -> '@hadss/turbo-trans-core'
   * - '@org/module/path' -> '@org/module'
   */
  private extractModuleName(moduleSpecifier: string): string {
    if (moduleSpecifier.startsWith('@')) {
      const parts = moduleSpecifier.split('/');
      if (parts.length >= 2) {
        return `${parts[0]}/${parts[1]}`;
      }
      return moduleSpecifier;
    }

    const parts = moduleSpecifier.split('/');
    return parts[0];
  }

  /**
   * 使用ArkAnalyzer查找跨模块类
   */
  private findClassByArkAnalyzer(className: string, moduleName: string): ClassInfo | null {
    const arkAnalyzer = ArkAnalyzerUtil.getInstance();
    return arkAnalyzer.findClassInModule(className, moduleName);
  }

  /**
   * 加载并解析类型信息
   */
  private loadAndParseTypeFromPath(targetName: string, classInfo: ClassInfo,
    importPath: string): TypeDependency | null {
    const externalSourceFile = this.getOrLoadSourceFile(classInfo.filePath);
    if (!externalSourceFile) {
      Logger.warn(`[TurboTrans] Failed to load source file: ${classInfo.filePath}`);
      return null;
    }

    const typeDetail = this.searchInSourceFile(targetName, externalSourceFile);
    if (!typeDetail) {
      return null;
    }

    return {
      typeName: targetName,
      typeKind: typeDetail.kind,
      importPath: importPath,
      source: {
        type: 'cross-module',
        sourceFilePath: classInfo.filePath,
        moduleName: classInfo.moduleName,
        originalImport: importPath
      },
      details: typeDetail
    };
  }

  private searchInSourceFile(targetName: string, sourceFile: SourceFile): TypeDetails | null {
    // 查找类定义
    const classes = sourceFile.getClasses();
    for (const classDecl of classes) {
      if (classDecl.getName() === targetName) {
        return this.parseClassDetails(classDecl);
      }
    }

    // 查找接口定义
    const interfaces = sourceFile.getInterfaces();
    for (const interfaceDecl of interfaces) {
      if (interfaceDecl.getName() === targetName) {
        return this.parseInterfaceDetails(interfaceDecl);
      }
    }

    // 查找枚举定义
    const enums = sourceFile.getEnums();
    for (const enumDecl of enums) {
      if (enumDecl.getName() === targetName) {
        return this.parseEnumDetails(enumDecl);
      }
    }

    // 查找类型定义
    const types = sourceFile.getTypeAliases();
    for (const typeAliasDecl of types) {
      if (typeAliasDecl.getName() === targetName) {
        return this.parseTypeAliasDetails(typeAliasDecl);
      }
    }

    return null;
  }

  private parseEnumDetails(enumDecl: EnumDeclaration): EnumDetails {
    const members: EnumMemberInfo[] = [];
    let valueType: 'string' | 'number' = 'number';
    let numericValue = 0;

    const enumMembers = enumDecl.getMembers();
    for (const member of enumMembers) {
      const {
        memberValue,
        literalValue,
        type,
        nextValue
      } = this.parseEnumMember(member, numericValue);
      numericValue = nextValue;

      if (type === 'string') {
        valueType = 'string';
      }

      members.push({
        name: member.getName(),
        value: memberValue,
        literalValue
      });
    }
    return { kind: TypeKind.ENUM, valueType, members };
  }

  /**
   * 解析枚举成员的值信息
   *
   * 处理四种情况（互斥，按优先级顺序判断）：
   * 1. 无初始化器 → 使用自增数字值
   * 2. 双引号字符串 "value" → 字符串类型
   * 3. 单引号字符串 'value' → 字符串类型（转换为双引号）
   * 4. 数字字面量 → 数字类型，后续成员从此值+1继续自增
   * 5. 其他表达式 → 作为字符串处理（兜底情况）
   *
   * @param member 枚举成员节点
   * @param numericValue 当前自增数字值
   * @returns 成员值信息，包含实际值、字面量表示、类型和下一个自增值
   */
  private parseEnumMember(member: EnumMember, numericValue: number): {
    memberValue: string | number;
    literalValue: string;
    type: 'string' | 'number';
    nextValue: number
  } {
    const initializer = member.getInitializer();

    // 情况1：无初始化器，使用自增数字值（如 enum { A, B, C } 中的 A=0, B=1, C=2）
    if (!initializer) {
      return {
        memberValue: numericValue,
        literalValue: numericValue.toString(),
        type: 'number',
        nextValue: numericValue + 1
      };
    }

    const initText = initializer.getText().trim();

    // 情况2：双引号字符串（如 enum { A = "hello" }）
    if (initText.startsWith('"') && initText.endsWith('"')) {
      return this.createStringEnumResult(initText.slice(1, -1), initText, numericValue);
    }

    // 情况3：单引号字符串（如 enum { A = 'hello' }），转换为双引号格式
    if (initText.startsWith("'") && initText.endsWith("'")) {
      const val = initText.slice(1, -1);
      return this.createStringEnumResult(val, `"${val}"`, numericValue);
    }

    // 情况4：数字字面量（如 enum { A = 10 }），后续成员从 11 开始自增
    const numValue = parseInt(initText, 10);
    if (!isNaN(numValue)) {
      return { memberValue: numValue, literalValue: numValue.toString(), type: 'number', nextValue: numValue + 1 };
    }

    // 情况5：其他表达式（如常量引用），作为字符串处理
    return this.createStringEnumResult(initText, `"${initText}"`, numericValue);
  }

  /**
   * 创建字符串类型枚举成员结果
   * 注意：字符串枚举不影响自增值，nextValue 保持不变
   */
  private createStringEnumResult(
    memberValue: string,
    literalValue: string,
    numericValue: number
  ): { memberValue: string; literalValue: string; type: 'string'; nextValue: number } {
    return { memberValue, literalValue, type: 'string', nextValue: numericValue };
  }

  private parseClassDetails(classDecl: ClassDeclaration): ClassDetails {
    return {
      kind: TypeKind.CLASS,
      classDecl,
      isGeneric: classDecl.getTypeParameters().length > 0
    };
  }

  private parseInterfaceDetails(interfaceDecl: InterfaceDeclaration): InterfaceDetails {
    return {
      kind: TypeKind.INTERFACE,
      interfaceDecl,
      isGeneric: interfaceDecl.getTypeParameters().length > 0
    };
  }

  private parseTypeAliasDetails(typeAliasDecl: TypeAliasDeclaration): TypeAliasDetails {
    const aliasedType = typeAliasDecl.getTypeNodeOrThrow().getText();

    // 解析实际类型节点，填充 resolvedType
    const actualTypeNode = typeAliasDecl.getTypeNodeOrThrow();

    // 递归解析实际类型结构
    const resolvedType = TypeHandlerRegistry.getInstance().parseType(actualTypeNode, {
      withParam: undefined,
      genericParams: [],
      propertyHasQuestionToken: false,
      isSerializableWithLenientMode: false
    });

    return { kind: TypeKind.TYPE, aliasedType, resolvedType };
  }

  private resolveImportPath(moduleSpecifier: string, sourceFile: SourceFile): string | null {
    const currentFilePath = sourceFile.getFilePath();
    const currentDir = SerializationPathUtil.dirname(currentFilePath);

    // 处理相对路径导入
    if (moduleSpecifier.startsWith('./') || moduleSpecifier.startsWith('../')) {
      const resolvedPath = SerializationPathUtil.pathResolve(currentDir, moduleSpecifier);

      // 尝试不同的文件扩展名
      const extensions = ['.ets', '.d.ets'];
      for (const ext of extensions) {
        const fullPath = resolvedPath + ext;
        if (SerializationPathUtil.exist(fullPath)) {
          return fullPath;
        }
      }
    }

    return null;
  }

  private getOrLoadSourceFile(filePath: string): SourceFile | null {
    const existingFile = TsMorphUtil.getProject().getSourceFile(filePath);
    if (existingFile) {
      return existingFile;
    }

    if (SerializationPathUtil.exist(filePath)) {
      return TsMorphUtil.getProject().addSourceFileAtPath(filePath);
    }

    return null;
  }
}
