/**
 * ICodeGenerator.ts - 代码生成器接口
 * 
 * 定义统一的代码生成器接口，支持不同类型的代码生成器
 * 实现Strategy模式，每个生成器专注于特定类型的代码生成
 * 
 * @version 1.0.0
 * @since 2025-08-28
 */

import { EnhancedAnalysisResult } from '../types/AnalysisTypes'
import { GenerationContext } from '../types/GenerationContext'

/**
 * 代码生成器接口
 * 
 * 每个具体的生成器都应该实现此接口，负责特定类型的代码生成
 * 
 * 设计原则：
 * - 单一职责：每个生成器只负责一种类型的代码生成
 * - 策略模式：通过canHandle方法判断是否可以处理特定的分析结果
 * - 组合模式：多个生成器可以组合使用，完成完整的代码生成
 */
export interface ICodeGenerator {
  /**
   * 判断此生成器是否可以处理指定的分析结果
   * 
   * @param result 分析结果
   * @returns 如果可以处理返回true，否则返回false
   */
  canHandle(result: EnhancedAnalysisResult): boolean

  /**
   * 生成代码
   * 
   * @param sourceFile ts-morph源文件对象，用于插入生成的代码
   * @param result 分析结果
   * @param context 生成上下文，包含项目信息、路径映射等
   */
  generate(sourceFile: any, result: EnhancedAnalysisResult, context: GenerationContext): void

  /**
   * 清理资源（可选）
   * 
   * 某些生成器可能需要在完成后清理资源
   */
  dispose?(): void
}