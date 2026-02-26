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
  ConstructorDeclaration,
  ExpressionWithTypeArguments,
  ImportDeclaration,
  InterfaceDeclaration,
  NewExpression,
  Node,
  PropertyAccessExpression,
  PropertyDeclaration,
  PropertySignature,
  SourceFile,
  SyntaxKind,
  ts,
  TypeNode,
  TypeParameterDeclaration
} from 'ts-morph';
import {
  ClassAnalysis,
  ClassDecorators,
  ConstructorParam, GenericInfo,
  InheritanceInfo,
  InterfaceAnalysis,
  PropertyAnalysis,
  PropertyDecorators,
  PropertyKind,
  PropertyVisibility, TypeKind,
  TypeStructure
} from '../Types';
import { DecoratorConstants } from '../constants';
import { TypeHandlerRegistry } from '../handlers';
import { Logger } from '../logger/Logger';
import { CustomError, ErrorCodes } from '../utils/CustomError';
import { GenericTypeSubstitutionUtil } from '../utils/GenericTypeSubstitutionUtil';
import { TsMorphUtil } from '../utils/TsMorphUtil';
import { CustomTypeAnalyzer } from './CustomTypeAnalyzer';
import { SerialDecoratorsAnalyzer, SerialDecoratorsAnalyzerFactory } from './decorators/SerialDecoratorsAnalyzer';

export class ClassAnalyzer {
  /**
   * 分析类的完整结构，包括属性、构造函数、继承关系、装饰器等信息
   * @param classDecl 类声明节点
   * @returns 类分析结果
   */
  public static analyzeClass(classDecl: ClassDeclaration): ClassAnalysis {
    Logger.debug(`Analyzing class ${classDecl.wasForgotten()}`);
    const className = classDecl.getNameOrThrow(`Class name is undefined in ${classDecl.getSourceFile().getFilePath()}`);
    const sourceFilePath = classDecl.getSourceFile().getFilePath();
    Logger.warn(`Analyzing class ${className} ${sourceFilePath}`);

    const isSendable = this.isSendable(classDecl);
    const generics: GenericInfo = this.buildGenericInfo(classDecl.getTypeParameters(), isSendable);

    // 分析继承信息
    const inheritance: InheritanceInfo = this.analyzeInheritanceInfo(classDecl);

    // 分析构造函数 - 传递继承信息
    const constructorParams: ConstructorParam[] = this.analyzeConstructorParameters(classDecl, inheritance);

    // 解析 `@Serializable` 注解的参数
    const implementsITSendableDirectly = this.implementsITSendableDirectly(classDecl);
    const decoratorsAnalyzer = SerialDecoratorsAnalyzerFactory.getAnalyzer(implementsITSendableDirectly);
    const decorators: ClassDecorators = decoratorsAnalyzer.analyzeClass(classDecl);

    // 分析自己的属性
    const ownProperties =
      this.analyzeOwnProperties(classDecl, constructorParams, generics.parameters, decoratorsAnalyzer);

    // 属性分类
    const propertyClassification = this.classifyProperties(ownProperties, inheritance, generics.parameters);

    return {
      type: 'class',
      className,
      sourceFilePath,
      originalClass: classDecl,
      generics,
      inheritance,
      decorators,
      ownProperties,
      inheritedProperties: propertyClassification.inheritedProperties,
      overriddenProperties: propertyClassification.overriddenProperties,
      properties: propertyClassification.properties,
      constructorParams,
      implementsITSendableDirectly,
      isSendable
    };
  }

  public static isSendable(declaration: ClassDeclaration | InterfaceDeclaration): boolean {
    if (declaration.isKind(SyntaxKind.ClassDeclaration)) {
      // 类是sendable的充分必要条件是被 `@Sendable` 装饰, 仅仅实现lang.ISendable而没有被 `@Sendable` 装饰是会编译报错的
      return this.hasSendableDecorator(declaration);
    } else {
      return this.inheritsISendable(declaration);
    }
  }

  public static hasSendableDecorator(classDeclaration: ClassDeclaration): boolean {
    const decorators = classDeclaration.getDecorators();
    return decorators.some(it => it.getName() === DecoratorConstants.SENDABLE);
  }

  private static inheritsISendable(declaration: ClassDeclaration | InterfaceDeclaration): boolean {
    const importAliasToNameMap = this.buildImportAliasToNameMap(declaration.getSourceFile());
    const iSendableAccessPaths = this.buildISendableAccessPaths(declaration.getSourceFile());
    return declaration.getHeritageClauses().some(hc => hc.getTypeNodes().some(tn => {
      const heritageTypeExpression = tn.getExpression();
      if (heritageTypeExpression.isKind(SyntaxKind.PropertyAccessExpression)) {
        // TODO: 目前还没有能力实现对命名空间中的类型的递归判断
        return this.matchISendableAccessPaths(heritageTypeExpression, iSendableAccessPaths);
      }
      if (heritageTypeExpression.isKind(SyntaxKind.Identifier)) {
        // 是一个标识符, 递归判断该标识符是否继承了 `lang.ISendable`
        const alias = heritageTypeExpression.getText();
        const name = importAliasToNameMap.get(alias) ?? alias;
        const foundDefinition = CustomTypeAnalyzer.getInstance().findDefinition(name, declaration.getSourceFile());
        if (foundDefinition === null) {
          return false;
        }
        if (foundDefinition.details?.kind === TypeKind.CLASS) {
          return this.inheritsISendable(foundDefinition.details.classDecl);
        }
        if (foundDefinition.details?.kind === TypeKind.INTERFACE) {
          return this.inheritsISendable(foundDefinition.details.interfaceDecl);
        }
        return false;
      }
      return false;
    }));
  }

  private static buildImportAliasToNameMap(sourceFile: SourceFile): Map<string, string> {
    const result = new Map<string, string>();
    sourceFile.getImportDeclarations().forEach(importDeclaration => {
      this.fillImportAliasToNameMap(importDeclaration, result);
    });
    return result;
  }

  private static fillImportAliasToNameMap(importDeclaration: ImportDeclaration, result: Map<string, string>): void {
    importDeclaration.getImportClause()?.getChildren().forEach(importNode => {
      this.fillImportAliasToNameMapFromImportNode(importNode, result);
    });
  }

  private static fillImportAliasToNameMapFromImportNode(
    importNode: Node<ts.Node>,
    result: Map<string, string>
  ): void {
    if (!importNode.isKind(SyntaxKind.NamedImports)) {
      // 这里忽略了命名空间导入(NamespaceImport, 形如 `* as xxx`, 无大括号)
      return;
    }
    importNode.getElements().forEach(element => {
      const alias = element.getAliasNode()?.getText();
      if (alias !== undefined) {
        result.set(alias, element.getName());
      }
    });
  }

  private static buildISendableAccessPaths(sourceFile: SourceFile): string[][] {
    return sourceFile.getImportDeclarations().flatMap<string[]>(importDeclaration => {
      const modulePath = importDeclaration.getModuleSpecifier().getLiteralText();
      if (modulePath === '@kit.ArkTS') {
        return this.buildKitArkTsISendableAccessPaths(importDeclaration);
      }
      if (modulePath === '@arkts.lang') {
        return this.buildArkTsLangISendableAccessPaths(importDeclaration);
      }
      return [];
    });
  }

  private static buildKitArkTsISendableAccessPaths(importDeclaration: ImportDeclaration): string[][] {
    const importClause = importDeclaration.getImportClause();
    if (importClause === undefined) {
      return [];
    }
    return importClause.getChildren().flatMap<string[]>(importNode => {
      return this.buildKitArkTsISendableAccessPathsFromImportNode(importNode);
    });
  }

  private static buildKitArkTsISendableAccessPathsFromImportNode(importNode: Node<ts.Node>): string[][] {
    if (importNode.isKind(SyntaxKind.Identifier)) {
      // import lang from '@kit.ArkTS' => ['lang', 'ISendable']
      return [[importNode.getText(), 'ISendable']];
    }
    if (importNode.isKind(SyntaxKind.NamespaceImport)) {
      // import * as foo from '@kit.ArkTS' => ['foo', 'lang', 'ISendable']
      return [[importNode.getName(), 'lang', 'ISendable']];
    }
    if (importNode.isKind(SyntaxKind.NamedImports)) {
      // import { default as foo, lang, lang as bar } from '@kit.ArkTS' =>
      // ['foo', 'lang', 'ISendable'] + ['lang', 'ISendable'] + ['bar', 'ISendable']
      return importNode.getElements().flatMap<string[]>(namedImportNode => {
        const name = namedImportNode.getName();
        const alias = namedImportNode.getAliasNode()?.getText();
        switch (name) {
          case 'default':
            // import { default } from '@kit.ArkTS' 是非法的导入, 必须要 default as foo, 所以这里alias可以使用非空断言
            return [[alias!, 'lang', 'ISendable']];
          case 'lang':
            // import { lang, lang as bar } from '@kit.ArkTS' => ['lang', 'ISendable'] + ['bar', 'ISendable']
            return [[alias ?? name, 'ISendable']];
          default:
            // 没有导入lang, 略过
            return [];
        }
      });
    }
    return [];
  }

  private static buildArkTsLangISendableAccessPaths(importDeclaration: ImportDeclaration): string[][] {
    const importClause = importDeclaration.getImportClause();
    if (importClause === undefined) {
      return [];
    }
    return importClause.getChildren().flatMap<string[]>(importNode => {
      return this.buildArkTsLangISendableAccessPathsFromImportNode(importNode);
    });
  }

  private static buildArkTsLangISendableAccessPathsFromImportNode(importNode: Node<ts.Node>): string[][] {
    if (importNode.isKind(SyntaxKind.Identifier)) {
      // import lang from '@arkts.lang' => ['lang', 'ISendable']
      return [[importNode.getText(), 'ISendable']];
    }
    if (importNode.isKind(SyntaxKind.NamespaceImport)) {
      // import * as foo from '@arkts.lang' => ['foo', 'default', 'ISendable']
      // 需要格外注意, 这里第二项不是'lang', 而是'default', 和 `@kit.ArkTS` 不同
      return [[importNode.getName(), 'default', 'ISendable']];
    }
    if (importNode.isKind(SyntaxKind.NamedImports)) {
      // import { default as foo } from '@arkts.lang' => ['foo', 'ISendable']
      return importNode.getElements().flatMap<string[]>(namedImportNode => {
        const name = namedImportNode.getName();
        const alias = namedImportNode.getAliasNode()?.getText();
        if (name === 'default') {
          // import { default } from '@arkts.lang' 是非法的导入, 必须要 default as foo, 所以这里alias可以使用非空断言
          return [[alias!, 'ISendable']];
        } else {
          // 没有导入lang, 略过
          // 注意, @arkts.lang 没有导出lang成员, 所以 import { lang, lang as bar } from '@arkts.lang' 是不用处理的
          return [];
        }
      });
    }
    return [];
  }

  private static matchISendableAccessPaths(
    heritageTypeExpression: PropertyAccessExpression<ts.PropertyAccessExpression>,
    iSendableAccessPaths: readonly (readonly string[])[]
  ): boolean {
    return iSendableAccessPaths.some(path => {
      return this.matchISendableAccessPathSegment(heritageTypeExpression, path, path.length - 1);
    });
  }

  private static matchISendableAccessPathSegment(
    heritageTypeExpression: PropertyAccessExpression<ts.PropertyAccessExpression>,
    iSendableAccessPath: readonly string[],
    pathSegmentEndIndex: number
  ): boolean {
    if (pathSegmentEndIndex < 1) {
      // 片段长度为1, 不足以匹配 `aaa.bbb` 格式, 直接返回false.
      return false;
    }
    // 为 `aaa.bbb` 形式, 其中 `aaa` 可以为 `Identifier` 或者 `PropertyAccessExpression`, 所以先从 `bbb` 部分匹配.
    const memberName = heritageTypeExpression.getNameNode().getText(); // 相当于 `bbb` 部分.
    if (iSendableAccessPath[pathSegmentEndIndex] !== memberName) {
      return false;
    }
    const namespacePathExpression = heritageTypeExpression.getExpression(); // 相当于 `aaa` 部分.
    if (namespacePathExpression.isKind(SyntaxKind.Identifier)) {
      return pathSegmentEndIndex === 1 && iSendableAccessPath[0] === namespacePathExpression.getText();
    }
    if (namespacePathExpression.isKind(SyntaxKind.PropertyAccessExpression)) {
      return this.matchISendableAccessPathSegment(namespacePathExpression, iSendableAccessPath,
        pathSegmentEndIndex - 1);
    }
    return false;
  }

  private static buildGenericInfo(
    typeParameters: readonly TypeParameterDeclaration[],
    isSendable: boolean
  ): GenericInfo {
    let factoryParameters: string[];
    if (isSendable) {
      factoryParameters = typeParameters.map(tp => {
        // 这里只对没有声明泛型约束的场景下, 替换成了 `AllSendableTypes`, 
        // 有约束的情况下, 直接复制了约束text, 复制后代码生成时, 是否能通过编译, 需要开发者自行保证
        return tp.getConstraint()?.getText() ?? 'AllSendableTypes';
      });
    } else {
      factoryParameters = new Array(typeParameters.length).fill('ESObject');
    }
    return {
      isGeneric: typeParameters.length > 0,
      parameters: typeParameters.map(p => p.getName()),
      parameterDeclarations: typeParameters.map(p => p.getText()),
      factoryParameters: factoryParameters
    };
  }

  /**
   * 分析接口的完整结构，包括属性、继承关系等信息
   * @param interfaceDecl 接口声明节点
   * @returns 接口分析结果
   */
  public static analyzeInterface(interfaceDecl: InterfaceDeclaration): InterfaceAnalysis {
    const interfaceName = interfaceDecl.getName();
    if (!interfaceName) {
      throw new CustomError(`Interface name is undefined in ${interfaceDecl.getSourceFile().getFilePath()}`,
        ErrorCodes.CLASS_DECLARATION_NOT_FOUND);
    }
    const sourceFilePath = interfaceDecl.getSourceFile().getFilePath();

    const isSendable = this.isSendable(interfaceDecl);
    const generics: GenericInfo = this.buildGenericInfo(interfaceDecl.getTypeParameters(), isSendable);

    // 分析继承信息 - 接口不需要分析继承信息
    const inheritance: InheritanceInfo = this.analyzeInheritanceInfo(interfaceDecl);

    // 分析自己的属性
    const decoratorsAnalyzer = SerialDecoratorsAnalyzerFactory.getAnalyzer(false);
    const ownProperties = this.analyzeOwnProperties(interfaceDecl, [], generics.parameters, decoratorsAnalyzer);

    // 属性分类
    const propertyClassification = this.classifyProperties(ownProperties, inheritance, generics.parameters);

    return {
      type: 'interface',
      className: interfaceName,
      sourceFilePath,
      originalInterface: interfaceDecl,
      generics,
      inheritance,
      ownProperties,
      inheritedProperties: propertyClassification.inheritedProperties,
      overriddenProperties: propertyClassification.overriddenProperties,
      properties: propertyClassification.properties,
      isSendable
    };
  }

  public static implementsITSendableDirectly(classDeclaration: ClassDeclaration): boolean {
    return classDeclaration.getImplements().some(it => it.getType().getText() === 'ITSendable');
  }

  /**
   * 分析类的继承信息
   * @param cls 类声明
   * @returns 继承信息对象
   */
  private static analyzeInheritanceInfo(cls: ClassDeclaration | InterfaceDeclaration): InheritanceInfo {
    const heritageClaus = cls.getHeritageClauses();
    Logger.debug(
      `分析类的继承信息: ${cls.getName()} ${heritageClaus.length} ${heritageClaus.map(c => c.getText()).join(',')}`);
    for (const clause of heritageClaus) {
      const token = clause.getToken();
      // 接口实现
      if (token !== SyntaxKind.ExtendsKeyword) {
        continue;
      }
      const typeNode = clause.getTypeNodes()[0]; // 继承关系只能继承一个类或者接口

      if (this.isExactISendableInterface(typeNode)) {
        // TODO: 暂时无法分析sdk中的类型, 暂时判断继承了 `lang.ISendable` 的时候, 直接放行
        return { isInherited: false };
      }

      const className = typeNode.getExpression().getText();
      const args = typeNode.getTypeArguments();
      Logger.debug(`继承信息: text: ${className} getTypeArguments: ${args.map(type => type.getText()).join(', ')}`);

      // 使用 findDefinition 获取完整的类型依赖信息（包含跨模块信息）
      const typeDependency = CustomTypeAnalyzer.getInstance().findDefinition(className, cls.getSourceFile());
      if (!typeDependency || !typeDependency.details) {
        throw new CustomError(`class ${className} decl does not exist ${cls.getName()} implement ${className}`,
          ErrorCodes.CLASS_DECLARATION_NOT_FOUND);
      }

      // 检查是否是跨模块
      const isCrossModule = typeDependency.source.type === 'cross-module';
      const crossModuleImportPath = isCrossModule ? typeDependency.importPath : undefined;

      const classDecl = CustomTypeAnalyzer.getInstance().findClassDeclFromClassName(className, cls.getSourceFile());
      if (!classDecl) {
        throw new CustomError(`class ${className} decl does not exist ${cls.getName()} implement ${className}`,
          ErrorCodes.CLASS_DECLARATION_NOT_FOUND);
      }

      if (classDecl instanceof InterfaceDeclaration) {
        const baseClassAnalysis = this.analyzeInterface(classDecl);
        return {
          isInherited: true,
          baseClassAnalysis,
          genericTypeArguments: args,
          isCrossModule,
          crossModuleImportPath
        };
      } else {
        const baseClassAnalysis = this.analyzeClass(classDecl);
        return {
          isInherited: true,
          baseClassAnalysis,
          genericTypeArguments: args,
          isCrossModule,
          crossModuleImportPath
        };
      }

    }
    return { isInherited: false };
  }

  private static isExactISendableInterface(expression: ExpressionWithTypeArguments): boolean {
    const innerExpression = expression.getExpression();
    if (!innerExpression.isKind(SyntaxKind.PropertyAccessExpression)) {
      return false;
    }
    const iSendableAccessPaths = this.buildISendableAccessPaths(innerExpression.getSourceFile());
    return this.matchISendableAccessPaths(innerExpression, iSendableAccessPaths);
  }

  /**
   * 分析类的构造函数参数
   * @param classDecl 类声明
   * @param inheritanceInfo 继承信息
   * @returns 构造函数参数数组
   */
  private static analyzeConstructorParameters(
    classDecl: ClassDeclaration,
    inheritanceInfo?: InheritanceInfo
  ): ConstructorParam[] {
    // 1. 首先检查当前类是否有显式构造函数
    const constructors = classDecl.getConstructors();

    if (constructors.length > 0) {
      // 当前类有显式构造函数，直接分析
      return this.extractConstructorParams(constructors[0]);
    }

    // 2. 当前类没有显式构造函数，查找继承链
    if (inheritanceInfo && inheritanceInfo.isInherited) {
      const baseClassAnalysis = inheritanceInfo.baseClassAnalysis as ClassAnalysis;
      // 递归查找父类的构造函数
      return this.analyzeConstructorParameters(
        baseClassAnalysis.originalClass!,
        baseClassAnalysis.inheritance
      );
    }

    // 3. 整个继承链都没有构造函数，返回空数组
    return [];
  }

  /**
   * 分析类自身的属性
   * @param cls 类声明
   * @param constructorParams 构造函数参数
   * @param genericParameters 泛型参数
   * @returns 属性分析数组
   */
  private static analyzeOwnProperties(
    cls: ClassDeclaration | InterfaceDeclaration,
    constructorParams: ConstructorParam[],
    genericParameters: string[],
    decoratorsAnalyzer: SerialDecoratorsAnalyzer
  ): PropertyAnalysis[] {
    const ownProperties: PropertyAnalysis[] = [];
    const props = cls.getProperties();
    for (const prop of props) {
      const propertyAnalysis: PropertyAnalysis = this.createPropertyAnalysis(
        prop,
        constructorParams,
        genericParameters,
        decoratorsAnalyzer
      );

      this.checkUnknownType(cls, prop, propertyAnalysis);
      ownProperties.push(propertyAnalysis);
    }
    return ownProperties;
  }

  private static checkUnknownType(
    cls: ClassDeclaration | InterfaceDeclaration,
    prop: PropertyDeclaration | PropertySignature,
    propertyAnalysis: PropertyAnalysis
  ): void {
    if (propertyAnalysis.type.kind !== PropertyKind.UNKNOWN) {
      return;
    }

    const hasTransient = propertyAnalysis.decorators?.isTransient;
    const hasCustomSerializer = !!propertyAnalysis.decorators?.with;

    if (hasTransient || hasCustomSerializer) {
      return;
    }

    if (prop instanceof PropertyDeclaration) {
      // 未知类型且没有 @Transient 或自定义序列化器，抛出清晰错误
      throw new CustomError(
        `不支持的类型 '${propertyAnalysis.type.sourceText}' 用于属性 '${propertyAnalysis.name
        }' (类: ${cls.getName()})。\n` +
        `请选择以下任一解决方案：\n` +
        `  1. 添加 @Transient() 跳过序列化（属性仍会参与 Sendable 转换和对象拷贝）：\n` +
        `     @Transient()\n` +
        `     ${propertyAnalysis.name}: ${propertyAnalysis.type.sourceText};\n\n` +
        `  2. 添加 @Serializable({with: CustomSerializer}) 指定自定义序列化器：\n` +
        `     @Serializable({with: DateSerializer.INSTANCE})\n` +
        `     ${propertyAnalysis.name}: ${propertyAnalysis.type.sourceText};`,
        ErrorCodes.TYPE_NOT_SUPPORT
      );
    } else {
      // 未知类型且没有 @Transient 或自定义序列化器，抛出清晰错误
      throw new CustomError(
        `不支持的类型 '${propertyAnalysis.type.sourceText}' 用于属性 '${propertyAnalysis.name}' (接口: ${cls.getName()})`,
        ErrorCodes.TYPE_NOT_SUPPORT
      );
    }
  }

  /**
   * 对属性进行分类，区分继承属性、重写属性和自有属性
   * @param ownProperties 自有属性数组
   * @param inheritance 继承信息
   * @param currentClassGenericParams 当前类的泛型参数列表
   * @returns 分类后的属性对象
   */
  private static classifyProperties(
    ownProperties: PropertyAnalysis[],
    inheritance: InheritanceInfo,
    currentClassGenericParams: string[] = []
  ): {
    inheritedProperties: PropertyAnalysis[];
    overriddenProperties: PropertyAnalysis[];
    properties: PropertyAnalysis[];
  } {
    // early return: 没有继承，所有属性都是自有属性
    if (!inheritance.isInherited || !inheritance.baseClassAnalysis) {
      return {
        inheritedProperties: [],
        overriddenProperties: [],
        properties: [...ownProperties]
      };
    }

    // 递归收集所有祖先属性 - 传递泛型参数进行替换
    const allAncestorProperties = this.collectAllAncestorProperties(
      inheritance.baseClassAnalysis,
      inheritance.genericTypeArguments || [],
      currentClassGenericParams
    );

    return this.buildPropertyClassification(ownProperties, allAncestorProperties);
  }

  /**
   * 根据自有属性和祖先属性构建属性分类结果
   * @param ownProperties 自有属性数组
   * @param allAncestorProperties 所有祖先属性数组
   * @returns 分类后的属性对象
   */
  private static buildPropertyClassification(
    ownProperties: PropertyAnalysis[],
    allAncestorProperties: PropertyAnalysis[]
  ): {
    inheritedProperties: PropertyAnalysis[];
    overriddenProperties: PropertyAnalysis[];
    properties: PropertyAnalysis[];
  } {
    // 构建自有属性名称集合，用于快速查找重写
    const ownPropertyNames = new Set(ownProperties.map((prop) => prop.name));

    // 分类祖先属性：过滤出被继承的（未被重写的）
    const inheritedProperties = allAncestorProperties.filter(
      (ancestorProp) => !ownPropertyNames.has(ancestorProp.name)
    );

    // 确定当前类中的重写属性
    const overriddenProperties = ownProperties.filter((prop) => {
      return allAncestorProperties.some((ancestorProp) => ancestorProp.name === prop.name);
    });

    // 合并最终属性：继承的 + 当前类的（重写优先）
    const properties = [...inheritedProperties, ...ownProperties];

    return { inheritedProperties, overriddenProperties, properties };
  }

  /**
   * 递归收集所有祖先类的属性，并进行泛型替换
   * @param classAnalysis 类分析结果
   * @param childGenericArguments 子类泛型参数
   * @param currentClassGenericParams 当前类的泛型参数列表
   * @returns 所有祖先属性数组
   */
  private static collectAllAncestorProperties(
    classAnalysis: ClassAnalysis | InterfaceAnalysis,
    childGenericArguments: TypeNode[] = [],
    currentClassGenericParams: string[] = []
  ): PropertyAnalysis[] {
    const allProperties: PropertyAnalysis[] = [];

    // 1. 构建泛型替换映射
    const parentGenericParams = classAnalysis.generics.parameters || [];
    const genericMapping = GenericTypeSubstitutionUtil.buildGenericMapping(parentGenericParams, childGenericArguments);

    // 2. 对父类自有属性进行泛型替换
    const substitutedProperties = classAnalysis.ownProperties.map((property) => {
      return GenericTypeSubstitutionUtil.substitutePropertyType(property, genericMapping, currentClassGenericParams);
    });
    allProperties.push(...substitutedProperties);

    // 3. 递归处理更上层祖先
    this.collectAncestorPropertiesRecursively(
      classAnalysis, parentGenericParams, genericMapping, currentClassGenericParams, allProperties
    );

    return allProperties;
  }

  /**
   * 递归收集更上层祖先的属性
   * @param classAnalysis 当前类分析结果
   * @param parentGenericParams 父类泛型参数
   * @param genericMapping 泛型映射
   * @param currentClassGenericParams 当前类泛型参数列表
   * @param allProperties 属性收集数组
   */
  private static collectAncestorPropertiesRecursively(
    classAnalysis: ClassAnalysis | InterfaceAnalysis,
    parentGenericParams: string[],
    genericMapping: Map<string, TypeNode>,
    currentClassGenericParams: string[],
    allProperties: PropertyAnalysis[]
  ): void {
    // early return: 没有继承关系
    if (!classAnalysis.inheritance.isInherited || !classAnalysis.inheritance.baseClassAnalysis) {
      return;
    }

    // 解析父类的泛型参数，将泛型引用替换为具体类型
    const parentGenericTypeArgs = classAnalysis.inheritance.genericTypeArguments || [];
    const resolvedParentGenericArgs = this.resolveGenericTypeArgs(
      parentGenericTypeArgs, parentGenericParams, genericMapping
    );

    Logger.debug(
      `[CollectAncestors] Resolved parent generic args: ${resolvedParentGenericArgs.map(a => a.getText()).join(', ')}`);

    const ancestorProperties = this.collectAllAncestorProperties(
      classAnalysis.inheritance.baseClassAnalysis,
      resolvedParentGenericArgs,
      currentClassGenericParams
    );
    allProperties.push(...ancestorProperties);
  }

  /**
   * 解析泛型类型参数，将泛型引用替换为具体类型
   * @param typeArgs 类型参数数组
   * @param parentGenericParams 父类泛型参数
   * @param genericMapping 泛型映射
   * @returns 解析后的类型参数数组
   */
  private static resolveGenericTypeArgs(
    typeArgs: TypeNode[],
    parentGenericParams: string[],
    genericMapping: Map<string, TypeNode>
  ): TypeNode[] {
    return typeArgs.map(typeArg => {
      // 解析类型参数为 TypeStructure
      const typeStructure = TypeHandlerRegistry.getInstance().parseType(typeArg, {
        depth: 0,
        genericParams: parentGenericParams
      });

      // 如果是泛型引用，进行替换
      if (typeStructure.kind === PropertyKind.GENERIC && genericMapping.has(typeStructure.sourceText)) {
        return genericMapping.get(typeStructure.sourceText)!;
      }

      // 否则保持原样
      return typeArg;
    });
  }

  /**
   * 提取构造函数参数信息
   * @param constructor 构造函数声明
   * @returns 构造函数参数数组
   */
  private static extractConstructorParams(constructor: ConstructorDeclaration): ConstructorParam[] {
    const parameters: ConstructorParam[] = [];

    for (const param of constructor.getParameters()) {
      parameters.push({
        name: param.getName(),
        type: param.getTypeNodeOrThrow().getText(),
        isOptional: param.hasQuestionToken(),
        defaultValue: param.hasInitializer() ? param.getInitializerOrThrow().getText() : undefined
      });
    }

    return parameters;
  }

  /**
   * 创建属性分析对象
   * @param prop 属性声明
   * @param constructorParams 构造函数参数
   * @param genericParameters 泛型参数
   * @returns 属性分析对象
   */
  private static createPropertyAnalysis(
    prop: PropertyDeclaration | PropertySignature,
    constructorParams: ConstructorParam[],
    genericParameters: string[],
    decoratorsAnalyzer: SerialDecoratorsAnalyzer
  ): PropertyAnalysis {
    const name = prop.getName();
    const typeNode = this.getTypeNode(prop);
    const type = TypeHandlerRegistry.getInstance().parseType(typeNode, { genericParams: genericParameters, depth: 0 });
    type.isOptional = prop.hasQuestionToken();

    const defaultValue = prop instanceof PropertyDeclaration ?
      this.analyzeDefaultValue(prop, constructorParams) : undefined;
    const decorators = prop instanceof PropertyDeclaration ? decoratorsAnalyzer.analyzeProperty(prop) : undefined;
    const visibility = this.getPropertyVisibility(prop);

    const constructorParam = constructorParams.find((param) => param.name === name);
    const isMust = this.calculateIsMust(prop, type, constructorParam, decorators, defaultValue);

    if (decorators?.isTransient && constructorParam) {
      this.validateTransientConstructorParam(name, constructorParam);
    }

    return {
      name,
      defaultValue,
      decorators,
      type,
      isMust,
      visibility
    };
  }

  private static getTypeNode(prop: PropertyDeclaration | PropertySignature): TypeNode {
    let typeNode = prop.getTypeNode();
    if (!typeNode) {
      typeNode = this.analyzePropertyType(prop);
    }
    if (!typeNode) {
      throw new CustomError(`无法分析属性 '${prop.getName()}' 的类型。请检查属性声明。`, ErrorCodes.TYPE_NOT_SUPPORT);
    }
    return typeNode;
  }

  private static getPropertyVisibility(prop: PropertyDeclaration | PropertySignature): PropertyVisibility {
    if (prop.hasModifier(SyntaxKind.PrivateKeyword)) {
      return PropertyVisibility.PRIVATE;
    }
    if (prop.hasModifier(SyntaxKind.ProtectedKeyword)) {
      return PropertyVisibility.PROTECTED;
    }
    return PropertyVisibility.PUBLIC;
  }

  private static calculateIsMust(
    prop: PropertyDeclaration | PropertySignature,
    type: TypeStructure,
    constructorParam: ConstructorParam | undefined,
    decorators: PropertyDecorators | undefined,
    defaultValue: string | undefined
  ): boolean {
    if (constructorParam) {
      const isParamOptional = constructorParam.isOptional ||
        constructorParam.defaultValue !== undefined ||
        this.hasUndefinedInUnion(constructorParam.type);
      return !isParamOptional;
    }
    return decorators?.isRequired || !this.isOptional(prop, defaultValue, type);
  }

  private static validateTransientConstructorParam(name: string, constructorParam: ConstructorParam): void {
    const isParamOptional = constructorParam.isOptional ||
      constructorParam.defaultValue !== undefined ||
      this.hasUndefinedInUnion(constructorParam.type);

    if (!isParamOptional) {
      throw new CustomError(
        `@Transient 属性 '${name}' 的构造函数参数必须是可选的或有默认值。\n` +
        `因为 @Transient 属性不参与序列化，反序列化时无法从外部数据获取值。\n` +
        `请修改构造函数参数为以下任一形式：\n` +
        `  1. 可选参数: constructor(..., ${name}?: ${constructorParam.type})\n` +
        `  2. 带默认值: constructor(..., ${name}: ${constructorParam.type} = defaultValue)`,
        ErrorCodes.TRANSIENT_ATTR_OPTIONAL
      );
    }
  }

  private static analyzePropertyType(prop: PropertyDeclaration | PropertySignature): TypeNode | undefined {
    const name = prop.getName();
    let typeNode = prop.getTypeNode();

    // 如果已经能获取到类型节点，则直接返回
    if (typeNode) {
      return typeNode;
    }

    Logger.warn(`无法获取属性${name}的类型，使用typeChecker方式获取类型`);
    let type = TsMorphUtil.getTypeChecker().getTypeAtLocation(prop);
    let typeText = type.getText();

    Logger.warn(`typeChecker方式获取类型: ${typeText} `);

    // 处理 import('...').Type 格式
    typeText = this.simplifyImportType(typeText);

    // 如果类型是 any，尝试通过初始化器获取更具体的类型
    if (typeText === 'any') {
      const result = this.getTypeFromInitializer(prop, name);
      if (result) {
        return result;
      }
    }

    // 如果仍然无法确定类型，则抛出异常
    if (typeText === 'any') {
      throw new CustomError(`无法获取属性${name}的类型，需要显示声明`, ErrorCodes.TYPE_NOT_SUPPORT);
    }

    Logger.info(`使用typeChecker方式获取类型成功: ${typeText}`);
    prop.setType(typeText);
    return prop.getTypeNode();
  }

  /**
   * 简化 import('...').Type 格式的类型名称
   * @param typeText 完整的类型文本
   * @returns 简化后的类型名称
   */
  private static simplifyImportType(typeText: string): string {
    // 匹配 import('...').Type 或 import("...").Type 模式
    const importPattern = /import\s*\(\s*['"][^'"]*['"]\s*\)\.(.+)/;
    const match = typeText.match(importPattern);

    if (match) {
      // 返回简化后的类型名称
      return match[1];
    }

    // 如果不是 import 形式，返回原类型名
    return typeText;
  }

  private static getTypeFromInitializer(prop: PropertyDeclaration | PropertySignature,
    propName: string): TypeNode | undefined {
    const initializer = prop.getInitializer();
    if (!initializer) {
      return undefined;
    }

    Logger.warn(`无法获取属性${propName}的类型，使用初始化器获取类型: ${initializer.getText()}`);
    const initializerType = TsMorphUtil.getTypeChecker().getTypeAtLocation(initializer);
    let typeText = initializerType.getText();
    Logger.warn(`使用初始化器获取类型: ${typeText}`);

    if (typeText !== 'any') {
      prop.setType(typeText);
      return prop.getTypeNode();
    }


    if (initializer.getKind() !== SyntaxKind.NewExpression) {
      return undefined;
    }

    const newExpression = initializer as NewExpression;
    const expression = newExpression.getExpression();
    if (!expression) {
      return undefined;
    }

    const exprText = expression.getText();
    const supportedTypes = ['Map', 'Set', 'WeakMap', 'WeakSet', 'Array', 'Object', 'ArrayList', 'HashMap', 'HashSet',
      'LinkedList', 'Decimal', 'List'];

    if (!supportedTypes.includes(exprText)) {
      return undefined;
    }

    // 获取完整的类型参数信息
    const typeArgs = newExpression.getTypeArguments();
    if (typeArgs.length > 0) {
      typeText = `${exprText}<${typeArgs.map(arg => arg.getText()).join(', ')}>`;
    } else {
      typeText = exprText;
    }

    prop.setType(typeText);
    return prop.getTypeNode();
  }

  /**
   * 判断属性是否为可选属性
   * @param node 属性声明节点
   * @param defaultValue 默认值
   * @param type 类型结构
   * @returns 是否为可选属性
   */
  private static isOptional(node: PropertyDeclaration | PropertySignature, defaultValue: string | undefined,
    type: TypeStructure): boolean {
    // 1. 语法上带 ?（prop?: T, param?: T）
    if (node.hasQuestionToken()) {
      return true;
    }

    // 2. 有默认值（不管是定义属性声明的还是构造函数形参中定义的）
    if (defaultValue !== undefined) {
      return true;
    }

    // 3. 类型是undefined或者是 T | undefined
    if (type.kind === PropertyKind.UNDEFINED || type.kind === PropertyKind.OPTIONAL) {
      return true;
    }

    // 4. 联合类型判断
    if (
      type.kind === PropertyKind.UNION &&
      type.unionDetails &&
      type.unionDetails.some((member) => member.kind === PropertyKind.UNDEFINED)
    ) {
      return true;
    }

    return false;
  }

  /**
   * 分析属性的默认值
   * @param prop 属性声明
   * @param constructorParams 构造函数参数
   * @returns 默认值字符串
   */
  private static analyzeDefaultValue(
    prop: PropertyDeclaration,
    constructorParams: ConstructorParam[]
  ): string | undefined {
    // 1. 优先构造函数默认值
    const param = constructorParams.find((item) => item.name === prop.getName());
    if (param && param.defaultValue) {
      return param.defaultValue;
    }

    // 2. 声明的默认值
    if (prop.hasInitializer()) {
      return prop.getInitializerOrThrow().getText();
    }

    return undefined;
  }

  /**
   * 检查类型字符串是否包含undefined作为联合类型成员
   * @param typeText 类型字符串
   * @returns 是否包含undefined作为联合类型成员
   */
  private static hasUndefinedInUnion(typeText: string): boolean {
    // 移除所有空白字符
    const normalized = typeText.replace(/\s/g, '');

    // 如果类型字符串本身就是undefined
    if (normalized === 'undefined') {
      return true;
    }

    // 分割联合类型，但要考虑泛型中的嵌套
    const parts = this.splitUnionType(normalized);

    // 检查是否有部分恰好是undefined
    return parts.some(part => part === 'undefined');
  }

  /**
   * 分割联合类型，考虑泛型、数组、括号等嵌套结构
   * @param typeText 标准化后的类型字符串（无空格）
   * @returns 联合类型的各个部分
   */
  private static splitUnionType(typeText: string): string[] {
    const parts: string[] = [];
    let current = '';
    let depth = 0; // 跟踪<>、[]、()的嵌套深度

    for (let i = 0; i < typeText.length; i++) {
      const char = typeText[i];

      if (char === '<' || char === '[' || char === '(') {
        depth++;
        current += char;
      } else if (char === '>' || char === ']' || char === ')') {
        depth--;
        current += char;
      } else if (char === '|' && depth === 0) {
        // 只在顶层分割联合类型
        if (current) {
          parts.push(current);
          current = '';
        }
      } else {
        current += char;
      }
    }

    if (current) {
      parts.push(current);
    }

    return parts;
  }
}