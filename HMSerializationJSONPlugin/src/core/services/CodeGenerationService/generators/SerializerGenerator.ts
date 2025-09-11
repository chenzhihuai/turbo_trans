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

import { ClassDeclaration, Scope, SourceFile, VariableDeclarationKind } from 'ts-morph';
import { AnalysisResult, PropertyInfo, ITaskContext } from '../../..';
import { ICodeGenerator } from '../types/GeneratorTypes';
import { TypeMappingUtils } from '../analyzers/TypeMappingUtils';
import { TypeStructureParser } from '../utils/TypeStructureParser';
import { ImportManager } from '../shared/ImportManager';
import { PropertyKind } from '../types/AnalysisTypes';

/**
 * SerializerGenerator-序列化器类代码生成器
 *
 * 职责：
 * 1. 处理所有@Serializable类的序列化器生成
 * 2. 根据是否为泛型类选择不同的生成策略
 * 3. 统一处理序列化名称常量和导入管理
 */
export class SerializerGenerator implements ICodeGenerator {
  private readonly importManager: ImportManager;

  constructor(importManger: ImportManager) {
    this.importManager = importManger
  }

  canHandle(result: AnalysisResult): boolean {
    // 如果存在 with 参数，表示使用自定义序列化器，不应该自动生成
    if (result.serializableOptions?.with) {
      return false;
    }

    return !!result.className &&
      result.className.trim().length > 0 &&
      result.properties &&
      result.properties.length > 0;
  }

  generate(sourceFile: SourceFile, result: AnalysisResult, context: ITaskContext): void {
    // 1. 分析必要导入
    this.registerImports(result.properties);

    // 2. 生成序列化名称常量
    this.generateAndAddSerialNameConstant(sourceFile, result, context);

    // 3. 根据是否为泛型类选择生成策略
    this.generateSerializer(sourceFile, result);

    // 泛型类不在此处生成注册代码，避免"Class used before declaration"问题
    // 注册代码将在GenericFactoryGenerator中生成
    if (!result.isGenericClass()) {
      // 普通类立即生成注册代码
      this.generateStandardRegistrationCode(sourceFile, result);
    }
  }

  // ============= 生成序列化名称常量 =============

  private generateAndAddSerialNameConstant(sourceFile: SourceFile, result: AnalysisResult, context: ITaskContext): void {
    sourceFile.addVariableStatement({
      declarationKind: VariableDeclarationKind.Const,
      declarations: [{
        name: this.getSerialNameConstantName(result),
        initializer: this.generateSerialNameConstant(result, context)
      }]
    });
  }

  private generateSerialNameConstant(result: AnalysisResult, context: ITaskContext): string {
    const modulePath = context.getRelativePath(result.sourceFilePathAbs)
    const packageName = context.getPackageName()

    return `'${packageName}/${modulePath}/${result.className}.class'`;
  }

  // ============= 序列化器生成方法 =============

  private generateSerializer(sourceFile: SourceFile, result: AnalysisResult): void {
    const serializerClassName = this.getSerializerClassName(result);
    const isGenericClass = result.isGenericClass();
    // 普通类下面两个为空
    const genericParams = result.getGenericParameters();
    const genericConstraints = genericParams.join(', ');

    // 创建序列化器类
    const extend = isGenericClass
      ? `Serializer<${result.className}<${genericConstraints}>>`
      : `Serializer<${result.className}>`;
    const serializerClass = sourceFile.addClass({
      name: serializerClassName,
      isExported: true,
      extends: extend
    });

    if (isGenericClass) {
      // 添加泛型参数
      for (const param of genericParams) {
        serializerClass.addTypeParameter({ name: param });
      }
    }

    // 添加serialName属性
    serializerClass.addProperty({
      name: 'serialName',
      type: 'string',
      isReadonly: true,
      initializer: this.getSerialNameConstantName(result)
    });

    // 添加serialDescriptor属性
    serializerClass.addProperty({
      name: 'serialDescriptor',
      type: 'SerialDescriptor',
      isReadonly: true
    });

    if (!isGenericClass) {
      // 添加INSTANCE静态属性（只有普通类才有）
      serializerClass.addProperty({
        name: 'INSTANCE',
        type: serializerClassName,
        isStatic: true,
        isReadonly: true,
        initializer: `new ${serializerClassName}()`
      });
    }

    // 生成序列化器属性（普通类传空泛型参数）
    this.generateSerializerProperties(serializerClass, result);

    // 生成构造函数（普通类为私有用于单例，范型类为公共）
    const constructorStatements = this.generateUnifiedConstructorBody(result, genericParams);
    const constructorParams = this.generateConstructorParams(genericParams);
    serializerClass.addConstructor({
      parameters: constructorParams,
      statements: constructorStatements,
      scope: isGenericClass ? undefined : Scope.Private
    });

    // 添加serialize方法
    const paramType = isGenericClass
      ? `${result.className}<${this.analyzeGenericParameters(result).join(', ')}>`
      : result.className;
    serializerClass.addMethod({
      name: 'serialize',
      parameters: [
        { name: 'encoder', type: 'Encoder' },
        { name: 'value', type: paramType }
      ],
      returnType: 'void',
      statements: this.generateSerializeMethodBody(result)
    });

    // 添加deserialize方法
    const returnType = isGenericClass
      ? `${result.className}<${this.analyzeGenericParameters(result).join(', ')}>`
      : result.className;
    serializerClass.addMethod({
      name: 'deserialize',
      parameters: [{ name: 'decoder', type: 'Decoder' }],
      returnType: returnType,
      statements: this.generateDeserializeMethodBody(result)
    });
  }

  private generateStandardRegistrationCode(sourceFile: SourceFile, result: AnalysisResult): void {
    const registerCode =
      `registerAutoGeneratedSerializerEntry(${result.className}, ${this.getSerializerClassName(result)}.INSTANCE)`;
    sourceFile.addStatements(registerCode);
  }

  // ============= 序列化方法生成 =============

  private generatePropertySerializeStatement(property: PropertyInfo, elementIndex: number): string {
    const encodeMethod = TypeMappingUtils.getEncodeMethodForType(property.kind, property.name);

    if (TypeMappingUtils.isPrimitiveType(property.kind)) {
      // undefined类型的特殊处理：encodeUndefinedElement只需要2个参数
      if (encodeMethod === 'encodeUndefinedElement' || encodeMethod === 'encodeNullElement') {
        return `compositeEncoder.${encodeMethod}(this.serialDescriptor, ${elementIndex});`;
      }
      return `compositeEncoder.${encodeMethod}(this.serialDescriptor, ${elementIndex}, value.${property.name});`;
    } else {
      // 统一使用成员属性序列化器
      return `compositeEncoder.${encodeMethod}(this.serialDescriptor, ${elementIndex}, this.${property.name}Serializer, value.${property.name});`;
    }
  }

  private generatePropertySerializerInitStatement(property: PropertyInfo, genericParams: string[],): string {
    return TypeStructureParser.generatePropertySerializerInit(
      `${property.name}Serializer`,
      property,
      genericParams
    );
  }

  // ============= 通用工具方法 =============

  private getSerializerClassName(result: AnalysisResult): string {
    return `${result.className}Serializer`;
  }

  private getSerialNameConstantName(result: AnalysisResult): string {
    return `${result.className}_SERIAL_NAME`;
  }

  private generateSerializerProperties(classDecl: ClassDeclaration, result: AnalysisResult): void {
    for (const property of result.properties) {
      if (property.isTransient) {
        continue;
      }

      const propertySerializerName = `${property.name}Serializer`;
      const serializerType = this.getPropertySerializerType(property);

      classDecl.addProperty({
        name: propertySerializerName,
        type: serializerType,
        isReadonly: true,
        scope: Scope.Private
      });
    }
  }

  private getPropertySerializerType(property: PropertyInfo): string {
    const serializerName = TypeMappingUtils.getSerializerForType(property.kind, property.name);
    const context = { property, serializerName, importManager: this.importManager };
    
    return this.resolveSerializerTypeByKind(context);
  }

  private resolveSerializerTypeByKind(context: {
    property: PropertyInfo
    serializerName: string
    importManager: ImportManager
  }): string {
    const { property, serializerName, importManager } = context;
    
    // 根据实际PropertyKind枚举值和工具方法判断
    if (TypeMappingUtils.isPrimitiveType(property.kind)) {
      return serializerName;
    }
    
    if (property.kind === PropertyKind.ENUM) {
      const valueType = property.enumInfo?.valueType ?? 'number';
      return `${serializerName}<${valueType}>`;
    }
    
    if (TypeMappingUtils.isBuiltInObjectsType(property.kind)) {
      const genericArgs = TypeMappingUtils.extractGenericArguments(property.tsTypeText);

      // 批量处理泛型参数的导入
      this.ensureGenericTypeImports(genericArgs, importManager);

      return `${serializerName}<${genericArgs.join(', ')}>`;
    }
    
    if (property.kind === PropertyKind.OBJECT) {
      const typeName = property.tsTypeText;
      this.ensureSerializerImport(typeName, serializerName, importManager);
      return `${typeName}${serializerName}`;
    }
    
    // 其他类型（GENERIC, ANY等）使用泛型处理
    return `Serializer<${property.tsTypeText}>`
  }

  private ensureGenericTypeImports(genericArgs: string[], importManager: ImportManager): void {
    genericArgs.forEach(typeName => {
      // 先尝试通过TypeMappingUtils获取序列化器名称
      const serializerName = this.tryGetSerializerForTypeName(typeName);
      
      if (serializerName && this.isPrimitiveSerializer(serializerName)) {
        // 基础类型序列化器，直接注册到core imports
        importManager.registerCoreImports([serializerName]);
      } else {
        // 自定义类型，检查已有导入
        const importDecl = importManager.getImportDeclarations()
          .find(decl => decl.names.includes(typeName));
        
        if (importDecl) {
          this.addSerializerImport(importDecl, `${typeName}Serializer`);
        }
      }
    });
  }

  private ensureSerializerImport(typeName: string, serializerName: string, importManager: ImportManager): void {
    const importDecl = importManager.getImportDeclarations()
      .find(decl => decl.names.includes(typeName));
    
    if (importDecl) {
      this.addSerializerImport(importDecl, `${typeName}${serializerName}`);
    }
  }

  private addSerializerImport(importDecl: any, serializerName: string): void {
    if (!importDecl.names.includes(serializerName)) {
      importDecl.names.push(serializerName);
    }
  }

  // ============= 统一构造函数生成方法 =============

  private generateUnifiedConstructorBody(result: AnalysisResult, genericParams: string[]): string[] {
    const statements = ['super()'];

    // 为每个属性生成序列化器初始化代码
    for (const property of result.properties) {
      if (property.isTransient) {
        continue;
      }

      const initStatement = this.generatePropertySerializerInitStatement(
        property,
        genericParams,
      );
      statements.push(initStatement);
    }

    // 生成serialDescriptor初始化
    statements.push(this.generateUnifiedSerialDescriptorInit(result));
    return statements;
  }

  private generateUnifiedSerialDescriptorInit(result: AnalysisResult): string {
    const elements: string[] = [];

    for (const property of result.properties) {
      if (property.isTransient) {
        continue;
      }

      const elementName = property.serialName || property.name;
      const isOptional = this.isPropertyOptional(property, result);

      if (isOptional) {
        elements.push(
          `builder.element({ elementName: '${elementName}', descriptor: this.${property.name}Serializer.serialDescriptor, isOptional: true });`
        );
      } else {
        elements.push(
          `builder.element({ elementName: '${elementName}', descriptor: this.${property.name}Serializer.serialDescriptor });`
        );
      }
    }

    return `this.serialDescriptor = buildClassSerialDescriptor(
  ${this.getSerialNameConstantName(result)},
  builder => {
${elements.join('\n')}
  }
);`;
  }

  /**
   * 判断属性是否为可选字段
   * 规则：
   * 1. @Transient 字段：不参与序列化
   * 2. @Required 字段：强制必需，isOptional = false
   * 3. 构造函数参数：通常必需，isOptional = false
   * 4. 有默认值的字段：可选，isOptional = true
   * 5. 联合类型包含undefined的字段：可选，isOptional = true
   */
  private isPropertyOptional(property: PropertyInfo, result: AnalysisResult): boolean {
    // @Required 装饰器强制为必需
    if (property.isRequired) {
      return false;
    }

    // 构造函数参数通常为必需
    const constructorParamNames = (result.constructorParams || []).map(param => param.name);
    if (constructorParamNames.includes(property.name)) {
      return false;
    }

    // 有默认值的字段为可选
    if (property.hasDefaultValue) {
      return true;
    }

    // 联合类型包含 undefined 的字段为可选
    if (property.tsTypeText.includes(' | undefined')) {
      return true;
    }

    // 其他情况为必需
    return false;
  }

  // ============= 反序列化方法生成 =============

  private generateWhileLoopDeserializeStatements(result: AnalysisResult, nonTransientProperties: PropertyInfo[]): string {
    const className = result.className;

    // 生成变量声明
    const variableDeclarations = this.generateWhileLoopVariables(nonTransientProperties);

    // 生成while循环体
    const whileLoopBody = this.generateWhileLoopBody(nonTransientProperties, className);

    // 生成缺失必需属性检查
    const missingRequiredCheck = this.generateMissingRequiredPropertiesCheck(result, nonTransientProperties);

    // 生成实例创建和属性赋值
    const instanceCreationAndAssignment = this.generateInstanceCreationAndAssignment(result, nonTransientProperties);

    return [
      variableDeclarations,
      whileLoopBody,
      missingRequiredCheck,
      instanceCreationAndAssignment
    ].filter(section => section.trim() !== '').join('\n');
  }

  private generateWhileLoopVariables(nonTransientProperties: PropertyInfo[]): string {
    const declarations = ['let decoding = true;'];

    for (const property of nonTransientProperties) {
      declarations.push(`let ${property.name}Seen = false;`);

      // 所有变量都使用可空类型，因为在解码完成前它们可能是undefined
      const nullableType = this.makeTypeNullable(property.tsTypeText);
      const initialValue = 'undefined';
      declarations.push(`let ${property.name}: ${nullableType} = ${initialValue};`);
    }

    return declarations.join('\n');
  }

  private makeTypeNullable(typeText: string): string {
    // 如果已经包含undefined，直接返回
    if (typeText.includes('undefined')) {
      return typeText;
    }

    // 否则添加undefined
    return `${typeText} | undefined`;
  }

  private generateWhileLoopBody(nonTransientProperties: PropertyInfo[], className: string): string {
    const switchCases = nonTransientProperties.map((property, index) => {
      const decodeMethod = TypeMappingUtils.getDecodeMethodForType(property.kind, property.name);
      let decodeStatement: string;

      if (TypeMappingUtils.isPrimitiveType(property.kind)) {
        decodeStatement = `${property.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index});`;
      } else {
        decodeStatement =
          `${property.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index}, this.${property.name}Serializer);`;
      }

      return `case ${index}:
${property.name}Seen = true;
${decodeStatement}
break;`;
    }).join('\n');

    return `while (decoding) {
        switch (compositeDecoder.decodeElementIndex(this.serialDescriptor)) {
          ${switchCases}
          case CompositeDecoder.DECODE_DONE:
            decoding = false;
            break;
          default:
            throw new SerializationError(
              SerializationErrorCodes.ENCOUNTER_UNKNOWN_KEY,
              'Encounter unknown key when deserializing ${className}.'
            );
        }
      }`;
  }

  private generateMissingRequiredPropertiesCheck(result: AnalysisResult, nonTransientProperties: PropertyInfo[]): string {
    // 根据底层库需求，检查所有非可选属性（不仅仅是@Required装饰的属性）
    const requiredProperties = nonTransientProperties.filter(prop => !this.isPropertyOptional(prop, result));

    if (requiredProperties.length === 0) {
      return '';
    }

    const missingChecks = requiredProperties.map((prop) => {
      const descriptorIndex = nonTransientProperties.findIndex(p => p.name === prop.name);
      return `if (!${prop.name}Seen) {
        missingProperties.push(this.serialDescriptor.getElementName(${descriptorIndex}));
      }`;
    }).join('\n      ');

    return `const missingProperties: string[] = [];
      ${missingChecks}
      if (missingProperties.length > 0) {
        throw new SerializationError(
          SerializationErrorCodes.MISSING_REQUIRED_PROPERTY,
          \`Missing required properties [\${missingProperties.join(', ')}] when deserializing ${result.className}.\`
        );
      }`;
  }

  private generateInstanceCreationAndAssignment(result: AnalysisResult, nonTransientProperties: PropertyInfo[]): string {
    // 检查是否有构造函数参数
    const hasConstructorParams = result.hasConstructor &&
      result.constructorParams && result.constructorParams.length > 0;

    if (hasConstructorParams) {
      // 获取构造函数参数, 只处理必选参数，可选参数不传
      const constructorParamNames = (result.constructorParams || [])
        .filter(param => !param.isOptional)
        .map(param => param.name);
      const constructorArgs = constructorParamNames.map(paramName => {
        // 直接使用非空断言，不需要条件判断,必需属性检查会在之前进行，确保这里的属性都已经被正确解析
        return `${paramName}!`;
      }).join(', ');

      const instanceCreation = `const result = new ${result.className}(${constructorArgs});`;

      // 处理非构造函数属性的赋值
      const nonConstructorProperties =
        nonTransientProperties.filter(prop => !constructorParamNames.includes(prop.name));
      const propertyAssignments = nonConstructorProperties
        .map(prop => this.generatePropertyAssignment(prop, result))
        .filter(stmt => stmt !== null)
        .join('\n');

      return [instanceCreation, propertyAssignments, 'return result'].filter(stmt => stmt.trim() !== '').join('\n');
    } else {
      // 无构造函数参数的情况
      const instanceCreation = `const result = new ${result.className}();`;
      const propertyAssignments = nonTransientProperties
        .map(prop => this.generatePropertyAssignment(prop, result))
        .filter(stmt => stmt !== null)
        .join('\n');

      return [instanceCreation, propertyAssignments, 'return result'].join('\n');
    }
  }

  private generatePropertyAssignment(property: PropertyInfo, result: AnalysisResult): string | null {
    const isOptional = this.isPropertyOptional(property, result);
    const isRequired = property.isRequired;
    const hasDefaultValue = property.hasDefaultValue;
    
    if (hasDefaultValue) {
      // 有默认值的属性：只在seen时赋值，否则保持类的默认值
      return `if (${property.name}Seen) result.${property.name} = ${property.name}!;`;
    } else if (isOptional && !isRequired) {
      // 无默认值的可选属性：允许赋值undefined
      return `result.${property.name} = ${property.name}Seen ? ${property.name}! : undefined;`;
    } else {
      // 必需属性：前面检查保证值存在，直接赋值
      return `result.${property.name} = ${property.name}!;`;
    }
  }

  // ============= 序列化/反序列化方法生成 =============

  private generateSerializeMethodBody(result: AnalysisResult): string {
    const statements: string[] = [];
    let elementIndex = 0;

    for (const property of result.properties) {
      if (property.isTransient) {
        continue; // 跳过@Transient属性
      }

      const statement = this.generatePropertySerializeStatement(property, elementIndex);
      statements.push(statement);
      elementIndex++;
    }

    return `encoder.encodeStructure(this.serialDescriptor, compositeEncoder => {
${statements.join('\n')}
})`;
  }

  private generateDeserializeMethodBody(result: AnalysisResult): string {
    // properties 字段应该已经包含了父类属性（在 CodeAnalysisService 中合并）
    const nonTransientProperties = result.properties.filter(p => !p.isTransient);

    // 所有属性都使用while循环解码模式，统一处理所有属性，提供更好的容错性和一致性
    const statements = this.generateWhileLoopDeserializeStatements(result, nonTransientProperties);
    return `return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
${statements}
})`;
  }

  // ============= 工具方法 =============

  private generateConstructorParams(genericParams: string[]): Array<{ name: string, type: string }> {
    // 使用通用命名 T-->tSerializer, U-->uSerializer
    return genericParams.map((param) => {
      return {
        name: `${param.toLowerCase()}Serializer`,
        type: `Serializer<${param}>`
      };
    });
  }

  private analyzeGenericParameters(result: AnalysisResult): string[] {
    return result.getGenericParameters();
  }

  // ============= 导入管理 =============
  private registerImports(properties: PropertyInfo[]): void {
    // 导入必要依赖
    this.importManager.registerCoreImports([
      'Serializer', 'Encoder', 'Decoder', 'CompositeDecoder', 'SerialDescriptor', 'buildClassSerialDescriptor',
      'registerAutoGeneratedSerializerEntry', 'SerializationError', 'SerializationErrorCodes'
    ]);

    // 分析属性中需要的内置序列化器
    this.importManager.registerCoreImports(TypeMappingUtils.analyzeRequiredSerializers(properties))
  }

  private tryGetSerializerForTypeName(typeName: string): string | null {
    // 基础类型映射
    const primitiveTypeMapping: Record<string, PropertyKind> = {
      'string': PropertyKind.STRING,
      'number': PropertyKind.NUMBER,
      'boolean': PropertyKind.BOOLEAN,
      'bigint': PropertyKind.BIGINT,
      'null': PropertyKind.NULL,
      'undefined': PropertyKind.UNDEFINED
    };

    const lowerTypeName = typeName.toLowerCase();
    const kind = primitiveTypeMapping[lowerTypeName];
    
    if (kind) {
      // 通过TypeMappingUtils获取序列化器名称
      return TypeMappingUtils.getSerializerForType(kind, typeName);
    }
    
    return null;
  }

  private isPrimitiveSerializer(serializerName: string): boolean {
    const primitiveSerializers = [
      'StringSerializer',
      'NumberSerializer', 
      'BooleanSerializer',
      'BigintSerializer',
      'NullSerializer',
      'UndefinedSerializer'
    ];
    
    return primitiveSerializers.includes(serializerName);
  }
}