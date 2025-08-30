/**
 * CodeGenerationService.ts - 核心代码生成服务
 *
 * 重构后的代码生成服务，使用组合模式整合多个专门的生成器
 * 负责根据分析结果生成序列化器代码
 *
 * @version 2.0.0
 * @since 2025-08-28
 */

import { Project, QuoteKind } from 'ts-morph'
import { IPathMapper, IGenerationResult, IGeneratedFile, ICodeGenerator } from '../interfaces'
import { EnhancedAnalysisResult } from '../types/AnalysisTypes'
import { GenerationContext } from '../types/GenerationContext'
import { ClassDefinitionGenerator } from '../generators/ClassDefinitionGenerator'
import { StandardSerializerGenerator } from '../generators/StandardSerializerGenerator'
import { GenericSerializerGenerator } from '../generators/GenericSerializerGenerator'
import { SendableClassGenerator } from '../generators/SendableClassGenerator'
import { CodeGenerationUtils, ImportManager, Logger } from '../utils'

/**
 * 代码生成服务
 *
 * 重构后使用组合模式的代码生成服务
 * 核心职责：
 * 1. 协调多个专门的生成器
 * 2. 管理TypeScript项目和文件生成
 * 3. 提供统一的生成接口
 * 4. 处理导入管理和文件输出
 *
 * 特点：
 * - 使用组合模式整合专门的生成器
 * - 每个生成器负责特定类型的代码生成
 * - 完全环境无关的设计
 * - 保持外部API兼容性
 */
export class CodeGenerationService {
  private readonly project: Project
  private readonly generators: ICodeGenerator[]

  constructor() {
    // 初始化TypeScript项目，用于代码生成
    this.project = new Project()
    this.project.manipulationSettings.set({ quoteKind: QuoteKind.Single })

    this.generators = [
      new ClassDefinitionGenerator(),
      new StandardSerializerGenerator(),
      new GenericSerializerGenerator(),
      new SendableClassGenerator()
    ]

    Logger.debug('CodeGenerationService 初始化完成，加载了 ' + this.generators.length + ' 个生成器')
  }

  /**
   * 生成代码
   *
   * 这是核心的生成方法，接受分析结果、路径映射器和配置
   *
   * @param analysisResults 分析结果映射
   * @param pathMapper 路径映射器（用于确定输出路径）
   * @returns 生成结果详情
   */
  generateCode(analysisResults: Map<string, EnhancedAnalysisResult>, pathMapper: IPathMapper): IGenerationResult {
    if (!analysisResults || analysisResults.size === 0) {
      Logger.info('没有分析结果，跳过代码生成')
      return {
        generatedFiles: [],
        skippedFiles: []
      }
    }

    const generatedFiles: IGeneratedFile[] = []
    const skippedFiles: string[] = []

    // 按源文件分组，保持输出与源文件一一对应
    const bySource = this.groupResultsBySource(analysisResults)

    Logger.info(`开始生成代码，共 ${bySource.size} 个源文件，${analysisResults.size} 个@Serializable类`)

    // 为每个源文件生成对应的输出文件
    for (const [sourceFileAbs, results] of bySource) {
      const generatedFile = this.generateForSourceFile(sourceFileAbs, results, pathMapper, analysisResults)

      if (generatedFile) {
        generatedFiles.push(generatedFile)
      }
    }

    // 保存所有生成的文件
    this.project.saveSync()

    return {
      generatedFiles,
      skippedFiles
    }
  }

  /**
   * 为指定源文件生成对应的输出文件
   *
   * @param sourceFileAbs 源文件绝对路径
   * @param results 该文件的分析结果列表
   * @param pathMapper 路径映射器
   * @param config 生成配置
   * @returns 生成的文件信息
   */
  private generateForSourceFile(
    sourceFileAbs: string,
    results: EnhancedAnalysisResult[],
    pathMapper: IPathMapper,
    allAnalysisResults: Map<string, EnhancedAnalysisResult>
  ): IGeneratedFile | null {
    // 使用路径映射器确定输出路径
    const outputPath = pathMapper.mapToOutputPath(sourceFileAbs)

    // 确保输出目录存在
    pathMapper.ensureOutputDirectory(outputPath)

    // 验证输出路径有效性
    if (!pathMapper.isValidOutputPath(outputPath)) {
      throw new Error('路径无效')
    }

    // 创建源文件
    const sourceFile = this.project.createSourceFile(outputPath, '', { overwrite: true })

    // 使用ImportManager智能管理导入
    const importManager = new ImportManager()

    // 检查是否有泛型类需要特殊导入
    const hasGenericClass = results.some(result => this.isGenericClass(result))
    if (hasGenericClass) {
      importManager.addGenericImports()
    }

    // 从pathMapper中推断模块名称
    const moduleName = pathMapper.getModuleName()
    // 将所有分析结果转换为数组传递给ImportManager
    const allResults = Array.from(allAnalysisResults.values())
    importManager.addImportsToSourceFile(sourceFile, results, moduleName, allResults)

    // 🔄 使用生成器组合模式：委托给专门的生成器处理
    const context: GenerationContext = {
      project: this.project,
      pathMapper,
      allAnalysisResults,
      moduleName
    }

    Logger.debug(`开始为 ${results.length} 个类生成代码`)
    for (const result of results) {
      Logger.debug(`处理类: ${result.classNames}`)
      for (const generator of this.generators) {
        if (generator.canHandle(result)) {
          Logger.debug(`使用 ${generator.constructor.name} 处理 ${result.classNames}`)
          generator.generate(sourceFile, result, context)
        }
      }
    }

    // 计算生成的内容统计
    const content = sourceFile.getFullText()
    const contentLength = content.length

    // 生成文件哈希（用于变更检测）
    const contentHash = CodeGenerationUtils.calculateContentHash(content)

    return {
      sourcePath: sourceFileAbs,
      outputPath,
      contentLength,
      serializerCount: results.length,
      generatedAt: Date.now(),
      contentHash
    }
  }

  /**
   * 按源文件路径分组分析结果
   *
   * @param analysisResults 分析结果映射
   * @returns 按源文件分组的结果
   */
  private groupResultsBySource(analysisResults: Map<string, EnhancedAnalysisResult>): Map<string, EnhancedAnalysisResult[]> {
    const bySource = new Map<string, EnhancedAnalysisResult[]>()

    for (const [, result] of analysisResults) {
      const sourceFileAbs = result.sourceFilePathAbs
      const resultList = bySource.get(sourceFileAbs) ?? []
      resultList.push(result)
      bySource.set(sourceFileAbs, resultList)
    }

    return bySource
  }

  /**
   * 判断是否是泛型类
   * 
   * 用于ImportManager的泛型导入判断
   *
   * @param result 分析结果
   * @returns 如果是泛型类返回true
   */
  private isGenericClass(result: EnhancedAnalysisResult): boolean {
    return result.properties.some(prop => /\b[A-Z]\b/.test(prop.tsTypeText)) || result.classNames.includes('<')
  }

  /**
   * 清理资源
   *
   * 清理ts-morph项目资源和生成器资源，避免内存泄漏
   */
  dispose(): void {
    Logger.debug('开始清理 CodeGenerationService 资源')

    // 清理项目资源
    const sourceFiles = this.project.getSourceFiles()
    sourceFiles.forEach(sourceFile => {
      this.project.removeSourceFile(sourceFile)
    })

    // 清理所有生成器资源
    this.generators.forEach(generator => {
      if (generator.dispose) {
        generator.dispose()
      }
    })

    Logger.debug(`CodeGenerationService 清理完成，已清理 ${sourceFiles.length} 个生成文件和 ${this.generators.length} 个生成器`)
  }
}
