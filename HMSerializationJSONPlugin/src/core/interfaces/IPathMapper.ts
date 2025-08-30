/**
 * IPathMapper.ts - 路径映射接口
 *
 * 抽象路径映射功能，支持不同环境的路径映射策略
 *
 * @version 1.0.0
 * @since 2025-08-22
 */

/**
 * 路径映射器接口
 *
 * 用于将源文件路径映射为输出文件路径
 * 不同环境可以有不同的映射策略：
 * - Hvigor环境：使用现有的 TargetContextImpl.mapToGeneratedPath 逻辑
 * - CLI环境：支持自定义输出目录和文件名模式
 */
export interface IPathMapper {
  /**
   * 将源文件路径映射为输出文件路径
   *
   * 这是核心的路径映射方法，替代原有的 context.mapToGeneratedPath()
   *
   * @param sourceFilePath 源文件的绝对路径
   * @returns 输出文件的绝对路径
   *
   * @example
   * 'module/src/main/ets/User.ets' -> '/module/src/generated/ets/User.ets'
   */
  mapToOutputPath(sourceFilePath: string): string

  /**
   * 获取输出根目录
   *
   * 返回所有生成文件的根目录路径
   *
   * @returns 输出根目录的绝对路径
   *
   * @example
   * 'module/src/generated'
   */
  getOutputRoot(): string

  /**
   * 获取模块名称
   *
   * 返回当前模块oh-package.json5中配置的name字段
   *
   * @returns 输出当前模块oh-package.json5中配置的name字段
   */
  getModuleName(): string

  /**
   * 获取文件的相对路径
   *
   * 将绝对路径转换为相对于项目根目录的路径
   * 主要用于日志显示和错误报告
   *
   * @param absolutePath 绝对文件路径
   * @returns 相对于项目根目录的路径
   *
   * @example
   * 'module/src/main/ets/User.ets' -> 'src/main/ets/User.ets'
   */
  getRelativePath(absolutePath: string): string

  /**
   * 检查输出路径是否有效
   *
   * 验证输出路径是否满足当前环境的要求
   * 用于路径映射的安全性检查
   *
   * @param outputPath 输出文件路径
   * @returns 路径是否有效
   */
  isValidOutputPath(outputPath: string): boolean

  /**
   * 确保输出目录存在
   *
   * 创建输出文件所需的目录结构
   *
   * @param outputPath 输出文件路径
   * @returns Promise<void>
   */
  ensureOutputDirectory(outputPath: string): void
}
