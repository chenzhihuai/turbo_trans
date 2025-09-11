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

import { SourceFile, ClassDeclaration } from 'ts-morph';
import { AnalysisResult, PropertyInfo } from '../../..';
import { ICodeGenerator } from '../types/GeneratorTypes';
import { PropertyKind } from '../types/AnalysisTypes';

/**
 * TODO: Sandable类暂未实现
 * SendableClassGenerator - Sendable类生成器
 *
 * 职责：
 * 1. 生成跨线程安全的Sendable版本类
 * 2. 过滤出Sendable兼容属性
 * 3. 生成toOriginal转换方法
 * 4. 提供数据完整性分析
 */
export class SendableClassGenerator implements ICodeGenerator {
  /**
   * 判断是否能处理指定的分析结果
   * 检查是否需要生成Sendable类
   */
  canHandle(result: AnalysisResult): boolean {
    // 检查是否配置了generateSendable选项
    const shouldGenerate = result.serializableOptions?.generateSendable === true;

    // 检查是否有Sendable兼容的属性
    const hasCompatibleProps = this.hasSendableProperties(result);

    return shouldGenerate && hasCompatibleProps;
  }

  /**
   * 生成Sendable类代码到源文件
   */
  generate(sourceFile: SourceFile, result: AnalysisResult): void {
    // 生成Sendable类
    const sendableClass = this.generateSendableClass(sourceFile, result);

    // 添加@Sendable装饰器
    this.addSendableDecorator(sendableClass, result);

    // 实现ISendable接口
    this.addISendableInterface(sendableClass, result);

    // 生成Sendable属性
    this.generateSendableProperties(sendableClass, result);

    // 生成构造函数
    this.generateSendableConstructor(sendableClass, result);

    // 生成toOriginal方法
    this.generateToOriginalMethod(sendableClass, result);

    // 验证生成的类
    if (!this.validateSendableClass(sendableClass, result)) {
      console.warn(`Sendable类 ${this.getSendableClassName(result)} 验证失败`);
    }
  }

  // ============= 核心生成方法 =============

  private generateSendableClass(sourceFile: SourceFile, result: AnalysisResult): ClassDeclaration {
    const sendableClassName = this.getSendableClassName(result);

    // 创建Sendable类
    const sendableClass = sourceFile.addClass({
      name: sendableClassName,
      isExported: true
    });

    // 添加类注释
    sendableClass.addJsDoc({
      description: `Sendable版本的${result.className}类\n支持跨线程传输，属性为只读\n自动生成，请勿手动修改`
    });

    return sendableClass;
  }

  private addSendableDecorator(classDecl: ClassDeclaration, result: AnalysisResult): void {
    // 添加@Sendable装饰器
    classDecl.addDecorator({
      name: 'Sendable'
    });
  }

  private addISendableInterface(classDecl: ClassDeclaration, result: AnalysisResult): void {
    // 实现lang.ISendable接口
    classDecl.addImplements('lang.ISendable');
  }

  private generateSendableProperties(classDecl: ClassDeclaration, result: AnalysisResult): void {
    const sendableProps = this.getSendableCompatibleProperties(result);

    sendableProps.forEach(prop => {
      const propType = this.getSendablePropertyType(prop);

      classDecl.addProperty({
        name: prop.name,
        type: propType,
        hasExclamationToken: !prop.isOptional, // 非可选属性加!
        trailingTrivia: ` // 来自原类的${prop.name}属性`
      });
    });
  }

  private generateSendableConstructor(classDecl: ClassDeclaration, result: AnalysisResult): void {
    const sendableProps = this.getSendableCompatibleProperties(result);

    // 生成构造函数参数
    const parameters = this.generateConstructorParameters(sendableProps);
    const assignments = this.generateConstructorAssignments(sendableProps);
    const validation = this.generateParameterValidation(sendableProps);

    classDecl.addConstructor({
      parameters: parameters,
      statements: [
        '// 参数验证',
        validation,
        '',
        '// 属性赋值',
        ...assignments
      ]
    });
  }

  private generateToOriginalMethod(classDecl: ClassDeclaration, result: AnalysisResult): void {
    const sendableProps = this.getSendableCompatibleProperties(result);
    const originalClassName = result.className;

    // 生成对象重建代码
    const reconstructionCode = this.generateObjectReconstructionCode(result, sendableProps);

    classDecl.addMethod({
      name: 'toOriginal',
      returnType: originalClassName,
      statements: [
        `// 将Sendable对象转换回原始${originalClassName}对象`,
        reconstructionCode
      ]
    });
  }

  private generateObjectReconstructionCode(result: AnalysisResult,
    sendableProps: PropertyInfo[]): string {
    const originalClassName = result.className;

    // 检查原类是否有构造函数参数
    if (result.hasConstructor && result.constructorParams && result.constructorParams.length > 0) {
      // 使用构造函数创建对象
      const constructorArgs = sendableProps
        .filter(prop => result.constructorParams?.some(param => param.name === prop.name))
        .map(prop => `this.${prop.name}`)
        .join(', ');

      return `return new ${originalClassName}(${constructorArgs});`;
    } else {
      // 使用对象字面量创建对象
      const objectProps = sendableProps
        .map(prop => `${prop.name}: this.${prop.name}`)
        .join(',\n      ');

      return `return {\n      ${objectProps}\n    } as ${originalClassName};`;
    }
  }

  // ============= 兼容性分析 =============

  private getSendableCompatibleProperties(result: AnalysisResult): PropertyInfo[] {
    return result.properties.filter(prop =>
    !prop.isTransient && this.isSendableCompatible(prop)
    );
  }

  private isSendableCompatible(property: PropertyInfo): boolean {
    switch (property.kind) {
      // 基础类型支持Sendable
      case PropertyKind.STRING:
      case PropertyKind.NUMBER:
      case PropertyKind.BOOLEAN:
      case PropertyKind.BIGINT:
        return true;

      // 数组类型：元素类型也必须支持Sendable
      case PropertyKind.ARRAY:
        return property.elementType ? this.isSendableCompatible(property.elementType) : false;

      // 对象类型：暂时不支持嵌套对象的Sendable转换
      case PropertyKind.OBJECT:
        return false;

      // Map和Set类型：暂时不支持
      case PropertyKind.MAP:
      case PropertyKind.SET:
        return false;

      // 其他类型不支持
      default:
        return false;
    }
  }

  private getSendablePropertyType(property: PropertyInfo): string {
    // Sendable类中的属性都是readonly的
    const baseType = this.getBaseSendableType(property);
    return `readonly ${baseType}`;
  }

  private getBaseSendableType(property: PropertyInfo): string {
    switch (property.kind) {
      case PropertyKind.STRING:
        return 'string';
      case PropertyKind.NUMBER:
        return 'number';
      case PropertyKind.BOOLEAN:
        return 'boolean';
      case PropertyKind.BIGINT:
        return 'bigint';
      case PropertyKind.ARRAY:
        if (property.elementType) {
          const elementType = this.getBaseSendableType(property.elementType);
          return `ReadonlyArray<${elementType}>`;
        }
        return 'ReadonlyArray<unknown>';
      default:
        return 'unknown';
    }
  }

  private hasSendableProperties(result: AnalysisResult): boolean {
    const compatibleProps = this.getSendableCompatibleProperties(result);
    return compatibleProps.length > 0;
  }

  // ============= 构造函数生成 =============

  private generateConstructorParameters(sendableProperties: PropertyInfo[]): Array<{ name: string, type: string }> {
    return sendableProperties.map(prop => ({
      name: prop.name,
      type: this.getBaseSendableType(prop)
    }));
  }

  private generateConstructorAssignments(sendableProperties: PropertyInfo[]): string[] {
    return sendableProperties.map(prop => {
      // 对于数组类型，需要创建只读数组
      if (prop.kind === PropertyKind.ARRAY) {
        return `this.${prop.name} = Object.freeze([...${prop.name}]);`;
      } else {
        return `this.${prop.name} = ${prop.name};`;
      }
    });
  }

  private generateParameterValidation(sendableProperties: PropertyInfo[]): string {
    const validations = sendableProperties
      .filter(prop => prop.isRequired)
      .map(prop => {
        const paramName = prop.name;
        switch (prop.kind) {
          case PropertyKind.STRING:
            return `if (typeof ${paramName} !== 'string') throw new Error('参数${paramName}必须为字符串类型');`;
          case PropertyKind.NUMBER:
            return `if (typeof ${paramName} !== 'number') throw new Error('参数${paramName}必须为数字类型');`;
          case PropertyKind.BOOLEAN:
            return `if (typeof ${paramName} !== 'boolean') throw new Error('参数${paramName}必须为布尔类型');`;
          case PropertyKind.BIGINT:
            return `if (typeof ${paramName} !== 'bigint') throw new Error('参数${paramName}必须为BigInt类型');`;
          case PropertyKind.ARRAY:
            return `if (!Array.isArray(${paramName})) throw new Error('参数${paramName}必须为数组类型');`;
          default:
            return `if (${paramName} == null) throw new Error('必需参数${paramName}不能为空');`;
        }
      });

    return validations.length > 0 ? validations.join('\n') : '// 无需验证';
  }

  // ============= 工具方法 =============

  private getSendableClassName(result: AnalysisResult): string {
    return `Sendable${result.className}`;
  }

  private validateSendableClass(classDecl: ClassDeclaration, result: AnalysisResult): boolean {
    // 检查Sendable类是否有必要的元素
    const className = classDecl.getName();
    if (!className) {
      console.warn('Sendable类缺少类名');
      return false;
    }

    // 检查是否有@Sendable装饰器
    const hasDecorator = classDecl.getDecorators().some(d =>
    d.getName() === 'Sendable'
    );
    if (!hasDecorator) {
      console.warn(`Sendable类 ${className} 缺少@Sendable装饰器`);
      return false;
    }

    // 检查是否实现了ISendable接口
    const hasInterface = classDecl.getImplements().some(impl =>
    impl.getText().includes('ISendable')
    );
    if (!hasInterface) {
      console.warn(`Sendable类 ${className} 未实现ISendable接口`);
      return false;
    }

    // 检查是否有toOriginal方法
    const hasToOriginalMethod = classDecl.getMethod('toOriginal') !== undefined;
    if (!hasToOriginalMethod) {
      console.warn(`Sendable类 ${className} 缺少toOriginal方法`);
      return false;
    }

    // 检查属性数量
    const properties = classDecl.getProperties();
    const sendableProps = this.getSendableCompatibleProperties(result);
    if (properties.length !== sendableProps.length) {
      console.warn(`Sendable类 ${className} 的属性数量(${properties.length})与预期(${sendableProps.length})不匹配`);
      return false;
    }

    return true;
  }
}