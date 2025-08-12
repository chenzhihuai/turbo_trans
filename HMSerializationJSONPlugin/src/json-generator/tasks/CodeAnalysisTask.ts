import { ClassDeclaration, InterfaceDeclaration, Project, PropertyDeclaration, ScriptTarget, SourceFile } from 'ts-morph'
import { AbstractTask, ITargetContext } from '../../framework'
import { TaskConstants } from '../constants/TaskConstants'
import { DecoratorConstants } from '../constants/DecoratorConstants'

interface AnalysisResult {
  classNames: string
  requiredNames: string[]
  transientNames: string[]
  serialNameMap: Map<string, string>
}

/**
 * 代码分析任务
 * 负责内容：
 *  1. 分析代码结构
 *  2. 提取序列化信息
 */
export class CodeAnalysisTask extends AbstractTask {
  readonly taskName: string = TaskConstants.CODE_ANALYSIS_TASK
  readonly dependencies: string[] = [TaskConstants.INITIALIZE_TASK]
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]

  private readonly project: Project = new Project({ compilerOptions: { target: ScriptTarget.ES2021 } })
  private analysisResults: Map<string, AnalysisResult> = new Map()

  run(context: ITargetContext): void {
    const scanFiles = context.getCurrentTargetScanFiles()
    const sourceFiles = this.project.addSourceFilesAtPaths(scanFiles)
    sourceFiles.forEach(sourceFile => this.analyzeSourceFile(sourceFile))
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
      serialNameMap: new Map()
    }
  }

  /**
   * 分析类的属性
   */
  private analyzeClassProperties(cls: ClassDeclaration, analysisResult: AnalysisResult): void {
    const props = cls.getProperties()
    props.forEach(prop => this.analyzePropertyDecorators(prop, analysisResult))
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
          const serialName = decorator.getArguments()[0].getText()
          analysisResult.serialNameMap.set(propName, serialName)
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
}
