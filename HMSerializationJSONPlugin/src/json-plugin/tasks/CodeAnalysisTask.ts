import { ClassDeclaration, Decorator, Project, PropertyDeclaration, ScriptTarget, SourceFile, SyntaxKind, Type } from 'ts-morph'
import { AbstractTask, ITargetContext } from '../../framework'
import { TaskConstants } from '../constants/TaskConstants'
import { DecoratorConstants } from '../constants/DecoratorConstants'
import { EnhancedAnalysisResult, EnhancedPropertyInfo, SerializableOptions } from '../type'
import { TypeAnalyzer } from '../utils/TypeAnalyzer'

/**
 * 代码分析任务
 * 负责内容：
 *  1. 分析代码结构
 *  2. 提取序列化信息
 */
export class CodeAnalysisTask extends AbstractTask {
  readonly taskName: string = TaskConstants.CODE_ANALYSIS_TASK
  readonly dependencies: string[] = []
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]

  private readonly project: Project = new Project({ compilerOptions: { target: ScriptTarget.ES2021 } })
  private readonly analysisResults: Map<string, EnhancedAnalysisResult> = new Map()
  private readonly typeAnalyzer: TypeAnalyzer = new TypeAnalyzer()

  run(context: ITargetContext): void {
    const scanFiles = context.getCurrentTargetScanFiles()
    const sourceFiles = this.project.addSourceFilesAtPaths(scanFiles)
    sourceFiles.forEach(sourceFile => this.analyzeSourceFile(sourceFile))

    // 将分析结果写入上下文，供后续任务使用
    context.setTaskData('analysisResults', this.analysisResults)
  }

  /**
   * 分析源文件中的类
   */
  private analyzeSourceFile(sourceFile: SourceFile): void {
    const classes = sourceFile.getClasses()
    classes.forEach(cls => this.analyzeClass(cls))
  }

  /**
   * 分析类的装饰器
   */
  private analyzeClass(cls: ClassDeclaration): void {
    const decorators = cls.getDecorators()
    decorators.forEach(decorator => {
      if (decorator.getName() === DecoratorConstants.SERIALIZABLE) {
        const analysisResult = this.createAnalysisResult(cls)
        
        // 解析 @Serializable 注解的参数
        const serializableOptions = this.parseSerializableOptions(decorator)
        analysisResult.serializableOptions = serializableOptions
        
        this.analyzeClassProperties(cls, analysisResult)
        this.analysisResults.set(analysisResult.classNames, analysisResult)
      }
    })
  }

  /**
   * 创建分析结果对象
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
   */
  private analyzeClassProperties(cls: ClassDeclaration, analysisResult: EnhancedAnalysisResult): void {
    const props = cls.getProperties()
    props.forEach(prop => {
      // 使用 TypeAnalyzer 分析属性
      const propertyInfo = this.typeAnalyzer.analyzeProperty(prop)
      
      // 解析装饰器并更新属性信息
      this.analyzePropertyDecorators(prop, analysisResult, propertyInfo)
      
      // 添加到结果中
      analysisResult.properties.push(propertyInfo)
    })
  }

  /**
   * 分析属性的装饰器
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
   * 解析 @SerialName 装饰器的参数
   * 支持 @SerialName({ name: 'value' }) 形式
   * 基于实际的 SerialNameOptions 接口定义
   */
  private parseSerialNameOptions(decorator: Decorator): string | null {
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
          const name = prop.asKindOrThrow(SyntaxKind.PropertyAssignment).getName()
          if (name === 'name') {
            const initializer = prop.asKindOrThrow(SyntaxKind.PropertyAssignment).getInitializer()
            if (initializer && initializer.getKind() === SyntaxKind.StringLiteral) {
              const stringLiteral = initializer.asKindOrThrow(SyntaxKind.StringLiteral)
              return stringLiteral.getLiteralValue()
            }
          }
        }
      }
    }

    return null
  }

  /**
   * 解析 @Serializable 装饰器的参数
   * 支持 @Serializable({ generateSendable: true }) 形式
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
}
