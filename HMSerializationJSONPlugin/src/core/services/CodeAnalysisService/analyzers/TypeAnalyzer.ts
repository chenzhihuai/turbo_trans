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

import { ClassDeclaration, PropertyDeclaration, SyntaxKind, SourceFile, Project } from 'ts-morph';
import { PropertyInfo, ConstructorParam, PropertyKind } from '../../..';
import { DecoratorConstants } from '../../../constants';
import { TypeResolutionService } from '../services/TypeResolutionService';
import { GenericAnalyzer } from './GenericAnalyzer';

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
  private readonly typeResolutionService: TypeResolutionService;
  private genericParameters: string[] = [];

  constructor(project: Project) {
    this.typeResolutionService = new TypeResolutionService(project);
    // 初始化GenericAnalyzer
    GenericAnalyzer.initialize(this.typeResolutionService);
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
   * 分析类型文本并返回PropertyKind
   * @param typeText 类型文本
   * @param sourceFile 源文件（用于自定义类型解析）
   */
  analyzeTypeFromText(typeText: string, sourceFile?: SourceFile): PropertyKind {
    // 泛型类型参数识别
    if (this.isGenericTypeParameter(typeText)) {
      return PropertyKind.GENERIC;
    }

    // 使用GenericAnalyzer进行完整类型分析，传递泛型参数上下文
    const structure = GenericAnalyzer.analyzeGenericStructure(typeText, sourceFile, this.genericParameters);
    return structure.kind;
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

  private analyzeProperty(property: PropertyDeclaration): PropertyInfo | null {
    const name = property.getName();
    const typeText = property.getTypeNodeOrThrow().getText();
    const sourceFile = property.getSourceFile();

    // 一次调用获得完整类型分析结果，传递泛型参数上下文
    const genericStructure = GenericAnalyzer.analyzeGenericStructure(typeText, sourceFile, this.genericParameters);

    // 分析装饰器
    const decorators = this.analyzeDecorators(property);

    // 分析默认值
    const hasDefaultValue = property.hasInitializer();
    const defaultValue = hasDefaultValue ? property.getInitializerOrThrow().getText() : undefined;

    return {
      name,
      tsTypeText: typeText,
      kind: genericStructure.kind,
      genericStructure: genericStructure,
      enumInfo: genericStructure.enumInfo,
      unionTypeInfo: genericStructure.unionTypeInfo,
      isOptional: property.hasQuestionToken(),
      serialName: decorators.serialName,
      isRequired: decorators.isRequired,
      isTransient: decorators.isTransient,
      defaultValue,
      hasDefaultValue
    };
  }

  private isGenericTypeParameter(typeText: string): boolean {
    // 基于实际的泛型参数列表进行准确匹配
    return this.genericParameters.includes(typeText);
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