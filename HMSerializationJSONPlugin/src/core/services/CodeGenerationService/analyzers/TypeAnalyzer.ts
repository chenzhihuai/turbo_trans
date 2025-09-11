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

import { ClassDeclaration, PropertyDeclaration, SyntaxKind, SourceFile, Project, EnumDeclaration } from 'ts-morph';
import { TypeAnalysisError, PropertyKind } from '../types/AnalysisTypes';
import { PropertyInfo, ConstructorParam, Logger, EnumInfo, EnumMemberInfo } from '../../..';
import { DecoratorConstants } from '../../../constants';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';
import * as path from 'path';
import * as fs from 'fs';

/**
 * TypeAnalyzer - 类型分析核心引擎
 *
 * 负责TypeScript类型的深度分析，包括：
 * - 属性类型识别和分类
 * - 联合类型和多态类型分析
 * - 泛型类型参数提取
 * - 构造函数参数分析
 * - 字面量类型检测和编译报错
 */
export class TypeAnalyzer {
  private project: Project;
  private typeDefinitionCache = new Map<string, PropertyKind | null>();
  private enumInfoCache = new Map<string, EnumInfo | null>();
  private genericParameters: string[] = [];

  constructor(project: Project) {
    this.project = project;
  }

  /**
   * 设置当前分析上下文的泛型参数
   * @param genericParams 当前类的泛型参数列表
   */
  setGenericParameters(genericParams: string[]): void {
    this.genericParameters = genericParams;
  }

  analyzeClassProperties(classDecl: ClassDeclaration): PropertyInfo[] {
    const properties: PropertyInfo[] = [];

    // 获取所有属性声明
    const propertyDeclarations = classDecl.getProperties();

    for (const property of propertyDeclarations) {
      const propertyInfo = this.analyzeProperty(property);
      if (propertyInfo) {
        properties.push(propertyInfo);
      }
    }

    return properties;
  }

  /**
   * 分析类型文本并返回PropertyKind - 公开方法
   * @param typeText 类型文本
   * @param sourceFile 源文件（用于自定义类型解析）
   */
  analyzeTypeText(typeText: string, sourceFile?: SourceFile): PropertyKind {
    return this.analyzeTypeFromText(typeText, sourceFile);
  }

  analyzeConstructorParameters(classDecl: ClassDeclaration): ConstructorParam[] {
    const constructors = classDecl.getConstructors();

    if (constructors.length === 0) {
      return []
    }

    // 取第一个构造函数
    const constructor = constructors[0];
    const parameters: ConstructorParam[] = [];

    for (const param of constructor.getParameters()) {
      parameters.push({
        name: param.getName(),
        type: param.getTypeNodeOrThrow().getText(),
        isOptional: param.hasQuestionToken(),
        hasDefault: param.hasInitializer(),
        defaultValue: param.hasInitializer() ? param.getInitializerOrThrow().getText() : undefined
      });
    }

    return parameters
  }

  // ============= 属性分析核心方法 =============

  private analyzeProperty(property: PropertyDeclaration): PropertyInfo | null {
    const name = property.getName();
    const typeText = property.getTypeNodeOrThrow().getText();
    const kind = this.analyzePropertyType(property);

    // 分析装饰器
    const decorators = this.analyzeDecorators(property);

    // 分析默认值
    const hasDefaultValue = property.hasInitializer();
    const defaultValue = hasDefaultValue ? property.getInitializerOrThrow().getText() : undefined;

    // 分析枚举信息
    let enumInfo: EnumInfo | undefined;
    if (kind === PropertyKind.ENUM) {
      enumInfo = this.getEnumInfo(typeText, property.getSourceFile());
    }

    return {
      name,
      tsTypeText: typeText,
      kind,
      isOptional: property.hasQuestionToken(),
      serialName: decorators.serialName,
      isRequired: decorators.isRequired,
      isTransient: decorators.isTransient,
      defaultValue,
      hasDefaultValue,
      enumInfo
    };
  }

  private analyzePropertyType(property: PropertyDeclaration): PropertyKind {
    const typeNode = property.getTypeNodeOrThrow();
    const typeText = typeNode.getText().trim();

    return this.analyzeTypeFromText(typeText, property.getSourceFile());
  }

  analyzeTypeFromText(typeText: string, sourceFile?: SourceFile): PropertyKind {
    const cleanType = typeText.trim().toLowerCase();

    // 第一层：基础类型识别
    const primitiveType = this.analyzePrimitiveType(cleanType);
    if (primitiveType) {
      return primitiveType;
    }

    // 第二层：集合类型识别
    if (this.isArrayType(typeText)) {
      return PropertyKind.ARRAY;
    }

    if (this.isMapType(typeText)) {
      return PropertyKind.MAP;
    }

    if (this.isSetType(typeText)) {
      return PropertyKind.SET;
    }

    // 第三层：高级类型识别
    if (this.isUnionType(typeText)) {
      const unionAnalysis = this.analyzeUnionType(typeText);
      // 检查是否为字面量联合类型（不支持）
      if (unionAnalysis) {
        this.throwLiteralTypeError(typeText, '字面量联合类型');
      }
      return PropertyKind.UNION;
    }

    // 第四层：泛型类型参数识别
    if (this.isGenericTypeParameter(typeText)) {
      return PropertyKind.GENERIC;
    }

    // 第五层：检测字面量类型（单独的字面量）
    if (this.isLiteralType(typeText)) {
      this.throwLiteralTypeError(typeText, '字面量类型');
    }

    // 第六层：自定义类型识别（类、接口、枚举）
    if (sourceFile) {
      const customTypeKind = this.findTypeDefinition(typeText, sourceFile);
      if (customTypeKind) {
        return customTypeKind;
      }
    }

    // 默认：复杂对象类型
    return PropertyKind.OBJECT;
  }

  // ============= 基础类型识别 =============

  private analyzePrimitiveType(typeText: string): PropertyKind | null {
    switch (typeText) {
      case 'string':
        return PropertyKind.STRING;
      case 'number':
        return PropertyKind.NUMBER;
      case 'boolean':
        return PropertyKind.BOOLEAN;
      case 'bigint':
        return PropertyKind.BIGINT;
      case 'null':
        return PropertyKind.NULL;
      case 'undefined':
        return PropertyKind.UNDEFINED;
      default:
        return null;
    }
  }

  private isArrayType(typeText: string): boolean {
    return typeText.endsWith('[]') ||
      typeText.startsWith('Array<') ||
      typeText.startsWith('ReadonlyArray<');
  }

  private isMapType(typeText: string): boolean {
    return typeText.startsWith('Map<');
  }

  private isSetType(typeText: string): boolean {
    return typeText.startsWith('Set<');
  }

  // ============= 高级类型识别 =============

  private isUnionType(typeText: string): boolean {
    return typeText.includes('|');
  }

  private analyzeUnionType(typeText: string): boolean {
    if (!this.isUnionType(typeText)) {
      return false;
    }

    const memberTypes = typeText.split('|').map(type => type.trim());

    // 检测是否有任何成员是字面量类型
    return memberTypes.some(type => this.isLiteralType(type));
  }

  private isGenericTypeParameter(typeText: string): boolean {
    // 基于实际的泛型参数列表进行准确匹配
    return this.genericParameters.includes(typeText);
  }

  private isLiteralType(typeText: string): boolean {
    return (typeText.startsWith('"') && typeText.endsWith('"')) ||
      (typeText.startsWith("'") && typeText.endsWith("'")) ||
      /^\d+$/.test(typeText) ||
      typeText === 'true' ||
      typeText === 'false';
  }

  private throwLiteralTypeError(typeText: string, context?: string): never {
    throw new TypeAnalysisError(
      `❌ 不支持${context || ''}字面量类型: ${typeText}\n` +
      `HMSerialization框架限制：无法处理字面量类型\n` +
      `📝 解决方案：\n` +
      `  1. 将类型改为基础类型 (string | number | boolean)\n` +
      `  2. 使用 enum 定义枚举类型\n` +
      `  3. 在运行时进行值的范围校验`
    );
  }

  // ============= 枚举分析核心方法 =============

  public getEnumInfo(typeText: string, sourceFile: SourceFile): EnumInfo | undefined {
    const enumCacheKey = `${sourceFile.getFilePath()}:${typeText}`;
    
    // 直接从缓存中获取，如果没有说明之前的类型查找没有找到枚举
    return this.enumInfoCache.get(enumCacheKey) || undefined;
  }

  private analyzeEnumDeclaration(enumDecl: EnumDeclaration): EnumInfo {
    const enumName = enumDecl.getName() || 'UnknownEnum';
    const members: EnumMemberInfo[] = [];
    let valueType: 'string' | 'number' = 'number'; // 默认为数值类型
    let numericValue = 0; // 用于自动递增的数值

    const enumMembers = enumDecl.getMembers();
    
    for (const member of enumMembers) {
      const memberName = member.getName();
      let memberValue: string | number;
      let literalValue: string;
      
      const initializer = member.getInitializer();
      if (initializer) {
        // 有显式初始值
        const initText = initializer.getText().trim();
        
        // 判断是字符串还是数值
        if (initText.startsWith('"') && initText.endsWith('"')) {
          // 字符串枚举
          memberValue = initText.slice(1, -1); // 去掉引号
          literalValue = initText; // 保留引号
          valueType = 'string';
        } else if (initText.startsWith("'") && initText.endsWith("'")) {
          // 字符串枚举（单引号）
          memberValue = initText.slice(1, -1); // 去掉引号
          literalValue = `"${memberValue}"`; // 统一使用双引号
          valueType = 'string';
        } else {
          // 数值枚举
          const numValue = parseInt(initText, 10);
          if (!isNaN(numValue)) {
            memberValue = numValue;
            literalValue = numValue.toString();
            numericValue = numValue + 1; // 更新下一个自动值
          } else {
            // 复杂表达式，暂时当作字符串处理
            memberValue = initText;
            literalValue = `"${initText}"`;
            valueType = 'string';
          }
        }
      } else {
        // 没有显式初始值，使用自动递增的数值
        memberValue = numericValue;
        literalValue = numericValue.toString();
        numericValue++;
      }

      members.push({
        name: memberName,
        value: memberValue,
        literalValue
      });
    }

    return {
      enumName,
      members,
      valueType
    };
  }

  // ============= 自定义类型识别与查找 =============

  /**
   * 查找类型定义的三步策略：
   * 1. 在当前文件中查找类、接口、枚举定义
   * 2. 根据导入语句查找本模块内的类型定义
   * 3. 在oh_modules中查找跨模块的类型定义（TODO:待实现）
   */
  private findTypeDefinition(typeText: string, sourceFile: SourceFile): PropertyKind | null {
    // 1: 在当前文件中查找
    const localTypeKind = this.findLocalTypeDefinition(typeText, sourceFile);
    if (localTypeKind) {
      return localTypeKind;
    }

    // 2: 根据导入语句查找本模块内的类型定义
    const importedTypeKind = this.findImportedTypeDefinition(typeText, sourceFile);
    if (importedTypeKind) {
      return importedTypeKind;
    }

    // 3: 查找oh_modules中的跨模块类型定义
    // TODO: 实现跨模块类型查找逻辑
    // 当导入路径为 @XXX/xxx 这样的第三方模块时，需要在 oh_modules 目录中查找
    // 例如：@hadss/hmrouter -> oh_modules/@hadss/hmrouter/Index.d.ets
    const crossModuleTypeKind = this.findCrossModuleTypeDefinition(typeText, sourceFile);
    if (crossModuleTypeKind) {
      return crossModuleTypeKind;
    }

    return null;
  }

  /**
   * 在当前文件中查找类、接口、枚举定义
   */
  private findLocalTypeDefinition(typeText: string, sourceFile: SourceFile): PropertyKind | null {
    // 查找类定义
    const classes = sourceFile.getClasses();
    for (const classDecl of classes) {
      if (classDecl.getName() === typeText) {
        return PropertyKind.OBJECT; // 类类型归类为对象类型
      }
    }

    // 查找接口定义
    const interfaces = sourceFile.getInterfaces();
    for (const interfaceDecl of interfaces) {
      if (interfaceDecl.getName() === typeText) {
        return PropertyKind.OBJECT; // 接口类型归类为对象类型
      }
    }

    // 查找枚举定义
    const enums = sourceFile.getEnums();
    for (const enumDecl of enums) {
      if (enumDecl.getName() === typeText) {
        // 同时缓存枚举信息以便后续使用
        const enumInfo = this.analyzeEnumDeclaration(enumDecl);
        if (enumInfo) {
          const enumCacheKey = `${sourceFile.getFilePath()}:${typeText}`;
          this.enumInfoCache.set(enumCacheKey, enumInfo);
        }
        return PropertyKind.ENUM; // 枚举类型
      }
    }

    return null;
  }

  /**
   * 根据导入语句查找本模块内的类型定义
   */
  private findImportedTypeDefinition(typeText: string, sourceFile: SourceFile): PropertyKind | null {
    const imports = sourceFile.getImportDeclarations();
    
    for (const importDecl of imports) {
      const namedImports = importDecl.getNamedImports();
      
      // 检查是否在命名导入中找到了目标类型
      for (const namedImport of namedImports) {
        const importName = namedImport.getName();
        if (importName === typeText) {
          // 找到了导入的类型，现在需要解析文件路径
          const moduleSpecifier = importDecl.getModuleSpecifierValue();
          const resolvedPath = this.resolveImportPath(moduleSpecifier, sourceFile);
          
          if (resolvedPath && SerializationPathUtil.exist(resolvedPath)) {
            // 读取目标文件并分析类型定义，同时缓存枚举信息
            return this.analyzeExternalFileWithEnumCache(resolvedPath, typeText, sourceFile);
          }
        }
      }
    }

    return null;
  }

  /**
   * 步骤3: 查找oh_modules中的跨模块类型定义
   * TODO: 实现跨模块类型查找逻辑
   */
  private findCrossModuleTypeDefinition(typeText: string, sourceFile: SourceFile): PropertyKind | null {
    const imports = sourceFile.getImportDeclarations();
    
    for (const importDecl of imports) {
      const namedImports = importDecl.getNamedImports();
      
      // 检查是否在命名导入中找到了目标类型
      for (const namedImport of namedImports) {
        const importName = namedImport.getName();
        if (importName === typeText) {
          const moduleSpecifier = importDecl.getModuleSpecifierValue();
          
          // 检查是否为跨模块导入（以@开头的模块名）
          if (moduleSpecifier.startsWith('@')) {
            // TODO: 实现跨模块类型查找
            // 1. 根据当前文件路径找到模块根目录
            // 2. 构建oh_modules路径：模块根目录/oh_modules/模块名/Index.d.ets
            // 3. 读取并分析Index.d.ets文件中的类型定义
            // 4. 返回对应的PropertyKind
            
            // 示例路径构建逻辑：
            // 当前文件：/project/HMSerializationSample/SampleEntry/src/main/ets/model/Person.ets
            // 模块根目录：/project/HMSerializationSample/SampleEntry/
            // 目标文件：/project/HMSerializationSample/SampleEntry/oh_modules/@hadss/hmrouter/Index.d.ets
            
            Logger.warn(`跨模块类型查找暂未实现: ${moduleSpecifier} -> ${typeText}`);
            return null;
          }
        }
      }
    }

    return null;
  }

  /**
   * 解析导入路径为绝对路径
   */
  private resolveImportPath(moduleSpecifier: string, sourceFile: SourceFile): string | null {
    const currentFilePath = sourceFile.getFilePath();
    const currentDir = path.dirname(currentFilePath);

    // 处理相对路径导入
    if (moduleSpecifier.startsWith('./') || moduleSpecifier.startsWith('../')) {
      const resolvedPath = path.resolve(currentDir, moduleSpecifier);

      // 尝试不同的文件扩展名
      const extensions = ['.ets', '.ts', '.d.ets', '.d.ts'];
      for (const ext of extensions) {
        const fullPath = resolvedPath + ext;
        if (fs.existsSync(fullPath)) {
          return fullPath;
        }
      }

      // 尝试index文件
      for (const ext of extensions) {
        const indexPath = path.join(resolvedPath, 'index' + ext);
        if (fs.existsSync(indexPath)) {
          return indexPath;
        }
      }
    }

    return null;
  }

  /**
   * 分析外部文件中的类型定义，并为枚举类型缓存枚举信息
   * @param filePath 外部文件路径
   * @param typeText 类型名称
   * @param requestingSourceFile 请求的源文件（用于生成正确的缓存键）
   */
  private analyzeExternalFileWithEnumCache(filePath: string, typeText: string, requestingSourceFile: SourceFile): PropertyKind | null {
    // 使用缓存键：文件路径 + 类型名
    const cacheKey = `${filePath}:${typeText}`;
    
    // 检查缓存
    if (this.typeDefinitionCache.has(cacheKey)) {
      return this.typeDefinitionCache.get(cacheKey) || null;
    }

    try {
      // 使用现有Project加载文件，利用其内置缓存机制
      let sourceFile: SourceFile;

      // 检查文件是否已经在Project中加载
      const existingFile = this.project.getSourceFile(filePath);
      if (existingFile) {
        sourceFile = existingFile;
      } else {
        // 如果文件不在Project中，添加它
        sourceFile = this.project.addSourceFileAtPath(filePath);
      }

      // 使用我们现有的本地类型查找方法，因为外部文件对于该文件来说就是"本地"的
      const result = this.findLocalTypeDefinition(typeText, sourceFile);

      // 如果找到枚举类型，需要在请求源文件的上下文中也缓存枚举信息
      if (result === PropertyKind.ENUM) {
        const externalEnumCacheKey = `${sourceFile.getFilePath()}:${typeText}`;
        const requestingEnumCacheKey = `${requestingSourceFile.getFilePath()}:${typeText}`;
        
        // 外部文件的枚举信息应该已经在 findLocalTypeDefinition 中缓存了
        const enumInfo = this.enumInfoCache.get(externalEnumCacheKey);
        if (enumInfo) {
          // 在请求源文件的上下文中也缓存这个枚举信息
          this.enumInfoCache.set(requestingEnumCacheKey, enumInfo);
        }
      }

      // 缓存结果（包括null结果，避免重复查找不存在的类型）
      this.typeDefinitionCache.set(cacheKey, result);

      return result;
    } catch (error) {
      Logger.error(`分析外部文件失败: ${filePath} -> ${typeText}`, error);
      this.typeDefinitionCache.set(cacheKey, null);
      return null;
    }
  }

  // ============= 装饰器分析 =============

  private analyzeDecorators(property: PropertyDeclaration): {
    isRequired: boolean
    isTransient: boolean
    serialName?: string
  } {
    let isRequired = false;
    let isTransient = false;
    let serialName: string | undefined;

    const decorators = property.getDecorators();

    for (const decorator of decorators) {
      const name = decorator.getName();

      switch (name) {
        case DecoratorConstants.REQUIRED:
          isRequired = true;
          break;
        case DecoratorConstants.TRANSIENT:
          isTransient = true;
          break;
        case DecoratorConstants.SERIAL_NAME:
          // 提取@SerialName的参数值
          const args = decorator.getArguments();
          if (args.length > 0) {
            const arg = args[0];
            if (arg.getKind() === SyntaxKind.StringLiteral) {
              serialName = arg.getText().slice(1, -1); // 去掉引号
            }
          }
          break;
      }
    }

    return { isRequired, isTransient, serialName };
  }
}
