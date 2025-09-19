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

import { SourceFile, EnumDeclaration, SyntaxKind } from 'ts-morph';
import { GenericStructure, PropertyKind, UnionTypeInfo, EnumInfo, EnumSourceInfo, EnumMemberInfo, ObjectInfo, ObjectSourceInfo } from '../../..';
import { TypeDetectionUtils } from '../../../utils/TypeDetectionUtils';
import { TypeResolutionService } from '../services/TypeResolutionService';
import {SerializerRegistry} from '../../../utils/SerializerRegistry';

export class GenericAnalyzer {
  private static typeResolutionService: TypeResolutionService;
  private static enumInfoCache = new Map<string, EnumInfo | null>();

  static initialize(typeResolutionService: TypeResolutionService): void {
    this.typeResolutionService = typeResolutionService;
  }

  /**
   * 带SourceFile上下文的完整类型分析（推荐使用）
   * 支持枚举类型解析、自定义类型识别、字面量类型错误检测
   *
   * @param typeText 类型文本，如 "Array<Map<string, User>>"
   * @param sourceFile 源文件上下文，用于枚举和自定义类型解析
   * @param genericParameters 当前类的泛型参数列表，用于准确识别泛型类型
   * @returns 完整的泛型结构分析结果
   * @example
   * - Array<User> → {type: 'array', elementType: 'User', dependencies: ['User']}
   * - Map<string, User> → {type: 'map', keyType: 'string', valueType: 'User'}
   * - Array<Map<string, User>> → 完整递归结构
   * - Set<Array<Person>> → 多层嵌套结构
   * - T (在class<T>中) → {type: 'generic', dependencies: ['T']}
   */
  static analyzeGenericStructure(typeText: string, sourceFile?: SourceFile, genericParameters?: string[]): GenericStructure {
    const cleanType = typeText.trim();

    // 基础结构模板
    const baseStructure: GenericStructure = {
      kind: PropertyKind.OBJECT,
      dependencies: [],
      depth: 0,
      originalTypeText: typeText
    };

    // 1. 数组类型分析（优先级最高的结构化类型）
    if (TypeDetectionUtils.isArrayType(cleanType)) {
      return this.parseArrayStructure(cleanType, baseStructure, sourceFile, genericParameters);
    }

    // 2. Set类型分析
    if (TypeDetectionUtils.isSetType(cleanType)) {
      return this.parseSetStructure(cleanType, baseStructure, sourceFile, genericParameters);
    }

    // 3. Map类型分析
    if (TypeDetectionUtils.isMapType(cleanType)) {
      return this.parseMapStructure(cleanType, baseStructure, sourceFile, genericParameters);
    }

    // 4. 联合类型分析（最后检测，避免误判泛型内部的|）
    if (TypeDetectionUtils.isUnionType(cleanType)) {
      return this.parseUnionStructure(cleanType, baseStructure, sourceFile, genericParameters);
    }

    // 5. 基础类型或自定义类型（含枚举处理）
    return this.parsePrimitiveOrObjectStructure(cleanType, baseStructure, sourceFile, genericParameters);
  }

  /**
   * 递归提取所有类型依赖，将复杂嵌套结构扁平化为依赖列表
   * 与 SerializerRegistry.analyzeNestedSerializersInTypeText() 的区别：
   * - 本方法关注纯类型依赖（用于导入管理、依赖图构建）
   * - SerializerRegistry 关注序列化器依赖（用于实例化）
   * @example
   * extractAllDependencies("Array<Map<string, User>>")
   * // → ["string", "User"] (纯类型)
   * SerializerRegistry.analyzeNestedSerializersInTypeText("Array<Map<string, User>>")
   * // → ["ArraySerializer", "MapSerializer", "StringSerializer"] (序列化器)
   * @param typeText 类型文本
   * @returns 扁平化的类型依赖数组
   */
  static extractAllDependencies(typeText: string): string[] {
    const structure = this.analyzeGenericStructure(typeText);
    const dependencies = new Set<string>();

    const collectDependencies = (struct: GenericStructure) => {
      struct.dependencies.forEach(dep => dependencies.add(dep));

      if (struct.nestedStructure) {
        collectDependencies(struct.nestedStructure);
      }
    };

    collectDependencies(structure);
    return Array.from(dependencies);
  }

  private static parseUnionStructure(typeText: string, baseStructure: GenericStructure, sourceFile?: SourceFile, genericParameters?: string[]): GenericStructure {
    const memberTypes = typeText.split('|').map(type => type.trim());

    // 检查是否为 Optional 或 Nullable 模式（只有两个类型且其中一个是 null 或 undefined）
    if (memberTypes.length === 2) {
      const hasUndefined = memberTypes.includes('undefined');
      const hasNull = memberTypes.includes('null');

      if (hasUndefined || hasNull) {
        const nonNullUndefinedType = memberTypes.find(type => type !== 'undefined' && type !== 'null');
        if (nonNullUndefinedType) {
          // 分析内部类型结构
          const innerStructure = this.analyzeGenericStructure(nonNullUndefinedType, sourceFile, genericParameters);

          return {
            ...baseStructure,
            kind: hasUndefined ? PropertyKind.OPTIONAL : PropertyKind.NULLABLE,
            nestedStructure: innerStructure,
            dependencies: innerStructure.dependencies,
            depth: innerStructure.depth + 1,
            originalTypeText: typeText
          };
        }
      }
    }

    // 否则继续处理为普通联合类型
    const memberKinds: PropertyKind[] = [];
    const allDependencies: string[] = [];

    // 检测是否有字面量类型（不支持）
    for (const memberType of memberTypes) {
      if (TypeDetectionUtils.isLiteralType(memberType)) {
        this.throwLiteralTypeError(typeText, '字面量联合类型');
      }
    }

    // 分析每个联合成员
    for (const memberType of memberTypes) {
      const memberStructure = this.analyzeGenericStructure(memberType, sourceFile, genericParameters);
      memberKinds.push(memberStructure.kind);
      allDependencies.push(...memberStructure.dependencies);
    }

    const unionTypeInfo: UnionTypeInfo = {
      memberTypes,
      memberKinds,
      hasLiteralTypes: false // 已经在上面检测并抛出错误了
    };

    return {
      ...baseStructure,
      kind: PropertyKind.UNION,
      dependencies: [...new Set(allDependencies)], // 去重
      depth: 0,
      unionTypeInfo
    };
  }

  private static parseArrayStructure(typeText: string, baseStructure: GenericStructure, sourceFile?: SourceFile, genericParameters?: string[]): GenericStructure {
    const elementType = TypeDetectionUtils.extractArrayElementType(typeText);
    const elementStructure = this.analyzeGenericStructure(elementType, sourceFile, genericParameters);

    return {
      ...baseStructure,
      kind: PropertyKind.ARRAY,
      elementType: elementType,
      dependencies: elementStructure.dependencies,
      depth: 1 + elementStructure.depth,
      nestedStructure: elementStructure,
    };
  }

  private static parseSetStructure(typeText: string, baseStructure: GenericStructure, sourceFile?: SourceFile, genericParameters?: string[]): GenericStructure {
    const elementType = TypeDetectionUtils.extractSetElementType(typeText);
    const elementStructure = this.analyzeGenericStructure(elementType, sourceFile, genericParameters);

    return {
      ...baseStructure,
      kind: PropertyKind.SET,
      elementType: elementType,
      dependencies: elementStructure.dependencies,
      depth: 1 + elementStructure.depth,
      nestedStructure: elementStructure,
    };
  }

  private static parseMapStructure(typeText: string, baseStructure: GenericStructure, sourceFile?: SourceFile, genericParameters?: string[]): GenericStructure {
    const { keyType, valueType } = TypeDetectionUtils.extractMapTypes(typeText);
    const keyStructure = this.analyzeGenericStructure(keyType, sourceFile, genericParameters);
    const valueStructure = this.analyzeGenericStructure(valueType, sourceFile, genericParameters);

    const allDependencies = [...keyStructure.dependencies, ...valueStructure.dependencies];
    const maxNestedDepth = Math.max(keyStructure.depth, valueStructure.depth);

    return {
      ...baseStructure,
      kind: PropertyKind.MAP,
      keyType: keyType,
      valueType: valueType,
      dependencies: allDependencies,
      depth: 1 + maxNestedDepth,
      nestedStructure: maxNestedDepth > 0 ? (keyStructure.depth >= valueStructure.depth ? keyStructure : valueStructure) : undefined,
      keyStructure: keyStructure,
      valueStructure: valueStructure,
    };
  }

  private static parsePrimitiveOrObjectStructure(typeText: string, baseStructure: GenericStructure, sourceFile?: SourceFile, genericParameters?: string[]): GenericStructure {
    // 检查具体的基础类型
    const lowerType = typeText.toLowerCase();
    let isPrimitive: boolean = false;
    let kind: PropertyKind;

    if(TypeDetectionUtils.isPrimitiveType(lowerType)) {
      kind = SerializerRegistry.getKindForTypeText(lowerType)
      isPrimitive = true;
    } else if (genericParameters && genericParameters.includes(typeText)) {
      // 基于当前类的泛型参数上下文进行准确检测
      kind = PropertyKind.GENERIC;
      isPrimitive = false;
    } else {
      if (sourceFile && this.typeResolutionService) {
        const customTypeKind = this.typeResolutionService.findPropertyKind(typeText, sourceFile);
        if (customTypeKind) {
          kind = customTypeKind;

          // 如果是枚举类型，需要分析枚举信息
          if (customTypeKind === PropertyKind.ENUM) {
            const enumResult = this.typeResolutionService.findEnumWithSourceFile(typeText, sourceFile);
            if (enumResult) {
              const enumDecl = enumResult.sourceFile.getEnums().find(e => e.getName() === typeText)!;
              const isLocal = enumResult.filePath === sourceFile.getFilePath();
              const enumSourceInfo: EnumSourceInfo = {
                type: isLocal ? 'local' : 'imported',
                filePath: isLocal ? undefined : enumResult.filePath,
                importStatement: isLocal ? undefined : this.findImportStatement(typeText, sourceFile)
              };

              const enumInfo = this.analyzeEnumDeclaration(enumDecl, enumSourceInfo);
              const enumCacheKey = `${sourceFile.getFilePath()}:${typeText}`;
              this.enumInfoCache.set(enumCacheKey, enumInfo);

              return {
                ...baseStructure,
                kind,
                dependencies: [enumInfo.enumName],
                depth: 0,
                enumInfo
              };
            }
          }
        } else {
          kind = PropertyKind.OBJECT;
        }
      } else {
        kind = PropertyKind.OBJECT;
      }

      // 如果是对象类型，分析对象来源信息
      if (kind === PropertyKind.OBJECT && sourceFile && this.typeResolutionService) {
        // 提取基础类型名称（去掉泛型参数）
        const baseTypeName = this.extractBaseTypeName(typeText);
        const objectResult = this.typeResolutionService.findObjectWithSourceFile(baseTypeName, sourceFile);
        if (objectResult) {
          const isLocal = objectResult.filePath === sourceFile.getFilePath();
          const objectSourceInfo: ObjectSourceInfo = {
            type: isLocal ? 'local' : 'imported',
            filePath: isLocal ? undefined : objectResult.filePath,
            importStatement: isLocal ? undefined : this.findImportStatement(baseTypeName, sourceFile),
            objectType: objectResult.result.objectType
          };

          const objectInfo: ObjectInfo = {
            objectName: baseTypeName, // 使用基础类型名称
            source: objectSourceInfo
          };

          return {
            ...baseStructure,
            kind,
            dependencies: isPrimitive ? [] : [baseTypeName], // 使用基础类型名称
            depth: 0,
            objectInfo
          };
        }
      }
    }

    return {
      ...baseStructure,
      kind,
      dependencies: isPrimitive ? [] : [typeText],
      depth: 0
    };
  }

  private static throwLiteralTypeError(typeText: string, context?: string): never {
    throw new Error(
      `不支持${context || ''}字面量类型: ${typeText}
HMSerialization框架限制：无法处理字面量类型
解决方案：
  1. 将类型改为基础类型 (string | number | boolean)
  2. 使用 enum 定义枚举类型
  3. 在运行时进行值的范围校验`
    );
  }

  private static analyzeEnumDeclaration(enumDecl: EnumDeclaration, sourceInfo: EnumSourceInfo): EnumInfo {
    const enumName = enumDecl.getName();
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
        if (initText.startsWith('\"') && initText.endsWith('\"')) {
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

    return { enumName, members, valueType, source: sourceInfo };
  }

  private static findImportStatement(typeName: string, sourceFile: SourceFile): string | undefined {
    const imports = sourceFile.getImportDeclarations();

    for (const importDecl of imports) {
      // 检查具名导入
      const importClause = importDecl.getImportClause();
      if (importClause) {
        const namedBindings = importClause.getNamedBindings();
        if (namedBindings) {
          const namedImports = namedBindings.asKindOrThrow(SyntaxKind.NamedImports);
          const elements = namedImports.getElements();

          for (const element of elements) {
            if (element.getName() === typeName) {
              return importDecl.getText();
            }
          }
        }
      }
    }

    return undefined;
  }

  /**
   * 从类型字符串中提取基础类型名称（去掉泛型参数）
   * 例如：ChildWithAdditionalGenericParameter<Person> -> ChildWithAdditionalGenericParameter
   */
  private static extractBaseTypeName(typeText: string): string {
    const genericStart = typeText.indexOf('<');
    if (genericStart > 0) {
      return typeText.substring(0, genericStart);
    }
    return typeText;
  }
}