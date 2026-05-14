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
import { PropertyAnalysis, TypeStructure } from '..';
import { DeepCopyUtil } from './DeepCopyUtil';
import { Logger } from '../logger/Logger';
import { TypeHandlerRegistry } from '../handlers/TypeHandlerRegistry';

export class GenericTypeSubstitutionUtil {
  /**
   * 构建父类的泛型参数映射表
   * @param leafClassGenericParams 叶子节点类的泛型参数数组
   * @param parentClassGenericParams 父类的泛型形参定义, 如 ['K', 'V']
   * @param parentClassTypeArguments 子类继承父类时, 传入的父类泛型实参, 如 ['string', 'T']
   * @param childClassGenericParamMapping 子类自己的泛型参数映射表, 如 { 'T' => 'number', 'U' => 'object' }
   * @returns 映射表, 如 { K => 'string', 'V' => 'number' }
   */
  public static buildParentClassGenericParamMapping(
    leafClassGenericParams: readonly string[],
    parentClassGenericParams: readonly string[],
    parentClassTypeArguments: readonly TypeNode[],
    childClassGenericParamMapping: ReadonlyMap<string, TypeStructure>
  ): Map<string, TypeStructure> {
    const mapping = new Map<string, TypeStructure>();
    const length = Math.min(parentClassGenericParams.length, parentClassTypeArguments.length);
    Logger.debug(`[GenericMapping] Building mapping with ${length} parameters.`);
    for (let i = 0; i < length; i++) {
      const parentGenericParam = parentClassGenericParams[i];
      const replacementNode = parentClassTypeArguments[i];
      const replacementStructureFromChild = childClassGenericParamMapping.get(replacementNode.getText());
      if (replacementStructureFromChild) {
        Logger.debug(
          `[GenericMapping] Descendant classes mapped ${parentGenericParam} generic parameter to ` +
          `${replacementStructureFromChild.sourceText}, use it directly.`,
        );
        mapping.set(parentGenericParam, replacementStructureFromChild);
        continue;
      }
      const replacement = this.parseTypeArgumentStructure(replacementNode, leafClassGenericParams);
      Logger.debug(`[GenericMapping] ${parentGenericParam} generic parameter to ${replacement.sourceText}`);
      mapping.set(parentGenericParam, replacement);
    }
    return mapping;
  }

  private static parseTypeArgumentStructure(
    typeNode: TypeNode,
    classGenericParams: readonly string[]
  ): TypeStructure {
    return TypeHandlerRegistry.getInstance().parseType(typeNode, {
      withParam: undefined,
      genericParams: classGenericParams, // ✅ 传递当前正在分析的类的泛型参数数组
      propertyHasQuestionToken: false,
      isSerializableWithLenientMode: false
    });
  }

  /**
   * 对属性类型进行泛型替换
   * @param property 原始属性分析
   * @param mapping 泛型参数映射
   * @returns 替换后的属性分析
   */
  public static substitutePropertyType(
    property: PropertyAnalysis,
    mapping: ReadonlyMap<string, TypeStructure>,
  ): PropertyAnalysis {
    if (mapping.size === 0) {
      return property; // 没有泛型替换，直接返回
    }
    // 使用深拷贝避免引用问题
    const newProperty: PropertyAnalysis = DeepCopyUtil.copyPropertyAnalysis(property);
    // 递归替换类型结构中的泛型参数
    newProperty.type = newProperty.type.substituteGenericParameters(mapping);
    return newProperty;
  }

}