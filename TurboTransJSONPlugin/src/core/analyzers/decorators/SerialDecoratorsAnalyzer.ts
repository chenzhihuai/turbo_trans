/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
  ArrayLiteralExpression,
  ClassDeclaration,
  Decorator,
  Expression,
  Node,
  ObjectLiteralExpression,
  PropertyDeclaration,
  SourceFile,
  SyntaxKind,
  ts
} from 'ts-morph';
import { ClassDecorators, DeserializationMode, PropertyDecorators, SerializableOptions } from '../../Types';
import { DecoratorConstants } from '../../constants/DecoratorConstants';
import { CustomError, ErrorCodes } from '../../utils/CustomError';
import { Logger } from '../../logger/Logger';
import { TsMorphUtil, isDecoratorFromPackage } from '../../utils/TsMorphUtil';
import { ClassAnalyzer } from '../ClassAnalyzer';

/**
 * 序列化装饰器信息分析器
 */
export interface SerialDecoratorsAnalyzer {
  /**
   * 分析类的序列化装饰器
   * @param classDeclaration 类定义
   * @returns 类装饰器信息
   */
  analyzeClass(classDeclaration: ClassDeclaration): ClassDecorators;

  /**
   * 分析属性的序列化装饰器信息
   * @param propertyDeclaration 属性定义
   * @returns 属性装饰器信息
   */
  analyzeProperty(propertyDeclaration: PropertyDeclaration): PropertyDecorators;
}

/**
 * 序列化装饰器信息分析器的简单工厂
 */
export class SerialDecoratorsAnalyzerFactory {
  /**
   * 获得分析器
   * @param isITSendableClass 是否为ITSendable类
   * @returns 分析器
   */
  public static getAnalyzer(isITSendableClass: boolean): SerialDecoratorsAnalyzer {
    if (isITSendableClass) {
      return new LogResultSerialDecoratorsAnalyzer(
        ITSendableClassSerialDecoratorsAnalyzer.INSTANCE,
        'ITSendable配置对象'
      );
    } else {
      return new LogResultSerialDecoratorsAnalyzer(
        SerializableClassSerialDecoratorsAnalyzer.INSTANCE,
        '装饰器'
      );
    }
  }
}

class SerializableClassSerialDecoratorsAnalyzer implements SerialDecoratorsAnalyzer {
  public static readonly INSTANCE = new SerializableClassSerialDecoratorsAnalyzer();

  private constructor() {

  }

  analyzeClass(classDeclaration: ClassDeclaration): ClassDecorators {
    return {
      serializable: this.parseSerializableOptions(
        classDeclaration.getDecorator(DecoratorConstants.SERIALIZABLE),
        classDeclaration
      ),
      serialName: this.parseSerialNameOptions(classDeclaration.getDecorator(DecoratorConstants.SERIAL_NAME))
    };
  }

  /**
   * 解析 `@Serializable` 装饰器选项
   * @param decorator 装饰器节点
   * @param classDeclaration 类型定义
   * @returns 可序列化选项
   */
  private parseSerializableOptions(
    decorator: Decorator | undefined,
    classDeclaration: ClassDeclaration | undefined
  ): SerializableOptions | undefined {
    if (!decorator) {
      // 注意, 这个判断不能和 `this.optFirstObjectLiteralArg()` 合并,
      // 类没有被 `@Serializable` 装饰和被无参数的 `@Serializable` 装饰含义是不一样的,
      // 这一点需要在 `SerializableOptions.serializable `属性是否为 `undefinded` 上做出严格区分.
      return undefined;
    }
    const firstObjectLiteralArg = this.optFirstObjectLiteralArg(decorator);
    if (firstObjectLiteralArg === undefined) {
      return {}; // 注意, 这里不能是undefined, 理由在前面说过了
    }
    return this.extractSerializableOptionsFromObjectLiteral(firstObjectLiteralArg, classDeclaration);
  }

  private optFirstObjectLiteralArg(decorator?: Decorator): ObjectLiteralExpression | undefined {
    // early return: 无装饰器
    if (!decorator) {
      return undefined;
    }
    const args = decorator.getArguments();
    // early return: 无参数
    if (args.length === 0) {
      return undefined;
    }
    const firstArg = args[0];
    // early return: 第一个参数不是表达式
    if (!Node.isExpression(firstArg)) {
      return undefined;
    }
    // 处理对象形式：@SerialName({ name: 'xxx' }) 等
    return parseObjectLiteral(firstArg);
  }

  private extractSerializableOptionsFromObjectLiteral(
    objectLiteral: ObjectLiteralExpression,
    classDeclaration: ClassDeclaration | undefined
  ): SerializableOptions {
    const options: SerializableOptions = {};
    iterateProperty(objectLiteral, (propName, propInitializer) => {
      this.fillSingleSerializableOption(options, propName, propInitializer, classDeclaration);
      return false;
    });
    return options;
  }

  private fillSingleSerializableOption(
    options: SerializableOptions,
    propertyName: string,
    propInitializer: Expression<ts.Expression>,
    classDeclaration: ClassDeclaration | undefined
  ): void {
    switch (propertyName) {
      case 'generateSendable':
        options.generateSendable = this.parseGenerateSendable(propInitializer, classDeclaration);
        break;
      case 'with':
        options.with = parseCustomSerializer(propInitializer);
        break;
      case 'deserializationMode':
        options.deserializationMode = parseDeserializationMode(propInitializer);
        break;
      default:
        break;
    }
  }

  private parseGenerateSendable(
    propInitializer: Expression<ts.Expression>,
    classDeclaration: ClassDeclaration | undefined
  ): boolean | undefined {
    const parameter: boolean | undefined = parseBoolean(propInitializer);
    if (parameter !== true) {
      // 参数没有设置为 `true`, 就不需要执行后续的判断了
      return parameter;
    }
    if (classDeclaration) {
      // 当类是sendable类时, 强制将 `generateSendable` 参数视为 `false`
      // 理由:
      // 1: 已经是sendable类, 无需再生成sendable版本的类
      // 2: 如果选择接受 `generateSendable: true` 并总是合并源类和sendable版本的类,
      // 也会导致源类上的非 `TurboTransJSON` 的自定义装饰器被移除, 可能会造成意料之外的表现
      return !ClassAnalyzer.isSendable(classDeclaration);
    }
    return parameter;
  }

  /**
   * 解析 `@SerialName` 装饰器选项
   * @param decorator 装饰器节点
   * @returns 序列化名称
   */
  private parseSerialNameOptions(decorator?: Decorator): string | undefined {
    const firstObjectLiteralArg = this.optFirstObjectLiteralArg(decorator);
    if (firstObjectLiteralArg === undefined) {
      return undefined;
    }
    return this.extractSerialNameOptionsFromObjectLiteral(firstObjectLiteralArg);
  }

  /**
   * 从属性列表中提取name属性的值
   * @param properties 属性列表
   * @returns name属性的字符串值
   */
  private extractSerialNameOptionsFromObjectLiteral(objectLiteral: ObjectLiteralExpression): string | undefined {
    let result: string | undefined = undefined;
    iterateProperty(objectLiteral, (propName, propInitializer) => {
      if (propName !== 'name') {
        return false;
      }
      result = parseString(propInitializer);
      return true;
    });
    return result;
  }

  analyzeProperty(propertyDeclaration: PropertyDeclaration): PropertyDecorators {
    const decorators = propertyDeclaration.getDecorators();
    let isRequired = false;
    let isTransient = false;
    let isPlainValue = false;
    let serialName: string | undefined;
    let _with: string | undefined;

    decorators.forEach(decorator => {
      const name = decorator.getName();

      // 关键：只处理来自 @hadss/turbo-trans-core 的装饰器
      if (!isDecoratorFromPackage(decorator, DecoratorConstants.TURBO_TRANS_CORE_PACKAGE)) {
        return; // 跳过来自其他包的同名装饰器
      }

      switch (name) {
        case DecoratorConstants.SERIAL_NAME:
          serialName = this.parseSerialNameOptions(decorator);
          break;
        case DecoratorConstants.REQUIRED:
          isRequired = true;
          break;
        case DecoratorConstants.TRANSIENT:
          isTransient = true;
          break;
        case DecoratorConstants.PLAIN_VALUE:
          isPlainValue = true;
          break;
        case DecoratorConstants.SERIALIZABLE:
          _with = this.parseSerializableOptions(decorator, undefined)?.with;
          break;
      }
    });

    checkTransientConflicts(propertyDeclaration.getName(), isTransient, isRequired, !!serialName, !!_with,
      isPlainValue);
    checkPlainValueConflicts(propertyDeclaration.getName(), isPlainValue, !!_with);

    return {
      isRequired,
      isTransient,
      isPlainValue,
      serialName,
      with: _with
    };
  }
}

class ITSendableClassSerialDecoratorsAnalyzer implements SerialDecoratorsAnalyzer {
  public static readonly INSTANCE = new ITSendableClassSerialDecoratorsAnalyzer();

  private constructor() {

  }

  analyzeClass(classDeclaration: ClassDeclaration): ClassDecorators {
    const className: string | undefined = classDeclaration.getName();
    if (className === undefined) {
      // 防御性兜底：TS中允许匿名类实现接口（如 `export default class implements ITSendable {}`），
      // 但ArkTS中此类定义会编译报错, 此分支理论上不会执行，仅为避免极端场景下的`undefined`异常，返回空装饰器
      return this.createEmptyClassDecorators();
    }
    const classConfigObjectLiteral = this.getClassConfigObjectLiteral(classDeclaration.getSourceFile(), className);
    if (classConfigObjectLiteral === undefined) {
      return this.createEmptyClassDecorators();
    }
    return this.parseClassDecorators(classConfigObjectLiteral);
  }

  private createEmptyClassDecorators(): ClassDecorators {
    // `ITSendable` 标记接口, 与 `@Serializable` 装饰器具有等同效力, 只是配置的解析方式不同,
    // 既然该类已经被 `ITSendable` 接口标记, 那么 `serializable` 属性就不能为 `undefined`,
    // 因为在现有代码中, `serializable` 属性是否不为 `undefined`, 是判断类是否被 `@Serializable` 装饰的依据.
    return { serializable: {} };
  }

  private getClassConfigObjectLiteral(
    hostingSourceFile: SourceFile,
    className: string
  ): ObjectLiteralExpression | undefined {
    const configObjectLiteral = this.getConfigObjectLiteral(hostingSourceFile, className);
    if (configObjectLiteral === undefined) {
      return undefined;
    }
    let result: ObjectLiteralExpression | undefined = undefined;
    iterateProperty(configObjectLiteral, (propName, propInitializer) => {
      if (propName !== 'cls') {
        return false;
      }
      result = parseObjectLiteral(propInitializer);
      return true;
    });
    return result;
  }

  private getConfigObjectLiteral(
    hostingSourceFile: SourceFile,
    className: string
  ): ObjectLiteralExpression | undefined {
    const configObjectName = `${className}SerializationConfig`;
    const configObjectDeclaration = hostingSourceFile.getVariableDeclaration(configObjectName);
    if (configObjectDeclaration === undefined) {
      return undefined;
    }
    const configObjectInitializer = configObjectDeclaration.getInitializer();
    if (configObjectInitializer === undefined) {
      return undefined;
    }
    return parseObjectLiteral(configObjectInitializer);
  }

  private parseClassDecorators(classConfigObjectLiteral: ObjectLiteralExpression): ClassDecorators {
    // `ITSendable` 标记接口, 与 `@Serializable` 装饰器具有等同效力, 只是配置的解析方式不同,
    // 既然该类已经被 `ITSendable` 接口标记, 那么 `serializable` 属性就不能为 `undefined`,
    // 因为在现有代码中, `serializable` 属性是否不为 `undefined`, 是判断类是否被 `@Serializable` 装饰的依据.
    let serializableOptions: SerializableOptions = {};
    let serialName: string | undefined = undefined;
    iterateProperty(classConfigObjectLiteral, (propName, propInitializer) => {
      switch (propName) {
        case 'serialName':
          serialName = parseString(propInitializer);
          break;
        case 'customSerializer':
          serializableOptions.with = parseCustomSerializer(propInitializer);
          break;
        case 'deserializationMode':
          serializableOptions.deserializationMode = parseDeserializationMode(propInitializer);
          break;
        default:
          break;
      }
      return false;
    });
    return { serializable: serializableOptions, serialName: serialName };
  }

  analyzeProperty(propertyDeclaration: PropertyDeclaration): PropertyDecorators {
    const className = propertyDeclaration.getParent().getName();
    if (className === undefined) {
      // 防御性兜底：TS中允许匿名类实现接口（如 `export default class implements ITSendable {}`），
      // 但ArkTS中此类定义会编译报错, 此分支理论上不会执行，仅为避免极端场景下的`undefined`异常，返回空装饰器
      return this.createEmptyPropertyDecorators();
    }
    const propertyName = propertyDeclaration.getName();
    const propertyConfigObjectLiteral = this.getPropertyConfigObjectLiteral(
      propertyDeclaration.getSourceFile(),
      className,
      propertyName
    );
    if (propertyConfigObjectLiteral === undefined) {
      return this.createEmptyPropertyDecorators();
    }
    return this.parsePropertyDecorators(propertyName, propertyConfigObjectLiteral);
  }

  private createEmptyPropertyDecorators(): PropertyDecorators {
    return { isRequired: false, isTransient: false, isPlainValue: false };
  }

  private getPropertyConfigObjectLiteral(
    hostingSourceFile: SourceFile,
    className: string,
    propertyName: string
  ): ObjectLiteralExpression | undefined {
    const configObjectLiteral = this.getConfigObjectLiteral(hostingSourceFile, className);
    if (configObjectLiteral === undefined) {
      return undefined;
    }
    const propertiesConfigArrayLiteral = this.getPropertiesConfigArrayLiteral(configObjectLiteral);
    if (propertiesConfigArrayLiteral === undefined) {
      return undefined;
    }
    let result: ObjectLiteralExpression | undefined = undefined;
    iterateElement(propertiesConfigArrayLiteral, (elementExpression) => {
      if (!elementExpression.isKind(SyntaxKind.ArrayLiteralExpression)) {
        return false;
      }
      const elements = elementExpression.getElements();
      if (elements.length < 2) {
        return false;
      }
      const propName: string | undefined = parseString(elements[0]);
      if (propName !== propertyName) {
        return false;
      }
      result = parseObjectLiteral(elements[1]);
      return true;
    });
    return result;
  }

  private getPropertiesConfigArrayLiteral(
    configObjectLiteral: ObjectLiteralExpression
  ): ArrayLiteralExpression | undefined {
    let result: ArrayLiteralExpression | undefined = undefined;
    iterateProperty(configObjectLiteral, (propName, propInitializer) => {
      if (propName !== 'properties') {
        return false;
      }
      result = parseArrayLiteral(propInitializer);
      return true;
    });
    return result;
  }

  private parsePropertyDecorators(
    propertyName: string,
    propertyConfigObjectLiteral: ObjectLiteralExpression
  ): PropertyDecorators {
    let isRequired = false;
    let isTransient = false;
    let isPlainValue = false;
    let serialName: string | undefined;
    let _with: string | undefined;

    iterateProperty(propertyConfigObjectLiteral, (propName, propInitializer) => {
      switch (propName) {
        case 'serialName':
          serialName = parseString(propInitializer);
          break;
        case 'isRequired':
          isRequired = parseBoolean(propInitializer) ?? isRequired;
          break;
        case 'isTransient':
          isTransient = parseBoolean(propInitializer) ?? isTransient;
          break;
        case 'isPlainValue':
          isPlainValue = parseBoolean(propInitializer) ?? isPlainValue;
          break;
        case 'customSerializer':
          _with = parseCustomSerializer(propInitializer);
          break;
        default:
          break;
      }
      return false;
    });

    checkTransientConflicts(propertyName, isTransient, isRequired, !!serialName, !!_with, isPlainValue);
    checkPlainValueConflicts(propertyName, isPlainValue, !!_with);

    return {
      isRequired,
      isTransient,
      isPlainValue,
      serialName,
      with: _with
    };
  }
}

class LogResultSerialDecoratorsAnalyzer implements SerialDecoratorsAnalyzer {
  private readonly delegated: SerialDecoratorsAnalyzer;
  private readonly sourceTypeName: string;

  constructor(delegated: SerialDecoratorsAnalyzer, sourceTypeName: string) {
    this.delegated = delegated;
    this.sourceTypeName = sourceTypeName;
  }

  analyzeClass(classDeclaration: ClassDeclaration): ClassDecorators {
    try {
      const result = this.delegated.analyzeClass(classDeclaration);
      Logger.debug(`分析类装饰器信息, 类: ${classDeclaration.getName()}, 途径: ${this.sourceTypeName}, 结果: ${result}`);
      return result;
    } catch (error) {
      Logger.error(
        `分析类装饰器信息失败, 
        类: ${classDeclaration.getName()}, 
        途径: ${this.sourceTypeName}, 
        错误: ${this.optErrorMessage(error)}`,
        error
      );
      throw error;
    }
  }

  analyzeProperty(propertyDeclaration: PropertyDeclaration): PropertyDecorators {
    try {
      const result = this.delegated.analyzeProperty(propertyDeclaration);
      Logger.debug(
        `分析属性装饰器信息,`,
        `类: ${propertyDeclaration.getParent().getName()},`,
        `属性: ${propertyDeclaration.getName()},`,
        `途径: ${this.sourceTypeName},`,
        `结果: ${result}`
      );
      return result;
    } catch (error) {
      Logger.error(
        `分析属性装饰器信息,`,
        `类: ${propertyDeclaration.getParent().getName()},`,
        `属性: ${propertyDeclaration.getName()},`,
        `途径: ${this.sourceTypeName},`,
        `错误: ${this.optErrorMessage(error)}`,
        error
      );
      throw error;
    }
  }

  private optErrorMessage(error: unknown): string {
    if (error instanceof Error) {
      return error.message;
    }
    return error?.toString() ?? '错误信息为空';
  }
}

// ---------------------- 辅助方法 ----------------------
function iterateProperty(
  objectLiteral: ObjectLiteralExpression,
  propertyConsumer: (propName: string, propInitializer: Expression<ts.Expression>) => boolean
): void {
  for (const prop of objectLiteral.getProperties()) {
    // early return: 非属性赋值节点
    if (!prop.isKind(SyntaxKind.PropertyAssignment)) {
      continue;
    }
    const initializer = prop.getInitializer();
    // early return: 无初始化器
    if (!initializer) {
      continue;
    }
    const coreInitializer = TsMorphUtil.getCoreExpression(initializer);
    if (propertyConsumer(prop.getName(), coreInitializer)) {
      break;
    }
  }
}

function iterateElement(
  arrayLiteral: ArrayLiteralExpression,
  elementConsumer: (elementExpression: Expression<ts.Expression>) => boolean
): void {
  for (const element of arrayLiteral.getElements()) {
    const coreElement = TsMorphUtil.getCoreExpression(element);
    if (elementConsumer(coreElement)) {
      break;
    }
  }
}

function parseBoolean(expression: Expression<ts.Expression>): boolean | undefined {
  const coreExpression = TsMorphUtil.getCoreExpression(expression);
  const kind = coreExpression.getKind();
  if (kind === SyntaxKind.TrueKeyword) {
    return true;
  }
  if (kind === SyntaxKind.FalseKeyword) {
    return false;
  }
  return undefined;
}

function parseString(expression: Expression<ts.Expression>): string | undefined {
  const coreExpression = TsMorphUtil.getCoreExpression(expression);
  return coreExpression.asKind(SyntaxKind.StringLiteral)?.getLiteralValue();
}

function parseObjectLiteral(expression: Expression<ts.Expression>): ObjectLiteralExpression | undefined {
  const coreExpression = TsMorphUtil.getCoreExpression(expression);
  return coreExpression.asKind(SyntaxKind.ObjectLiteralExpression);
}

function parseArrayLiteral(expression: Expression<ts.Expression>): ArrayLiteralExpression | undefined {
  const coreExpression = TsMorphUtil.getCoreExpression(expression);
  return coreExpression.asKind(SyntaxKind.ArrayLiteralExpression);
}

function parseCustomSerializer(expression: Expression<ts.Expression>): string | undefined {
  return expression.getText();
}

function parseDeserializationMode(expression: Expression<ts.Expression>): DeserializationMode | undefined {
  const modeText: string | undefined = parseString(expression)?.replace(/['"]/g, '');
  if (modeText === DeserializationMode.PERFORMANCE || modeText === DeserializationMode.STRICT) {
    return modeText;
  }
  return undefined;
}

function checkTransientConflicts(
  propName: string,
  isTransient: boolean,
  isRequired: boolean,
  hasSerialName: boolean,
  hasWith: boolean,
  isPlainValue: boolean
): void {
  if (!isTransient) {
    return;
  }

  const conflictingDecorators: string[] = [];
  if (isRequired) {
    conflictingDecorators.push('@Required');
  }
  if (hasSerialName) {
    conflictingDecorators.push('@SerialName');
  }
  if (hasWith) {
    conflictingDecorators.push('@Serializable');
  }
  if (isPlainValue) {
    conflictingDecorators.push('@PlainValue');
  }

  if (conflictingDecorators.length > 0) {
    throw new CustomError(
      `属性 '${propName}' 的注解冲突：@Transient 与 ${conflictingDecorators.join(', ')} 不能同时使用。\n` +
      `@Transient 表示跳过序列化，与其他序列化配置注解互斥。\n` +
      `请移除 @Transient 或移除其他序列化注解。`,
      ErrorCodes.ANNOTATION_CONFLICT
    );
  }
}

function checkPlainValueConflicts(propName: string, isPlainValue: boolean, hasWith: boolean): void {
  if (isPlainValue && hasWith) {
    throw new CustomError(
      `属性 '${propName}' 的注解冲突：@PlainValue 与 @Serializable(with:) 不能同时使用。\n` +
      `@PlainValue 跳过类型转换直接使用原始值，与自定义序列化器冲突。\n` +
      `请移除 @PlainValue 或移除自定义序列化器。`,
      ErrorCodes.ANNOTATION_CONFLICT
    );
  }
}