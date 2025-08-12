import { ClassDeclaration, Decorator, Project, PropertyDeclaration, ScriptTarget, SourceFile, SyntaxKind, Type } from 'ts-morph'
import { AbstractTask, ITargetContext } from '../../framework'
import { TaskConstants } from '../constants/TaskConstants'
import { DecoratorConstants } from '../constants/DecoratorConstants'

interface AnalysisResult {
  classNames: string
  requiredNames: string[]
  transientNames: string[]
  serialNameMap: Map<string, string>
  sourceFilePathAbs: string
  properties: Array<{
    name: string
    kind: 'string' | 'number' | 'boolean' | 'array' | 'object' | 'unknown'
    isOptional: boolean
  }>
}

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
  private readonly analysisResults: Map<string, AnalysisResult> = new Map()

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
        this.analyzeClassProperties(cls, analysisResult)
        this.analysisResults.set(analysisResult.classNames, analysisResult)
      }
    })
  }

  /**
   * 创建分析结果对象
   */
  private createAnalysisResult(cls: ClassDeclaration): AnalysisResult {
    return {
      classNames: cls.getName()!,
      requiredNames: [],
      transientNames: [],
      serialNameMap: new Map(),
      sourceFilePathAbs: cls.getSourceFile().getFilePath(),
      properties: []
    }
  }

  /**
   * 分析类的属性
   */
  private analyzeClassProperties(cls: ClassDeclaration, analysisResult: AnalysisResult): void {
    const props = cls.getProperties()
    props.forEach(prop => {
      // 收集基本属性信息
      const tsType: Type = prop.getType()
      const kind = tsType.isString() ? 'string'
        : tsType.isNumber() ? 'number'
        : tsType.isBoolean() ? 'boolean'
        : tsType.isArray() ? 'array'
        : tsType.isObject() ? 'object'
        : 'unknown'

      const isOptional = typeof (prop as any).hasQuestionToken === 'function'
        ? (prop as any).hasQuestionToken()
        : false

      analysisResult.properties.push({
        name: prop.getName(),
        kind,
        isOptional
      })

      // 解析装饰器
      this.analyzePropertyDecorators(prop, analysisResult)
    })
  }

  /**
   * 分析属性的装饰器
   */
  private analyzePropertyDecorators(prop: PropertyDeclaration, analysisResult: AnalysisResult): void {
    const decorators = prop.getDecorators()
    decorators.forEach(decorator => {
      const name = decorator.getName()
      const propName = prop.getName()!

      switch (name) {
        case DecoratorConstants.SERIAL_NAME:
          const serialName = this.parseSerialNameArgument(decorator)
          if (serialName) {
            analysisResult.serialNameMap.set(propName, serialName)
          }
          break
        case DecoratorConstants.REQUIRED:
          analysisResult.requiredNames.push(propName)
          break
        case DecoratorConstants.TRANSIENT:
          analysisResult.transientNames.push(propName)
          break
      }
    })
  }

  /**
   * 解析 @SerialName 装饰器的参数
   * 支持两种形式：
   * 1. @SerialName('name') - 直接字符串
   * 2. @SerialName({key: 'name'}) - 对象形式
   */
  private parseSerialNameArgument(decorator: Decorator): string | null {
    const args = decorator.getArguments()
    if (args.length === 0) {
      return null
    }

    const firstArg = args[0]

    // 处理字符串形式：@SerialName('xxx')
    if (firstArg.getKind() === SyntaxKind.StringLiteral) {
      const stringLiteral = firstArg.asKindOrThrow(SyntaxKind.StringLiteral)
      return stringLiteral.getLiteralValue()
    }

    // 处理对象形式：@SerialName({key: 'xxx'})
    if (firstArg.getKind() === SyntaxKind.ObjectLiteralExpression) {
      const properties = firstArg.asKindOrThrow(SyntaxKind.ObjectLiteralExpression).getProperties()
      for (const prop of properties) {
        if (prop.getKind() === SyntaxKind.PropertyAssignment) {
          const name = prop.asKindOrThrow(SyntaxKind.PropertyAssignment).getName()
          if (name === 'key') {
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
}
