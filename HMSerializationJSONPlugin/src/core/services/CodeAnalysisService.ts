/**
 * CodeAnalysisService.ts - 核心代码分析服务
 *
 * 从现有的CodeAnalysisTask中提取的纯业务逻辑，完全环境无关
 * 负责分析TypeScript源文件中的@Serializable类和相关装饰器
 *
 * @version 1.0.0
 * @since 2025-08-22
 */

import { ClassDeclaration, Decorator, ModuleKind, Project, PropertyDeclaration, ScriptTarget, SourceFile, SyntaxKind } from 'ts-morph'
import { EnhancedAnalysisResult, EnhancedPropertyInfo, SerializableOptions } from '../types/AnalysisTypes'
import { DecoratorConstants } from '../constants'
import { TypeAnalyzer, Logger } from '../utils'

/**
 * 代码分析服务
 *
 * 核心职责：
 * 1. 分析TypeScript源文件中的@Serializable类
 * 2. 提取序列化相关的装饰器信息
 * 3. 分析类属性和构造函数信息
 * 4. 生成完整的分析结果
 *
 * 特点：
 * - 完全环境无关，不依赖特定的构建环境
 * - 纯函数式设计，便于测试和复用
 * - 详细的错误处理和统计信息
 */
export class CodeAnalysisService {
  private readonly project: Project
  private readonly typeAnalyzer: TypeAnalyzer

  constructor() {
    // 初始化TypeScript项目，使用标准的编译选项
    this.project = new Project({
      compilerOptions: {
        target: ScriptTarget.ES2021,
        module: ModuleKind.ES2022,
        strict: true
      }
    })
    this.typeAnalyzer = new TypeAnalyzer()
  }

  /**
   * 分析指定的源文件列表
   *
   * 这是核心的分析方法，替代原有的环境依赖调用
   *
   * @param scanFiles 源文件绝对路径数组
   * @returns 分析结果映射（类名 -> 分析结果）
   */
  analyzeFiles(scanFiles: string[]): Map<string, EnhancedAnalysisResult> {
    const analysisResults = new Map<string, EnhancedAnalysisResult>()

    Logger.info(`开始分析 ${scanFiles.length} 个源文件`)

    // 批量添加源文件到项目中
    const sourceFiles = this.project.addSourceFilesAtPaths(scanFiles)

    // 逐个分析源文件
    for (const sourceFile of sourceFiles) {
      const fileResults = this.analyzeSourceFile(sourceFile)

      // 将文件的分析结果合并到总结果中
      fileResults.forEach((result, className) => {
        analysisResults.set(className, result)
      })
    }
    Logger.info(`分析完成，发现 ${analysisResults.size} 个@Serializable类`)
    return analysisResults
  }

  /**
   * 分析单个源文件
   *
   * @param sourceFile ts-morph的SourceFile对象
   * @returns 该文件中发现的分析结果
   */
  private analyzeSourceFile(sourceFile: SourceFile): Map<string, EnhancedAnalysisResult> {
    const fileResults = new Map<string, EnhancedAnalysisResult>()
    const classes = sourceFile.getClasses()

    for (const cls of classes) {
      const analysisResult = this.analyzeClass(cls)
      if (analysisResult) {
        fileResults.set(analysisResult.classNames, analysisResult)
      }
    }

    return fileResults
  }

  /**
   * 分析类声明
   *
   * 检查类是否有@Serializable装饰器，如果有则进行完整分析
   *
   * @param cls ts-morph的ClassDeclaration对象
   * @returns 分析结果，如果不是@Serializable类则返回null
   */
  private analyzeClass(cls: ClassDeclaration): EnhancedAnalysisResult | null {
    const decorators = cls.getDecorators()

    for (const decorator of decorators) {
      if (decorator.getName() === DecoratorConstants.SERIALIZABLE) {
        // 找到@Serializable装饰器，开始分析
        const analysisResult = this.createAnalysisResult(cls)

        // 解析@Serializable注解的参数
        const serializableOptions = this.parseSerializableOptions(decorator)
        analysisResult.serializableOptions = serializableOptions

        // 分析类的属性
        this.analyzeClassProperties(cls, analysisResult)

        return analysisResult
      }
    }

    // 没有@Serializable装饰器，跳过
    return null
  }

  /**
   * 创建分析结果对象
   *
   * @param cls 类声明
   * @returns 初始化的分析结果对象
   */
  private createAnalysisResult(cls: ClassDeclaration): EnhancedAnalysisResult {
    const className = cls.getName()
    if (!className) {
      throw new Error(`Class name is undefined in ${cls.getSourceFile().getFilePath()}`)
    }

    // 分析构造函数
    const constructorInfo = this.typeAnalyzer.analyzeConstructor(cls)

    return {
      classNames: className,
      requiredNames: [],
      transientNames: [],
      serialNameMap: new Map(),
      sourceFilePathAbs: cls.getSourceFile().getFilePath(),
      properties: [],
      hasConstructor: constructorInfo.hasConstructor,
      constructorParams: constructorInfo.constructorParams
    }
  }

  /**
   * 分析类的属性
   *
   * @param cls 类声明
   * @param analysisResult 分析结果对象（会被修改）
   */
  private analyzeClassProperties(cls: ClassDeclaration, analysisResult: EnhancedAnalysisResult): void {
    const props = cls.getProperties()

    for (const prop of props) {
      // 使用TypeAnalyzer分析属性类型
      const propertyInfo = this.typeAnalyzer.analyzeProperty(prop)

      // 解析装饰器并更新属性信息
      this.analyzePropertyDecorators(prop, analysisResult, propertyInfo)

      // 添加到结果中
      analysisResult.properties.push(propertyInfo)
    }
  }

  /**
   * 分析属性的装饰器
   *
   * @param prop 属性声明
   * @param analysisResult 分析结果对象（会被修改）
   * @param propertyInfo 属性信息对象（会被修改）
   */
  private analyzePropertyDecorators(prop: PropertyDeclaration, analysisResult: EnhancedAnalysisResult, propertyInfo: EnhancedPropertyInfo): void {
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

  /**
   * 解析@SerialName装饰器的参数
   *
   * 支持@SerialName({ name: 'value' })形式
   *
   * @param decorator 装饰器对象
   * @returns 序列化名称，解析失败返回null
   */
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

  /**
   * 解析@Serializable装饰器的参数
   *
   * 支持@Serializable({ generateSendable: true })形式
   *
   * @param decorator 装饰器对象
   * @returns 序列化选项，解析失败返回undefined
   */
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
          }
        }
      }

      return Object.keys(options).length > 0 ? options : undefined
    }

    return undefined
  }

  /**
   * 清理资源
   *
   * 清理ts-morph项目资源，避免内存泄漏
   */
  dispose(): void {
    Logger.debug('开始清理 CodeAnalysisService 资源')

    // 清理项目资源
    const sourceFiles = this.project.getSourceFiles()
    sourceFiles.forEach(sourceFile => {
      this.project.removeSourceFile(sourceFile)
    })

    Logger.debug(`已清理 ${sourceFiles.length} 个源文件资源`)
  }
}
