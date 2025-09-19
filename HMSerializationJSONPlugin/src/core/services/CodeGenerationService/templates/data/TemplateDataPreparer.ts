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

import { AnalysisResult, PropertyInfo, TemplateContext, ITaskContext } from '../../../..';
import { MetadataAnalyzer } from '../../../CodeAnalysisService';

export class TemplateDataPreparer {
  prepareTemplateContext(result: AnalysisResult, context: ITaskContext): TemplateContext {
    // 准备增强的属性信息
    const enhancedProperties = this.prepareEnhancedProperties(result);

    // 分析构造函数参数和非构造函数属性
    const { ctorParameters, postConstructorAssignments } = this.analyzeConstructorUsage(enhancedProperties, result);

    const genericParameters = result.getGenericParameters();

    return {
      // 类级别信息
      className: result.className,
      isGenericClass: result.isGenericClass(),
      genericParameters: genericParameters,
      genericParametersString: genericParameters.join(', '),
      genericParametersESObjString: genericParameters.map(() => 'ESObject').join(', '),

      // 属性级别信息
      properties: enhancedProperties,
      ctorParameters: ctorParameters,
      postConstructorAssignments: postConstructorAssignments,

      // 生成配置
      serialNameConstant: this.generateSerialNameConstantName(result),
      packageInfo: {
        packageName: context.getPackageName(),
        relativePath: context.calculateSourceRootToModuleRoot(result.sourceFilePathAbs)
      }
    };
  }

  private prepareEnhancedProperties(result: AnalysisResult): PropertyInfo[] {
    // 构建泛型上下文（如果是泛型类）
    const genericContext = result.isGenericClass() 
      ? this.buildGenericContext(result) 
      : undefined;

    return result.properties
      .filter(prop => !prop.isTransient) // 排除@Transient属性
      .map(prop => this.enhancePropertyInfo(prop, genericContext));
  }

  private enhancePropertyInfo(property: any, genericContext?: Map<string, string>): PropertyInfo {
    // 使用MetadataAnalyzer生成完整的属性元数据
    const generationMetadata = MetadataAnalyzer.generatePropertyMetadata(property, genericContext);
    
    return {
      ...property,
      generationMetadata: generationMetadata
    };
  }

  private buildGenericContext(result: AnalysisResult): Map<string, string> | undefined {
    if (!result.isGenericClass()) {
      return undefined;
    }

    const genericParameters = result.getGenericParameters();
    const genericContext = new Map<string, string>();

    // 对于工厂模式的泛型类，我们不需要具体的类型映射
    // 而是保持泛型参数原样，在实例化时由调用方提供具体类型
    genericParameters.forEach(param => {
      genericContext.set(param, param); // T -> T, U -> U
    });

    return genericContext;
  }

  private analyzeConstructorUsage(properties: PropertyInfo[], result: AnalysisResult): {
    ctorParameters: PropertyInfo[];
    postConstructorAssignments: PropertyInfo[];
  } {
    const ctorParameters: PropertyInfo[] = [];
    const postConstructorAssignments: PropertyInfo[] = [];

    // 构造函数参数名集合，用于快速查找
    const constructorParamNames = new Set<string>();
    if (result.constructorParams) {
      result.constructorParams.forEach(param => {
        constructorParamNames.add(param.name);
      });
    }

    // 按照构造函数参数的顺序添加对应的PropertyInfo
    if (result.constructorParams) {
      result.constructorParams.forEach(param => {
        const property = properties.find(p => p.name === param.name);
        if (property) {
          ctorParameters.push(property);
        }
      });
    }

    // 添加不在构造函数中的属性到后续赋值
    properties.forEach(property => {
      if (!constructorParamNames.has(property.name)) {
        postConstructorAssignments.push(property);
      }
    });

    return { ctorParameters, postConstructorAssignments };
  }


  private generateSerialNameConstantName(result: AnalysisResult): string {
    return `${result.className}_SERIAL_NAME`;
  }
}