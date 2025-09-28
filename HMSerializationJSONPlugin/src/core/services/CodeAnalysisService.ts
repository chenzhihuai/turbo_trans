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

import {
  ClassDeclaration,
  Decorator,
  ModuleKind,
  Project,
  PropertyDeclaration,
  ScriptTarget,
  SyntaxKind,
  TypeNode
} from 'ts-morph';
import {
  ClassAnalysis,
  ClassDecorators,
  ConstructorParam,
  DecoratorConstants,
  DeserializationMode,
  GenericInfo,
  InheritanceInfo,
  Logger,
  PropertyAnalysis,
  PropertyDecorators,
  PropertyKind,
  SerializableOptions
} from '..';
import {SyntaxKindTypeAnalyzer} from '../utils/SyntaxKindTypeAnalyzer';
import {CustomTypeAnalyzer} from '../utils/CustomTypeAnalyzer';
import {GenericTypeSubstitutionService} from '../utils/GenericTypeSubstitutionService';

export class CodeAnalysisService {
  private readonly project: Project

  constructor() {
    // 初始化TypeScript项目，使用标准的编译选项
    this.project = new Project({
      compilerOptions: {
        target: ScriptTarget.ES2021,
        module: ModuleKind.ES2022,
        strict: true
      }
    })
  }

  analyzeFile(filePath: string): ClassAnalysis[] {
    Logger.debug(`开始分析文件: ${filePath}`)

    const sourceFile = this.project.addSourceFileAtPath(filePath)
    const classes = sourceFile.getClasses()
    const results: ClassAnalysis[] = []

    for (const cls of classes) {
      const classAnalysis = this.analyzeClass(cls)
      if (classAnalysis) {
        results.push(classAnalysis)
      } else {
        Logger.debug(`${cls.getName()}无@Serializable装饰器，跳过分析`)
      }
    }

    Logger.debug(`文件分析完成: ${filePath}, 发现 ${results.length} 个@Serializable类`)

    return results
  }

  private analyzeClass(cls: ClassDeclaration): ClassAnalysis | null {
    const decorators = cls.getDecorators()

    for (const decorator of decorators) {
      if (decorator.getName() === DecoratorConstants.SERIALIZABLE) {
        // 找到@Serializable装饰器，开始分析
        return this.createClassAnalysis(cls)
      }
    }

    // 没有@Serializable装饰器，跳过
    return null
  }

  private createClassAnalysis(originalClass: ClassDeclaration): ClassAnalysis {
    const className = originalClass.getNameOrThrow(`Class name is undefined in ${originalClass.getSourceFile().getFilePath()}`)
    const sourceFilePath = originalClass.getSourceFile().getFilePath()

    const generics: GenericInfo = {
      isGeneric: originalClass.getTypeParameters().length > 0,
      parameters: originalClass.getTypeParameters().map(p => p.getName())
    }
    // 分析继承信息
    const inheritance: InheritanceInfo = this.analyzeInheritanceInfo(originalClass);

    // 分析构造函数 - 传递继承信息
    const constructorParams: ConstructorParam[] = this.analyzeConstructorParameters(originalClass, inheritance);

    // 解析@Serializable注解的参数
    const decorators: ClassDecorators = {
      serializable: this.parseSerializableOptions(originalClass.getDecoratorOrThrow(DecoratorConstants.SERIALIZABLE)),
      serialName: this.parseSerialNameOptions(originalClass.getDecorator(DecoratorConstants.SERIAL_NAME))
    }

    // 分析自己的属性
    const ownProperties = this.analyzeOwnProperties(originalClass, constructorParams, generics.parameters)

    // 属性分类
    const propertyClassification = this.classifyProperties(ownProperties, inheritance)

    return {
      className, sourceFilePath, originalClass, generics, inheritance, decorators,
      ownProperties,
      inheritedProperties: propertyClassification.inheritedProperties,
      overriddenProperties: propertyClassification.overriddenProperties,
      properties: propertyClassification.properties,
      constructorParams
    }
  }

  private classifyProperties(ownProperties: PropertyAnalysis[], inheritance: InheritanceInfo): {
    inheritedProperties: PropertyAnalysis[],
    overriddenProperties: PropertyAnalysis[],
    properties: PropertyAnalysis[]
  } {
    if (!inheritance.isInherited || !inheritance.baseClassAnalysis) {
      // 没有继承，所有属性都是自有属性
      return {
        inheritedProperties: [],
        overriddenProperties: [],
        properties: [...ownProperties]
      }
    }

    // 递归收集所有祖先属性 - 传递泛型参数进行替换
    const allAncestorProperties = this.collectAllAncestorProperties(
      inheritance.baseClassAnalysis,
      inheritance.genericTypeArguments || []  // 传递子类指定的泛型参数
    )

    // 构建自有属性名称集合，用于快速查找重写
    const ownPropertyNames = new Set(ownProperties.map(prop => prop.name))

    // 分类祖先属性：被重写的 vs 继承的
    const inheritedProperties: PropertyAnalysis[] = []

    for (const ancestorProp of allAncestorProperties) {
      if (!ownPropertyNames.has(ancestorProp.name)) {
        // 被当前类继承了
        inheritedProperties.push(ancestorProp)
      }
    }

    // 确定当前类中的重写属性
    const overriddenProperties = ownProperties.filter(prop =>
      allAncestorProperties.some(ancestorProp => ancestorProp.name === prop.name)
    )

    // 合并最终属性：继承的 + 当前类的（重写优先）
    const properties = [...inheritedProperties, ...ownProperties]

    return {
      inheritedProperties,
      overriddenProperties,
      properties
    }
  }

  private collectAllAncestorProperties(classAnalysis: ClassAnalysis, childGenericArguments: TypeNode[] = []): PropertyAnalysis[] {
    const allProperties: PropertyAnalysis[] = [];

    // 1. 构建泛型替换映射
    const parentGenericParams = classAnalysis.generics.parameters || [];
    const genericMapping = GenericTypeSubstitutionService.buildGenericMapping(
      parentGenericParams,
      childGenericArguments
    );

    // 2. 对父类自有属性进行泛型替换
    const substitutedProperties = classAnalysis.ownProperties.map(property =>
      GenericTypeSubstitutionService.substitutePropertyType(property, genericMapping)
    );

    allProperties.push(...substitutedProperties);

    // 3. 递归处理更上层祖先，传递泛型参数
    if (classAnalysis.inheritance.isInherited && classAnalysis.inheritance.baseClassAnalysis) {
      const ancestorProperties = this.collectAllAncestorProperties(
        classAnalysis.inheritance.baseClassAnalysis,
        classAnalysis.inheritance.genericTypeArguments || []  // 传递当前层的泛型参数
      );
      allProperties.push(...ancestorProperties);
    }

    return allProperties;
  }

  private analyzeInheritanceInfo(cls: ClassDeclaration): InheritanceInfo {
    const heritageClaus = cls.getHeritageClauses();
    if (heritageClaus.length > 0) {
      const typeNode = heritageClaus[0].getTypeNodes()[0]
      const baseClassName = heritageClaus[0].getTypeNodes()[0].getExpression().getText();
      const genericTypeArguments: TypeNode[] = [];
      const typeArgs = typeNode.getTypeArguments();
      if (typeArgs && typeArgs.length > 0) {
        typeArgs.forEach(arg => {
          genericTypeArguments.push(arg);
        });
      }
      const classDecl = CustomTypeAnalyzer.getInstance().findClassDeclFromClassName(baseClassName, cls.getSourceFile())
      if (!classDecl) {
        throw new Error("class decl does not exist");
      }
      const baseClassAnalysis = this.createClassAnalysis(classDecl)
      return {
        isInherited: true,
        baseClassAnalysis,
        genericTypeArguments
      }
    }
    return { isInherited: false }
  }

  private analyzeOwnProperties(cls: ClassDeclaration, constructorParams: ConstructorParam[], genericParameters: string[]) {
    const ownProperties: PropertyAnalysis[] = []
    const props = cls.getProperties()
    for (const prop of props) {
      const propertyAnalysis: PropertyAnalysis = this.createPropertyAnalysis(prop, constructorParams, genericParameters)
      ownProperties.push(propertyAnalysis)
    }
    return ownProperties
  }

  private createPropertyAnalysis(prop: PropertyDeclaration, constructorParams: ConstructorParam[], genericParameters: string[]): PropertyAnalysis {
    const name = prop.getName()
    const typeNode = prop.getTypeNodeOrThrow()
    const defaultValue: string | undefined = this.analyzeDefaultValue(prop, constructorParams)
    const decorators = this.analyzePropertyDecorators(prop)
    const type = SyntaxKindTypeAnalyzer.analyzeType(typeNode, genericParameters)

    /**
     * 分析必要性
     * 1. Required属性(最高优先级)
     * 2. 没有声明可选? && 没有有默认值 && 类型中不包含undefined
     */
    let isMust = decorators.isRequired ||
      (!prop.hasQuestionToken()
        && defaultValue === undefined
        && type.structure.kind !== PropertyKind.OPTIONAL
        && !type.structure.unionDetails?.find(member=>member.kind === PropertyKind.UNDEFINED))

    return { name, defaultValue, decorators, type, isMust }
  }

  private analyzePropertyDecorators(prop: PropertyDeclaration): PropertyDecorators {
    const decorators = prop.getDecorators()
    let isRequired: boolean = false
    let isTransient: boolean = false
    let serialName: string | undefined
    let _with: string | undefined

    decorators.forEach(decorator => {
      const name = decorator.getName()

      switch (name) {
        case DecoratorConstants.SERIAL_NAME:
          serialName = this.parseSerialNameOptions(decorator)
          break
        case DecoratorConstants.REQUIRED:
          isRequired = true
          break
        case DecoratorConstants.TRANSIENT:
          isTransient = true
          break
        case DecoratorConstants.SERIALIZABLE:
          _with = this.parseSerializableOptions(decorator).with
      }
    })

    return {isRequired, isTransient, serialName, with: _with }
  }

  private parseSerialNameOptions(decorator?: Decorator): string | undefined {
    if (!decorator) {
      return undefined
    }
    const args = decorator.getArguments()
    if (args.length === 0) {
      return undefined
    }

    const firstArg = args[0]

    // 处理对象形式：@SerialName({ name: 'xxx' })
    if (firstArg.getKind() === SyntaxKind.ObjectLiteralExpression) {
      const properties = firstArg.asKindOrThrow(SyntaxKind.ObjectLiteralExpression).getProperties()

      for (const prop of properties) {
        if (prop.getKind() === SyntaxKind.PropertyAssignment) {
          const propAssignment = prop.asKindOrThrow(SyntaxKind.PropertyAssignment)
          const name = propAssignment.getName()

          if (name === 'name') {
            const initializer = propAssignment.getInitializer()
            if (initializer && initializer.getKind() === SyntaxKind.StringLiteral) {
              const stringLiteral = initializer.asKindOrThrow(SyntaxKind.StringLiteral)
              return stringLiteral.getLiteralValue()
            }
          }
        }
      }
    }

    return undefined
  }

  private parseSerializableOptions(decorator: Decorator): SerializableOptions {
    const args = decorator.getArguments()
    let generateSendable: boolean | undefined
    let _with: string | undefined
    let deserializationMode: DeserializationMode | undefined

    const firstArg = args[0]

    if (!firstArg) {
      return {}
    }

    // 处理对象形式：@Serializable({ generateSendable: true })
    if (firstArg.getKind() === SyntaxKind.ObjectLiteralExpression) {
      const properties = firstArg.asKindOrThrow(SyntaxKind.ObjectLiteralExpression).getProperties()

      for (const prop of properties) {
        if (prop.getKind() === SyntaxKind.PropertyAssignment) {
          const propAssignment = prop.asKindOrThrow(SyntaxKind.PropertyAssignment)
          const propertyName = propAssignment.getName()
          const initializer = propAssignment.getInitializer()
          if (propertyName === 'generateSendable' && initializer) {
            if (initializer.getKind() === SyntaxKind.TrueKeyword) {
              generateSendable = true
            } else if (initializer.getKind() === SyntaxKind.FalseKeyword) {
              generateSendable = false
            }
          } else if (propertyName === 'with' && initializer) {
            // 处理 with 参数，存储完整的表达式文本
            _with = initializer.getText();
          } else if (propertyName === 'deserializationMode' && initializer) {
            // 处理 deserializationMode 参数：'coarse' | 'precise'
            const modeText = initializer.getText().replace(/['"]/g, ''); // 去掉引号
            if (modeText === DeserializationMode.COARSE || modeText === DeserializationMode.PRECISE) {
              deserializationMode = modeText as DeserializationMode;
            }
          }
        }
      }
    }
    return { with: _with, generateSendable, deserializationMode }
  }

  private analyzeConstructorParameters(classDecl: ClassDeclaration, inheritanceInfo?: InheritanceInfo): ConstructorParam[] {
    // 1. 首先检查当前类是否有显式构造函数
    const constructors = classDecl.getConstructors();

    if (constructors.length > 0) {
      // 当前类有显式构造函数，直接分析
      return this.extractConstructorParams(constructors[0]);
    }

    // 2. 当前类没有显式构造函数，查找继承链
    if (inheritanceInfo && inheritanceInfo.isInherited) {
      // 递归查找父类的构造函数
      return this.analyzeConstructorParameters(
        inheritanceInfo.baseClassAnalysis!.originalClass!,
        inheritanceInfo.baseClassAnalysis!.inheritance!
      );
    }

    // 3. 整个继承链都没有构造函数，返回空数组
    return [];
  }

  private extractConstructorParams(constructor: any): ConstructorParam[] {
    const parameters: ConstructorParam[] = [];

    for (const param of constructor.getParameters()) {
      parameters.push({
        name: param.getName(),
        type: param.getTypeNodeOrThrow().getText(),
        defaultValue: param.hasInitializer() ? param.getInitializerOrThrow().getText() : undefined
      });
    }

    return parameters;
  }

  private analyzeDefaultValue(prop: PropertyDeclaration, constructorParams: ConstructorParam[]): string | undefined {
    // 1. 优先构造函数默认值
    const  param = constructorParams.find((item) => item.name === prop.getName())
    if (param && param.defaultValue) {
      return param.defaultValue
    }

    // 2. 声明的默认值
    if (prop.hasInitializer()) {
      return prop.getInitializerOrThrow().getText()
    }

    return undefined
  }

  dispose(): void {
    // 清理项目资源
    const sourceFiles = this.project.getSourceFiles()
    sourceFiles.forEach(sourceFile => {
      this.project.removeSourceFile(sourceFile)
    })
  }
}