/**
 * index.ts - 核心接口导出文件
 *
 * 统一导出所有核心接口，方便其他模块导入使用
 *
 * @version 1.0.0
 * @since 2025-08-22
 */

// 核心接口
export { IPathMapper } from './IPathMapper'
export { IGenerationConfig, OutputFormat, LogLevel } from './IGenerationConfig'
export { ICodeGenerator } from './ICodeGenerator'

export { ITask } from './ITask'
export { IExecuteController } from './IExecuteController'

// 类型定义
export { IExecutionResult, IExecutionStatistics, IGenerationResult, IGeneratedFile } from '../types/CoreTypes'
