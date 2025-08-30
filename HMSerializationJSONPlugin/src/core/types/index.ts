/**
 * index.ts - 核心类型导出文件
 *
 * 统一导出所有核心类型定义，方便其他模块导入使用
 *
 * @version 1.0.0
 * @since 2025-08-28
 */

// 分析相关类型
export * from './AnalysisTypes'

// 核心类型定义
export * from './CoreTypes'

// 代码生成上下文
export { GenerationContext } from './GenerationContext'