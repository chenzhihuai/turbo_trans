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

import { ClassDeclaration, SourceFile, Project } from 'ts-morph';
import { InheritanceInfo, PropertyInfo, Logger } from '../../..';
import { TypeResolutionService } from '../services/TypeResolutionService';
import { TypeAnalyzer } from './TypeAnalyzer';
import { GenericAnalyzer } from './GenericAnalyzer';
import { TypeDetectionUtils } from '../../../utils/TypeDetectionUtils';

/**
 * InheritanceAnalyzer - 继承分析器
 *
 * 负责分析类的继承关系，包括：
 * - 继承链分析和构建
 * - 父类属性收集和合并
 * - 泛型参数在继承中的类型解析
 * - 跨文件继承关系查找
 */
export class InheritanceAnalyzer {
  private project: Project;
  private typeAnalyzer: TypeAnalyzer;
  private typeResolutionService: TypeResolutionService;

  constructor(project: Project, typeAnalyzer: TypeAnalyzer, typeResolutionService?: TypeResolutionService) {
    this.project = project;
    this.typeAnalyzer = typeAnalyzer;
    this.typeResolutionService = typeResolutionService || new TypeResolutionService(project);
  }

  analyzeInheritanceInfo(cls: ClassDeclaration): InheritanceInfo {
    const baseClass = cls.getExtends();

    if (!baseClass) {
      return {
        isInherited: false
      };
    }

    const baseClassFullText = baseClass.getText(); // 可能包含泛型参数，如 "ChildWithAdditionalGenericParameter<Person>"
    
    // 提取不带泛型参数的基类名称
    const baseClassName = this.extractBaseClassName(baseClassFullText);
    const currentSourceFile = cls.getSourceFile();

    // 使用统一服务查找父类文件路径
    const baseClassSourceFile = this.typeResolutionService.findClassFilePath(baseClassName, currentSourceFile) || undefined;

    return {
      baseClassName,
      baseClassSourceFile,
      isInherited: true,
      inheritanceChain: [baseClassName]
    };
  }

  analyzeAndMergeParentProperties(inheritanceInfo: InheritanceInfo, originalClass: ClassDeclaration): PropertyInfo[] {
    if (!inheritanceInfo.isInherited || !inheritanceInfo.baseClassName || !inheritanceInfo.baseClassSourceFile) {
      return [];
    }

    const allParentProperties: PropertyInfo[] = [];
    
    // 递归收集整个继承链的属性，传递当前类用于泛型解析
    this.collectParentPropertiesRecursively(
      inheritanceInfo.baseClassName,
      inheritanceInfo.baseClassSourceFile,
      allParentProperties,
      originalClass // 传递当前类用于泛型解析
    );
    
    if (allParentProperties.length > 0) {
      Logger.debug(`收集到 ${allParentProperties.length} 个继承链属性: ${allParentProperties.map(p => p.name).join(', ')}`);
    }

    return allParentProperties;
  }

  /**
   * 从泛型类型文本中提取基础类名
   * @example
   * "ChildWithAdditionalGenericParameter<Person>" => "ChildWithAdditionalGenericParameter"
   */
  private extractBaseClassName(baseClassText: string): string {
    const genericStart = baseClassText.indexOf('<');
    if (genericStart !== -1) {
      return baseClassText.substring(0, genericStart);
    }
    return baseClassText;
  }

  /**
   * 递归收集继承链中的所有父类属性
   * @param baseClassName 父类名称
   * @param baseClassSourceFile 父类文件路径
   * @param collectedProperties 收集到的属性数组（按继承顺序）
   * @param childClass 子类声明（用于泛型参数解析）
   */
  private collectParentPropertiesRecursively(
    baseClassName: string,
    baseClassSourceFile: string, 
    collectedProperties: PropertyInfo[],
    childClass?: ClassDeclaration
  ): void {
    if (!baseClassName || !baseClassSourceFile) {
      return;
    }

    try {
      // 加载父类文件
      let parentSourceFile: SourceFile;
      const existingFile = this.project.getSourceFile(baseClassSourceFile);
      if (existingFile) {
        parentSourceFile = existingFile;
      } else {
        parentSourceFile = this.project.addSourceFileAtPath(baseClassSourceFile);
      }

      // 找到父类声明
      const parentClasses = parentSourceFile.getClasses();
      const parentClass = parentClasses.find(cls => cls.getName() === baseClassName);
      
      if (!parentClass) {
        Logger.warn(`未找到父类 ${baseClassName} 在文件 ${baseClassSourceFile}`);
        return;
      }

      // 首先检查这个父类是否还有父类，如果有则先递归处理
      const grandParentInheritanceInfo = this.analyzeInheritanceInfo(parentClass);
      if (grandParentInheritanceInfo.isInherited && 
          grandParentInheritanceInfo.baseClassName && 
          grandParentInheritanceInfo.baseClassSourceFile) {
        
        // 递归处理更高层的父类
        this.collectParentPropertiesRecursively(
          grandParentInheritanceInfo.baseClassName,
          grandParentInheritanceInfo.baseClassSourceFile,
          collectedProperties,
          parentClass
        );
      }

      // 然后分析当前父类的属性
      let parentProperties = this.typeAnalyzer.analyzeClassProperties(parentClass);
      
      // 如果父类是泛型类且有子类提供具体类型参数，需要进行类型替换
      if (childClass && this.isGenericClass(parentClass)) {
        parentProperties = this.resolveGenericPropertiesForChild(parentClass, childClass, parentProperties);
      }
      
      if (parentProperties.length > 0) {
        Logger.debug(`在 ${baseClassName} 中找到 ${parentProperties.length} 个属性: ${parentProperties.map(p => p.name).join(', ')}`);
        
        // 将当前父类的属性添加到收集列表中
        collectedProperties.push(...parentProperties);
      }
    } catch (error) {
      Logger.error(`递归分析父类属性失败: ${baseClassName} in ${baseClassSourceFile}`, error);
    }
  }

  private isGenericClass(cls: ClassDeclaration): boolean {
    return cls.getTypeParameters().length > 0;
  }

  /**
   * 为子类解析父类的泛型属性类型
   * 例如: ChildWithAdditionalGenericParameter<T> 的属性 childProperty: T
   * 在 GrandchildThatRemovedGenericParameter extends ChildWithAdditionalGenericParameter<Person> 中
   * 应该解析为 childProperty: Person
   */
  private resolveGenericPropertiesForChild(
    parentClass: ClassDeclaration, 
    childClass: ClassDeclaration, 
    parentProperties: PropertyInfo[]
  ): PropertyInfo[] {
    try {
      // 获取父类的泛型参数列表
      const parentTypeParams = parentClass.getTypeParameters().map(tp => tp.getName());
      
      if (parentTypeParams.length === 0) {
        return parentProperties; // 父类不是泛型类，直接返回
      }

      // 获取子类继承时提供的具体类型参数
      const extendsClause = childClass.getExtends();
      if (!extendsClause) {
        return parentProperties;
      }

      const extendsText = extendsClause.getText();

      // 直接解析继承语句中的泛型参数
      const genericArguments = this.extractGenericArgumentsFromExtendsClause(extendsText);
      
      if (genericArguments.length !== parentTypeParams.length) {
        Logger.warn(`泛型参数数量不匹配: ${parentTypeParams.length} vs ${genericArguments.length}`);
        return parentProperties;
      }

      // 创建类型参数映射
      const typeParamMap = new Map<string, string>();
      for (let i = 0; i < parentTypeParams.length; i++) {
        typeParamMap.set(parentTypeParams[i], genericArguments[i]);
      }

      // 替换属性类型中的泛型参数
      return parentProperties.map(property => {
        const resolvedProperty = { ...property };
        
        // 替换类型文本中的泛型参数
        let resolvedTypeText = property.tsTypeText;
        for (const [genericParam, concreteType] of typeParamMap) {
          resolvedTypeText = resolvedTypeText.replace(new RegExp(`\\b${genericParam}\\b`, 'g'), concreteType);
        }
        
        if (resolvedTypeText !== property.tsTypeText) {
          resolvedProperty.tsTypeText = resolvedTypeText;
          // 重新分析属性类型
          resolvedProperty.kind = this.typeAnalyzer.analyzeTypeFromText(resolvedTypeText, childClass.getSourceFile());

          // 重新生成 genericStructure，传入子类的泛型参数上下文
          const childTypeParams = childClass.getTypeParameters().map(tp => tp.getName());
          resolvedProperty.genericStructure = GenericAnalyzer.analyzeGenericStructure(
            resolvedTypeText,
            childClass.getSourceFile(),
            childTypeParams
          );

          Logger.debug(`泛型类型替换: ${property.name}: ${property.tsTypeText} -> ${resolvedTypeText}`);
        }
        
        return resolvedProperty;
      });

    } catch (error) {
      Logger.error(`解析泛型属性类型失败`, error);
      return parentProperties;
    }
  }

  /**
   * 从继承语句中提取泛型参数
   * 例如：ChildWithAdditionalGenericParameter<Person> -> [Person]
   */
  private extractGenericArgumentsFromExtendsClause(extendsText: string): string[] {
    // 匹配 ClassName<Arg1, Arg2, ...> 格式
    const match = extendsText.match(/^([^<]+)<(.+)>$/);
    if (!match) {
      return []; // 没有泛型参数
    }

    const argsText = match[2];
    return  TypeDetectionUtils.splitGenericArguments(argsText);
  }
}