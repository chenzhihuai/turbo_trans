/**
 * CoreTypes.ts - 核心类型定义
 * 
 * 定义代码生成过程中使用的核心数据类型和结果类型
 * 
 * @version 1.0.0
 * @since 2025-08-22
 */

/**
 * 执行结果接口
 * 
 * 统一的执行结果格式，适用于所有代码生成操作
 */
export interface IExecutionResult {
  /**
   * 是否执行成功
   */
  success: boolean

  /**
   * 错误信息（失败时提供）
   */
  error?: Error

  /**
   * 结果消息
   */
  message?: string

  /**
   * 执行统计信息
   */
  statistics?: IExecutionStatistics

  /**
   * 详细的执行数据
   */
  data?: Record<string, any>
}

/**
 * 执行统计信息接口
 * 
 * 提供代码生成过程的详细统计数据
 */
export interface IExecutionStatistics {
  /**
   * 开始时间戳
   */
  startTime: number

  /**
   * 结束时间戳
   */
  endTime: number

  /**
   * 扫描的文件数量
   */
  filesScanned: number

  /**
   * 发现的@Serializable类数量
   */
  classesFound: number

  /**
   * 生成的文件数量
   */
  filesGenerated: number

  /**
   * 生成的序列化器数量
   */
  serializersGenerated?: number

  /**
   * 总耗时（毫秒）
   */
  duration: number

  /**
   * 错误数量
   */
  errors?: number

  /**
   * 分析阶段耗时（毫秒）
   */
  analysisTime?: number

  /**
   * 生成阶段耗时（毫秒）
   */
  generationTime?: number

  /**
   * 内存使用峰值（字节）
   */
  peakMemoryUsage?: number

  /**
   * 处理的代码行数
   */
  linesProcessed?: number

  /**
   * 缓存命中次数
   */
  cacheHits?: number

  /**
   * 缓存未命中次数
   */
  cacheMisses?: number
}

/**
 * 代码生成结果接口
 * 
 * 代码生成操作的详细结果信息
 */
export interface IGenerationResult {
  /**
   * 生成的文件列表
   */
  generatedFiles: IGeneratedFile[]

  /**
   * 跳过的文件列表（无@Serializable类）
   */
  skippedFiles: string[]
}

/**
 * 生成的文件信息接口
 */
export interface IGeneratedFile {
  /**
   * 源文件路径
   */
  sourcePath: string

  /**
   * 输出文件路径
   */
  outputPath: string

  /**
   * 生成的内容长度（字符数）
   */
  contentLength: number

  /**
   * 包含的序列化器数量
   */
  serializerCount: number

  /**
   * 文件生成时间戳
   */
  generatedAt: number

  /**
   * 文件哈希值（用于变更检测）
   */
  contentHash?: string
}
