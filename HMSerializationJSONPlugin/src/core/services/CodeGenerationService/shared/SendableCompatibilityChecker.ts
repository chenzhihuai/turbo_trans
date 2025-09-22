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

import { PropertyInfo, PropertyKind, CompatibilityResult, ConversionReport, AnalysisResult, GenericStructure, ObjectInfo, ObjectSourceInfo } from '../../../Types';
import { Logger } from '../../../logger/Logger';

/**
 * SendableCompatibilityChecker - Sendable兼容性检查器
 *
 * 职责：
 * 1. 检查属性是否可以转换为Sendable兼容类型
 * 2. 生成类型转换建议
 * 3. 生成兼容性分析报告
 * 4. 记录不兼容属性的警告信息
 */
export class SendableCompatibilityChecker {
  checkProperty(property: PropertyInfo): CompatibilityResult {
    return this.checkPropertyKind(property);
  }

  /**
   * 根据属性类型检查兼容性
   */
  private checkPropertyKind(property: PropertyInfo): CompatibilityResult {
    switch (property.kind) {
      // 基础类型完全兼容
      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
      case PropertyKind.NULL:
      case PropertyKind.UNDEFINED:
        return {
          isCompatible: true,
          warnings: []
        };

      // 集合类型需要转换
      case PropertyKind.ARRAY:
        return this.checkArrayCompatibility(property);

      case PropertyKind.MAP:
        return this.checkMapCompatibility(property);

      case PropertyKind.SET:
        return this.checkSetCompatibility(property);

      // 对象类型需要检查是否有Sendable版本
      case PropertyKind.OBJECT:
        return this.checkObjectCompatibility(property);

      // 联合类型复杂处理
      case PropertyKind.UNION:
        return this.checkUnionCompatibility(property);

      // 枚举类型兼容
      case PropertyKind.ENUM:
        return {
          isCompatible: true,
          warnings: [],
          suggestedType: property.tsTypeText
        };

      // 可选和可空类型递归检查
      case PropertyKind.OPTIONAL:
      case PropertyKind.NULLABLE:
        return this.checkWrappedTypeCompatibility(property);

      // 泛型类型暂时不支持
      case PropertyKind.GENERIC:
        return {
          isCompatible: false,
          warnings: [`属性 ${property.name} 的泛型类型 ${property.tsTypeText} 暂不支持Sendable转换`],
          reason: '泛型类型处理复杂，暂不支持'
        };

      default:
        return {
          isCompatible: false,
          warnings: [`属性 ${property.name} 的类型 ${property.tsTypeText} 不支持Sendable转换`],
          reason: '未知类型'
        };
    }
  }

  /**
   * 检查数组类型兼容性
   */
  private checkArrayCompatibility(property: PropertyInfo): CompatibilityResult {
    if (!property.genericStructure?.nestedStructure) {
      return {
        isCompatible: false,
        warnings: [`数组属性 ${property.name} 缺少元素类型信息`],
        reason: '缺少元素类型'
      };
    }

    // 递归检查元素类型
    const elementCheck = this.checkPropertyKindByStructure(property.genericStructure.nestedStructure);

    return {
      isCompatible: elementCheck.isCompatible,
      warnings: elementCheck.warnings,
      suggestedType: elementCheck.isCompatible
        ? `collections.Array<${this.getSendableTypeByStructure(property.genericStructure.nestedStructure)}>`
        : undefined,
      reason: elementCheck.isCompatible ? undefined : `数组元素类型不兼容: ${elementCheck.reason}`
    };
  }

  /**
   * 检查Map类型兼容性
   */
  private checkMapCompatibility(property: PropertyInfo): CompatibilityResult {
    const genericStructure = property.genericStructure;
    if (!genericStructure?.keyStructure || !genericStructure?.valueStructure) {
      return {
        isCompatible: false,
        warnings: [`Map属性 ${property.name} 缺少键值类型信息`],
        reason: '缺少键值类型'
      };
    }

    // 检查键类型（Map的键必须是基础类型）
    const keyCheck = this.checkBasicTypeOnly(genericStructure.keyStructure);
    const valueCheck = this.checkPropertyKindByStructure(genericStructure.valueStructure);

    const isCompatible = keyCheck.isCompatible && valueCheck.isCompatible;
    const warnings = [...keyCheck.warnings, ...valueCheck.warnings];

    return {
      isCompatible,
      warnings,
      suggestedType: isCompatible
        ? `collections.Map<${this.getSendableTypeByStructure(genericStructure.keyStructure)}, ${this.getSendableTypeByStructure(genericStructure.valueStructure)}>`
        : undefined,
      reason: !isCompatible ? 'Map键值类型不兼容' : undefined
    };
  }

  /**
   * 检查Set类型兼容性
   */
  private checkSetCompatibility(property: PropertyInfo): CompatibilityResult {
    const genericStructure = property.genericStructure;
    if (!genericStructure?.nestedStructure) {
      return {
        isCompatible: false,
        warnings: [`Set属性 ${property.name} 缺少元素类型信息`],
        reason: '缺少元素类型'
      };
    }

    const elementCheck = this.checkPropertyKindByStructure(genericStructure.nestedStructure);

    return {
      isCompatible: elementCheck.isCompatible,
      warnings: elementCheck.warnings,
      suggestedType: elementCheck.isCompatible
        ? `collections.Set<${this.getSendableTypeByStructure(genericStructure.nestedStructure)}>`
        : undefined,
      reason: elementCheck.isCompatible ? undefined : `Set元素类型不兼容: ${elementCheck.reason}`
    };
  }

  /**
   * 检查对象类型兼容性
   */
  private checkObjectCompatibility(property: PropertyInfo): CompatibilityResult {
    const objectInfo = property.genericStructure?.objectInfo;

    if (!objectInfo) {
      return {
        isCompatible: false,
        warnings: [`对象属性 ${property.name} 缺少对象信息`],
        reason: '缺少对象信息'
      };
    }

    // 假设所有自定义对象都可以有对应的Sendable版本
    const sendableClassName = `Sendable${objectInfo.objectName}`;

    return {
      isCompatible: true,
      warnings: [`对象属性 ${property.name} 将转换为 ${sendableClassName}，需要确保该类存在`],
      suggestedType: sendableClassName
    };
  }

  /**
   * 检查联合类型兼容性
   */
  private checkUnionCompatibility(property: PropertyInfo): CompatibilityResult {
    if (!property.unionTypeInfo) {
      return {
        isCompatible: false,
        warnings: [`联合类型属性 ${property.name} 缺少类型信息`],
        reason: '缺少联合类型信息'
      };
    }

    const memberTypes = property.unionTypeInfo.memberTypes;
    const memberKinds = property.unionTypeInfo.memberKinds;
    const warnings: string[] = [];
    const convertedTypes: string[] = [];
    let allCompatible = true;

    // 检查每个联合成员类型
    for (let i = 0; i < memberTypes.length; i++) {
      const memberType = memberTypes[i];
      const memberKind = memberKinds[i];

      // 为联合成员创建GenericStructure
      let memberGenericStructure: GenericStructure | undefined;
      if (memberKind === PropertyKind.OBJECT) {
        // 为对象类型创建GenericStructure
        memberGenericStructure = {
          kind: memberKind,
          originalTypeText: memberType,
          dependencies: [],
          depth: 0,
          objectInfo: {
            objectName: memberType,
            source: {
              type: 'local',
              objectType: 'class' // 假设是类
            }
          }
        };
      }

      // 创建临时PropertyInfo进行兼容性检查
      const tempProperty: PropertyInfo = {
        name: `${property.name}_member_${i}`,
        tsTypeText: memberType,
        kind: memberKind,
        isOptional: false,
        isRequired: false,
        isTransient: false,
        genericStructure: memberGenericStructure
      };

      const memberCheck = this.checkPropertyKind(tempProperty);

      if (memberCheck.isCompatible) {
        const convertedType = this.getSendableTypeFromProperty(tempProperty);
        convertedTypes.push(convertedType);
        warnings.push(...memberCheck.warnings);
      } else {
        allCompatible = false;
        warnings.push(`联合类型成员 ${memberType} 不兼容: ${memberCheck.reason}`);
        // 对于不兼容的成员，仍然添加原类型
        convertedTypes.push(memberType);
      }
    }

    return {
      isCompatible: allCompatible,
      warnings,
      suggestedType: allCompatible ? convertedTypes.join(' | ') : undefined,
      reason: allCompatible ? undefined : '部分联合成员类型不支持Sendable转换'
    };
  }

  /**
   * 检查包装类型（Optional/Nullable）的兼容性
   */
  private checkWrappedTypeCompatibility(property: PropertyInfo): CompatibilityResult {
    const innerStructure = property.genericStructure?.nestedStructure;
    if (!innerStructure) {
      return {
        isCompatible: false,
        warnings: [`包装类型属性 ${property.name} 缺少内部类型信息`],
        reason: '缺少内部类型'
      };
    }

    const innerCheck = this.checkPropertyKindByStructure(innerStructure);

    return {
      isCompatible: innerCheck.isCompatible,
      warnings: innerCheck.warnings,
      suggestedType: innerCheck.suggestedType,
      reason: innerCheck.reason
    };
  }

  /**
   * 检查基础类型（用于Map键检查）
   */
  private checkBasicTypeOnly(structure: any): CompatibilityResult {
    const basicTypes = [PropertyKind.STRING, PropertyKind.NUMBER, PropertyKind.BOOLEAN, PropertyKind.BIGINT];

    if (basicTypes.includes(structure.kind)) {
      return { isCompatible: true, warnings: [] };
    }

    return {
      isCompatible: false,
      warnings: [`Map键类型 ${structure.originalTypeText} 必须是基础类型`],
      reason: 'Map键只支持基础类型'
    };
  }

  /**
   * 根据GenericStructure检查兼容性
   */
  private checkPropertyKindByStructure(structure: any): CompatibilityResult {
    // 为GenericStructure创建临时PropertyInfo进行检查
    const tempProperty: PropertyInfo = {
      name: 'temp',
      tsTypeText: structure.originalTypeText,
      kind: structure.kind,
      isOptional: false,
      isRequired: false,
      isTransient: false,
      genericStructure: structure
    };

    return this.checkPropertyKind(tempProperty);
  }

  /**
   * 获取属性的Sendable类型字符串
   */
  private getSendableType(property: PropertyInfo): string {
    const result = this.checkProperty(property);
    return result.suggestedType || property.tsTypeText;
  }

  /**
   * 根据PropertyInfo直接获取Sendable类型（避免递归调用checkProperty）
   */
  private getSendableTypeFromProperty(property: PropertyInfo): string {
    switch (property.kind) {
      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
      case PropertyKind.NULL:
      case PropertyKind.UNDEFINED:
        return property.tsTypeText;

      case PropertyKind.ARRAY:
        return this.convertArrayTypeFromStructure(property.genericStructure);

      case PropertyKind.MAP:
        return this.convertMapTypeFromStructure(property.genericStructure);

      case PropertyKind.SET:
        return this.convertSetTypeFromStructure(property.genericStructure);

      case PropertyKind.OBJECT:
        return this.convertObjectTypeFromStructure(property.genericStructure);

      case PropertyKind.OPTIONAL:
        return this.convertOptionalTypeFromStructure(property.genericStructure);

      case PropertyKind.NULLABLE:
        return this.convertNullableTypeFromStructure(property.genericStructure);

      case PropertyKind.ENUM:
        return property.tsTypeText;

      default:
        return property.tsTypeText;
    }
  }

  /**
   * 基于GenericStructure转换数组类型
   */
  private convertArrayTypeFromStructure(structure?: GenericStructure): string {
    if (!structure?.nestedStructure) {
      return 'collections.Array<ESObject>';
    }

    const elementType = this.getSendableTypeByStructure(structure.nestedStructure);
    return `collections.Array<${elementType}>`;
  }

  /**
   * 基于GenericStructure转换Map类型
   */
  private convertMapTypeFromStructure(structure?: GenericStructure): string {
    if (!structure?.keyStructure || !structure?.valueStructure) {
      return 'collections.Map<string, ESObject>';
    }

    const keyType = this.getSendableTypeByStructure(structure.keyStructure);
    const valueType = this.getSendableTypeByStructure(structure.valueStructure);
    return `collections.Map<${keyType}, ${valueType}>`;
  }

  /**
   * 基于GenericStructure转换Set类型
   */
  private convertSetTypeFromStructure(structure?: GenericStructure): string {
    if (!structure?.nestedStructure) {
      return 'collections.Set<ESObject>';
    }

    const elementType = this.getSendableTypeByStructure(structure.nestedStructure);
    return `collections.Set<${elementType}>`;
  }

  /**
   * 基于GenericStructure转换对象类型
   */
  private convertObjectTypeFromStructure(structure?: GenericStructure): string {
    if (!structure?.objectInfo) {
      return 'ESObject';
    }

    return `Sendable${structure.objectInfo.objectName}`;
  }

  /**
   * 基于GenericStructure转换Optional类型 (T | undefined)
   */
  private convertOptionalTypeFromStructure(structure?: GenericStructure): string {
    if (!structure?.nestedStructure) {
      return 'ESObject | undefined';
    }

    const innerType = this.getSendableTypeByStructure(structure.nestedStructure);
    return `${innerType} | undefined`;
  }

  /**
   * 基于GenericStructure转换Nullable类型 (T | null)
   */
  private convertNullableTypeFromStructure(structure?: GenericStructure): string {
    if (!structure?.nestedStructure) {
      return 'ESObject | null';
    }

    const innerType = this.getSendableTypeByStructure(structure.nestedStructure);
    return `${innerType} | null`;
  }

  /**
   * 根据GenericStructure获取Sendable类型字符串
   */
  private getSendableTypeByStructure(structure: any): string {
    const tempProperty: PropertyInfo = {
      name: 'temp',
      tsTypeText: structure.originalTypeText,
      kind: structure.kind,
      isOptional: false,
      isRequired: false,
      isTransient: false,
      genericStructure: structure
    };

    const result = this.checkProperty(tempProperty);
    return result.suggestedType || structure.originalTypeText;
  }

  /**
   * 生成类的完整兼容性报告
   */
  generateCompatibilityReport(analysisResult: AnalysisResult): ConversionReport {
    const className = analysisResult.className;
    const properties = analysisResult.properties;

    const compatibleProperties: PropertyInfo[] = [];
    const incompatibleProperties: PropertyInfo[] = [];
    const allWarnings: string[] = [];

    // 检查每个属性（包括@Transient属性）
    for (const property of properties) {
      const result = this.checkProperty(property);

      if (result.isCompatible) {
        compatibleProperties.push(property);
      } else {
        incompatibleProperties.push(property);
      }

      allWarnings.push(...result.warnings);
    }

    const generatedSendableClass = compatibleProperties.length > 0;

    // 记录报告到日志
    Logger.info(`=== ${className} Sendable兼容性分析 ===`);
    Logger.info(`总属性数: ${properties.length}`);
    Logger.info(`兼容属性: ${compatibleProperties.length}`);
    Logger.info(`不兼容属性: ${incompatibleProperties.length}`);
    Logger.info(`是否生成Sendable类: ${generatedSendableClass}`);

    if (allWarnings.length > 0) {
      Logger.warn(`警告信息: \n${allWarnings.join('\n')}`);
    }

    return {
      className,
      totalProperties: properties.length,
      compatibleProperties: compatibleProperties.length,
      incompatibleProperties,
      warnings: allWarnings,
      generatedSendableClass
    };
  }

  /**
   * 检查类是否值得生成Sendable版本
   */
  shouldGenerateSendableClass(analysisResult: AnalysisResult): boolean {
    // 必须显式配置generateSendable
    if (!analysisResult.serializableOptions?.generateSendable) {
      return false;
    }

    const report = this.generateCompatibilityReport(analysisResult);

    // 至少要有一个兼容属性才值得生成
    return report.compatibleProperties > 0;
  }
}