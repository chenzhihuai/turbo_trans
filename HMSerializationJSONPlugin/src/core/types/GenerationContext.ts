/**
 * GenerationContext.ts - 代码生成上下文类型定义
 * 
 * 定义代码生成过程中需要的上下文信息
 * 通过依赖注入方式提供给各个生成器使用
 * 
 * @version 1.0.0
 * @since 2025-08-28
 */

import { Project } from 'ts-morph'
import { IPathMapper } from '../interfaces/IPathMapper'
import { EnhancedAnalysisResult } from './AnalysisTypes'

/**
 * 代码生成上下文
 * 
 * 包含代码生成过程中需要的所有共享信息
 * 避免在生成器之间重复传递这些参数
 * 
 * 设计原则：
 * - 依赖注入：避免生成器直接依赖具体的环境实现
 * - 不可变性：上下文信息在生成过程中保持不变
 * - 完整性：包含生成器所需的所有必要信息
 */
export interface GenerationContext {
  /**
   * ts-morph项目对象
   * 用于创建和操作TypeScript源文件
   */
  project: Project

  /**
   * 路径映射器
   * 负责源文件路径到输出路径的映射
   * 环境无关的抽象接口
   */
  pathMapper: IPathMapper

  /**
   * 所有分析结果
   * 包含当前批次所有@Serializable类的分析结果
   * 某些生成器可能需要引用其他类的信息
   */
  allAnalysisResults: Map<string, EnhancedAnalysisResult>

  /**
   * 模块名称（可选）
   * 用于生成类路径标识符
   * 如果未提供，使用默认值
   */
  moduleName?: string
}