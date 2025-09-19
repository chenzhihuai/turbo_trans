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

import { ClassDeclaration, Decorator, ModuleKind, Project,
  PropertyDeclaration, ScriptTarget, SyntaxKind} from 'ts-morph';
import { Logger } from '../../logger/Logger';
import { DecoratorConstants } from '../../constants';
import { TypeAnalyzer } from './analyzers/TypeAnalyzer';
import { InheritanceAnalyzer } from './analyzers/InheritanceAnalyzer';
import { AnalysisResult, PropertyInfo, SerializableOptions, DeserializationMode } from '../../Types';

/**
 * CodeAnalysisService - 代码分析服务
 * 
 * 统一的代码分析入口，负责：
 * - 装饰器解析
 * - 类型分析
 * - 继承关系分析
 * - 构造函数分析
 * - 泛型分析
 * - 生成元数据分析
 */
export class CodeAnalysisService {
  private readonly project: Project
  private readonly typeAnalyzer: TypeAnalyzer
  private readonly inheritanceAnalyzer: InheritanceAnalyzer

  constructor() {
    // 初始化TypeScript项目，使用标准的编译选项
    this.project = new Project({
      compilerOptions: {
        target: ScriptTarget.ES2021,
        module: ModuleKind.ES2022,
        strict: true
      }
    })
    this.typeAnalyzer = new TypeAnalyzer(this.project)
    this.inheritanceAnalyzer = new InheritanceAnalyzer(this.project, this.typeAnalyzer)
    Logger.debug(`CodeAnalysisService: 初始化完成`)
  }

  analyzeFile(filePath: string): AnalysisResult[] {
    Logger.debug(`开始分析文件: ${filePath}`)

    const sourceFile = this.project.addSourceFileAtPath(filePath)
    const classes = sourceFile.getClasses()
    const results: AnalysisResult[] = []

    for (const cls of classes) {
      const analysisResult = this.analyzeClass(cls)
      if (analysisResult) {
        results.push(analysisResult)
      } else {
        Logger.debug(`${cls.getName()}无@Serializable装饰器，跳过分析`)
      }
    }

    Logger.debug(`文件分析完成: ${filePath}, 发现 ${results.length} 个@Serializable类`)

    return results
  }

  private analyzeClass(cls: ClassDeclaration): AnalysisResult | null {
    const decorators = cls.getDecorators()

    for (const decorator of decorators) {
      if (decorator.getName() === DecoratorConstants.SERIALIZABLE) {
        // 找到@Serializable装饰器，开始分析
        const analysisResult = this.createAnalysisResult(cls)

        // 解析@Serializable注解的参数
        analysisResult.serializableOptions = this.parseSerializableOptions(decorator);

        // 分析类的属性
        this.analyzeClassProperties(cls, analysisResult)

        return analysisResult
      }
    }

    // 没有@Serializable装饰器，跳过
    return null
  }

  private createAnalysisResult(cls: ClassDeclaration): AnalysisResult {
    const className = cls.getNameOrThrow(`Class name is undefined in ${cls.getSourceFile().getFilePath()}`)

    // 分析构造函数
    const constructorParams = this.typeAnalyzer.analyzeConstructorParameters(cls);

    // 分析继承信息
    const inheritanceInfo = this.inheritanceAnalyzer.analyzeInheritanceInfo(cls);

    return {
      className: className,
      requiredNames: [],
      transientNames: [],
      serialNameMap: new Map(),
      sourceFilePathAbs: cls.getSourceFile().getFilePath(),
      properties: [],
      hasConstructor: constructorParams.length > 0,
      constructorParams,
      originalClass: cls, // 保存原始类声明引用
      inheritanceInfo: inheritanceInfo, // 添加继承信息
      isGenericClass(): boolean {
        if (!this.originalClass) {
          return false;
        }
        const typeParameters = this.originalClass.getTypeParameters();
        return typeParameters.length > 0;
      },
      getGenericParameters(): string[] {
        if (!this.originalClass) {
          return [];
        }
        return this.originalClass.getTypeParameters().map(tp => tp.getName());
      }
    }
  }

  private analyzeClassProperties(cls: ClassDeclaration, analysisResult: AnalysisResult): void {
    // 1. 首先分析父类属性（如果有继承）
    if (analysisResult.inheritanceInfo?.isInherited) {
      const parentProperties = this.inheritanceAnalyzer.analyzeAndMergeParentProperties(
        analysisResult.inheritanceInfo, 
        analysisResult.originalClass!
      );
      
      if (parentProperties.length > 0) {
        Logger.debug(`收集到 ${parentProperties.length} 个继承链属性: ${parentProperties.map(p => p.name).join(', ')}`);
        
        // 将所有父类属性添加到当前类属性列表的开头（保持继承顺序：Root -> Parent -> Child -> Current）
        analysisResult.properties.unshift(...parentProperties);
      }
    }

    // 2. 设置泛型参数上下文
    const genericParams = analysisResult.getGenericParameters();
    this.typeAnalyzer.setGenericParameters(genericParams);

    // 3. 分析当前类的属性
    const props = cls.getProperties()

    // 使用TypeAnalyzer分析当前类的所有属性
    const currentClassProperties = this.typeAnalyzer.analyzeClassProperties(cls);

    // 分析装饰器并更新当前类属性信息，同时进行增强分析
    for (const prop of props) {
      const propertyInfo = currentClassProperties.find(p => p.name === prop.getName());
      if (propertyInfo) {
        // 解析装饰器并更新属性信息
        this.analyzePropertyDecorators(prop, analysisResult, propertyInfo);

        // 添加到结果中
        analysisResult.properties.push(propertyInfo);
      }
    }
  }

  private analyzePropertyDecorators(prop: PropertyDeclaration, analysisResult: AnalysisResult, propertyInfo: PropertyInfo): void {
    const decorators = prop.getDecorators()

    decorators.forEach(decorator => {
      const name = decorator.getName()
      const propName = prop.getName()!

      switch (name) {
        case DecoratorConstants.SERIAL_NAME:
          const serialName = this.parseSerialNameOptions(decorator)
          if (serialName) {
            analysisResult.serialNameMap.set(propName, serialName)
            propertyInfo.serialName = serialName
          }
          break

        case DecoratorConstants.REQUIRED:
          analysisResult.requiredNames.push(propName)
          propertyInfo.isRequired = true
          break

        case DecoratorConstants.TRANSIENT:
          analysisResult.transientNames.push(propName)
          propertyInfo.isTransient = true
          break

        default:
          // 忽略未知装饰器
          break
      }
    })
  }

  private parseSerialNameOptions(decorator: Decorator): string | null {
    try {
      const args = decorator.getArguments()
      if (args.length === 0) {
        return null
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

      return null
    } catch (error) {
      Logger.warn(`解析@SerialName装饰器失败: ${error}`)
      return null
    }
  }

  private parseSerializableOptions(decorator: Decorator): SerializableOptions | undefined {
    const args = decorator.getArguments()
    if (args.length === 0) {
      return undefined
    }

    const firstArg = args[0]

    // 处理对象形式：@Serializable({ generateSendable: true })
    if (firstArg.getKind() === SyntaxKind.ObjectLiteralExpression) {
      const options: SerializableOptions = {}
      const properties = firstArg.asKindOrThrow(SyntaxKind.ObjectLiteralExpression).getProperties()

      for (const prop of properties) {
        if (prop.getKind() === SyntaxKind.PropertyAssignment) {
          const propAssignment = prop.asKindOrThrow(SyntaxKind.PropertyAssignment)
          const propertyName = propAssignment.getName()
          const initializer = propAssignment.getInitializer()

          if (propertyName === 'generateSendable' && initializer) {
            if (initializer.getKind() === SyntaxKind.TrueKeyword) {
              options.generateSendable = true
            } else if (initializer.getKind() === SyntaxKind.FalseKeyword) {
              options.generateSendable = false
            }
          } else if (propertyName === 'with' && initializer) {
            // 处理 with 参数，存储完整的表达式文本
            options.with = initializer.getText();
          } else if (propertyName === 'deserializationMode' && initializer) {
            // 处理 deserializationMode 参数：'coarse' | 'precise'
            const modeText = initializer.getText().replace(/['"]/g, ''); // 去掉引号
            if (modeText === DeserializationMode.COARSE || modeText === DeserializationMode.PRECISE) {
              options.deserializationMode = modeText as DeserializationMode;
            }
          }
        }
      }

      return Object.keys(options).length > 0 ? options : undefined
    }

    return undefined
  }

  // ============= 增强分析方法 =============
  // 注：增强分析现已整合到 TypeAnalyzer 中，避免重复分析

  dispose(): void {
    // 清理项目资源
    const sourceFiles = this.project.getSourceFiles()
    sourceFiles.forEach(sourceFile => {
      this.project.removeSourceFile(sourceFile)
    })
  }
}