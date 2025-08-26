/**
 * IGenerationConfig.ts - 代码生成配置接口
 * 
 * 统一的代码生成配置接口，适用于所有环境
 * 
 * @version 1.0.0
 * @since 2025-08-22
 */

/**
 * 输出格式枚举
 */
export type OutputFormat = 'inline' | 'separate' | 'both'

/**
 * 日志级别枚举
 */
export type LogLevel = 'debug' | 'info' | 'warn' | 'error'

/**
 * 代码生成配置接口
 * 
 * 包含所有代码生成相关的配置项，统一了Hvigor和CLI环境的配置
 */
export interface IGenerationConfig {
  /**
   * 是否保存生成的文件到磁盘
   * 
   * @default true
   */
  saveGeneratedFile: boolean

  /**
   * 是否生成ISendable兼容的类
   * 
   * @default false
   */
  generateSendable: boolean

  /**
   * 需要忽略的模块名称列表
   * 
   * 这些模块不会被扫描和生成代码
   * 
   * @default ['HMSerializationJSON', 'HMSerializationCore']
   */
  ignoreModuleNames: string[]

  /**
   * 扫描的目录列表
   * 
   * 相对于项目根目录的路径
   * 
   * @default ['src/main/ets']
   */
  scanDirectories: string[]

  /**
   * 输出格式
   * 
   * - 'inline': 生成在源文件旁边
   * - 'separate': 生成在单独的目录
   * - 'both': 同时生成两种格式
   * 
   * @default 'inline'
   */
  outputFormat: OutputFormat

  /**
   * 是否启用调试输出
   * 
   * @default false
   */
  enableDebugOutput: boolean

  /**
   * 日志级别
   * 
   * @default 'info'
   */
  logLevel: LogLevel

  /**
   * 自定义输出目录（仅CLI环境）
   * 
   * 如果指定，所有生成的文件将放在此目录下
   * 相对于项目根目录的路径
   * 
   * @default undefined (使用默认路径)
   */
  outputDirectory?: string

  /**
   * 生成文件的后缀名（仅CLI环境）
   * 
   * 在原文件名基础上添加的后缀
   * 
   * @default '.generated'
   */
  generatedFileSuffix?: string

  /**
   * 是否覆盖已存在的文件
   * 
   * @default true
   */
  overwriteExisting: boolean

  /**
   * 文件监听配置（仅监听模式）
   */
  watchConfig?: {
    /**
     * 防抖延迟时间（毫秒）
     * 
     * @default 300
     */
    debounceMs: number

    /**
     * 是否启用增量编译
     * 
     * @default true
     */
    incremental: boolean

    /**
     * 忽略的文件模式
     * 
     * 支持glob模式
     * 
     * @default ['**\/.generated/**', '**\/node_modules/**']
     */
    ignorePatterns: string[]
  }

  /**
   * 并行处理配置
   */
  parallelConfig?: {
    /**
     * 最大并发数
     * 
     * @default 4
     */
    maxConcurrency: number

    /**
     * 是否启用并行处理
     * 
     * @default true
     */
    enabled: boolean
  }

  /**
   * TypeScript编译器选项
   */
  compilerOptions?: {
    /**
     * 目标ECMAScript版本
     * 
     * @default 'ES2021'
     */
    target: string

    /**
     * 模块系统
     * 
     * @default 'ESNext'
     */
    module: string

    /**
     * 是否启用严格模式
     * 
     * @default true
     */
    strict: boolean
  }
}