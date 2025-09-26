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

import { TypeNode } from 'ts-morph';
import { PropertyAnalysis, TypeAnalysisResult, TypeStructure, PropertyKind, TypeDependency } from '..';
import { DeepCopyUtil } from './DeepCopyUtil';
import { SyntaxKindTypeAnalyzer } from './SyntaxKindTypeAnalyzer';

export class GenericTypeSubstitutionService {
  /**
   * 构建泛型参数映射表
   * @param parentGenericParams 父类泛型参数定义 ["T", "U"]
   * @param childTypeArguments 子类传入的具体类型 ["string", "number"]
   * @returns 映射表 Map { "T" => "string", "U" => "number" }
   */
  static buildGenericMapping(parentGenericParams: string[], childTypeArguments: TypeNode[]): Map<string, TypeNode> {
    const mapping = new Map<string, TypeNode>();

    const length = Math.min(parentGenericParams.length, childTypeArguments.length);

    for (let i = 0; i < length; i++) {
      mapping.set(parentGenericParams[i], childTypeArguments[i]);
    }

    return mapping;
  }

  /**
   * 对属性类型进行泛型替换
   * @param property 原始属性分析
   * @param genericMapping 泛型参数映射 { "T": "string", "U": "number" }
   * @returns 替换后的属性分析
   */
  static substitutePropertyType(property: PropertyAnalysis, genericMapping: Map<string, TypeNode>): PropertyAnalysis {
    if (genericMapping.size === 0) {
      return property; // 没有泛型替换，直接返回
    }

    // 使用深拷贝避免引用问题
    const newProperty: PropertyAnalysis = DeepCopyUtil.copyPropertyAnalysis(property);

    // 递归替换类型结构中的泛型参数
    newProperty.type = this.substituteTypeAnalysisResult(newProperty.type, genericMapping);

    return newProperty;
  }

  private static substituteTypeAnalysisResult(typeResult: TypeAnalysisResult, mapping: Map<string, TypeNode>): TypeAnalysisResult {
    const newStructure = this.substituteTypeStructure(typeResult.structure, mapping);

    return {
      kind: newStructure.kind,  // 使用替换后结构的 kind
      structure: newStructure,
      dependencies: newStructure.dependencies || []  // 使用替换后结构的依赖
    };
  }

  private static substituteTypeStructure(typeStructure: TypeStructure, mapping: Map<string, TypeNode>): TypeStructure {
    // 1. 处理泛型类型替换（核心逻辑）
    if (typeStructure.kind === PropertyKind.GENERIC) {
      // 对于泛型类型，sourceText 就是泛型参数名（如 "T", "U", "TData"）
      const genericTypeName = typeStructure.sourceText;
      if (mapping.has(genericTypeName)) {
        const substitutedTypeNode = mapping.get(genericTypeName)!;

        return this.constructTypeStructureFromTypeName(substitutedTypeNode);
      }
      // 如果没有找到对应的映射，保持原样
      return typeStructure;
    }

    // 2. 递归处理非泛型类型的子结构
    // 使用深拷贝避免修改原始对象
    const newStructure: TypeStructure = DeepCopyUtil.copyTypeStructure(typeStructure);

    if (newStructure.children) {
      // 递归替换所有子结构中的泛型类型
      if (newStructure.children.element) {
        newStructure.children.element = this.substituteTypeStructure(newStructure.children.element, mapping);
      }

      if (newStructure.children.key) {
        newStructure.children.key = this.substituteTypeStructure(newStructure.children.key, mapping);
      }

      if (newStructure.children.value) {
        newStructure.children.value = this.substituteTypeStructure(newStructure.children.value, mapping);
      }

      if (newStructure.children.members) {
        newStructure.children.members = newStructure.children.members.map(
          member => this.substituteTypeStructure(member, mapping)
        );
      }

      if (newStructure.children.inner) {
        newStructure.children.inner = this.substituteTypeStructure(newStructure.children.inner, mapping);
      }

      if (newStructure.children.args) {
        newStructure.children.args = newStructure.children.args.map(
          arg => this.substituteTypeStructure(arg, mapping)
        );
      }

      // 重新计算依赖信息
      newStructure.dependencies = this.collectDependenciesFromChildren(newStructure.children);
    }

    return newStructure;
  }

  private static constructTypeStructureFromTypeName(typeNode: TypeNode): TypeStructure {
    return SyntaxKindTypeAnalyzer.analyzeType(typeNode, []).structure
  }

  private static collectDependenciesFromChildren(children: any): TypeDependency[] {
    const allDependencies: TypeDependency[] = [];

    if (children.element && children.element.dependencies) {
      allDependencies.push(...children.element.dependencies);
    }
    if (children.key && children.key.dependencies) {
      allDependencies.push(...children.key.dependencies);
    }
    if (children.value && children.value.dependencies) {
      allDependencies.push(...children.value.dependencies);
    }
    if (children.inner && children.inner.dependencies) {
      allDependencies.push(...children.inner.dependencies);
    }
    if (children.members) {
      for (const member of children.members) {
        if (member.dependencies) {
          allDependencies.push(...member.dependencies);
        }
      }
    }
    if (children.args) {
      for (const arg of children.args) {
        if (arg.dependencies) {
          allDependencies.push(...arg.dependencies);
        }
      }
    }

    return allDependencies;
  }
}