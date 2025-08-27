/**
 * CodeGenerationUtils.ts - 代码生成工具类
 *
 * 提供代码生成过程中使用的通用工具方法
 * 从原CodeGenerationService中提取，避免重复代码
 *
 * @version 1.0.0
 * @since 2025-08-28
 */

import { TypeMappingUtils } from './TypeMappingUtils'

/**
 * 代码生成工具类
 *
 * 包含代码生成过程中常用的工具方法
 * 采用静态方法设计，无状态，线程安全
 *
 * 设计原则：
 * - 无状态：所有方法都是纯函数，不依赖实例状态
 * - 可复用：方法可在不同生成器中复用
 * - 单一职责：每个方法只做一件事，职责明确
 */
export class CodeGenerationUtils {
  /**
   * 生成类路径标识符
   *
   * 根据源文件路径、类名和模块名生成唯一的类路径标识符
   * 用于序列化器中标识类的类型信息
   *
   * @param sourceFileAbs 源文件绝对路径
   * @param className 类名
   * @param moduleName 模块名称，可选，默认为'hmserialization'
   * @returns 类路径标识符
   *
   * @example
   * generateClassPath('/project/src/main/ets/model/User.ets', 'User', 'myapp')
   * // 返回: 'myapp/ets/model/User/User.class'
   */
  static generateClassPath(sourceFileAbs: string, className: string, moduleName?: string): string {
    // 使用提供的模块名，如果未提供则使用默认值
    const effectiveModuleName = moduleName || 'hmserialization'

    // 提取相对于项目的路径
    const relativePath = sourceFileAbs.replace(/.*\/src\/main\//, '')
    const pathWithoutExt = relativePath.replace(/\.[^.]+$/, '')

    return `${effectiveModuleName}/${pathWithoutExt}/${className}/${className}.class`
  }

  /**
   * 计算内容哈希值
   *
   * 对文件内容计算简单的哈希值，用于生成文件的变更检测
   * 使用简单的哈希算法，适用于代码生成场景
   *
   * @param content 文件内容
   * @returns 16进制哈希值字符串
   *
   * @example
   * calculateContentHash('export class User {}')
   * // 返回: 类似 'a1b2c3d4'
   */
  static calculateContentHash(content: string): string {
    // 简单的哈希实现，适用于代码生成场景
    let hash = 0
    for (let i = 0; i < content.length; i++) {
      const char = content.charCodeAt(i)
      hash = (hash << 5) - hash + char
      hash = hash & hash // 转换为32位整数
    }
    return Math.abs(hash).toString(16)
  }

  /**
   * 根据TypeScript类型获取默认值
   *
   * 委托给TypeMappingUtils处理，保持一致性
   * 用于@Transient字段的默认值生成
   *
   * @param tsTypeText TypeScript类型文本
   * @returns 该类型的默认值字符串
   *
   * @example
   * getDefaultValueForType('string') // 返回: "''"
   * getDefaultValueForType('number') // 返回: '0'
   * getDefaultValueForType('boolean') // 返回: 'false'
   */
  static getDefaultValueForType(tsTypeText: string): string {
    return TypeMappingUtils.getDefaultValueForType(tsTypeText)
  }

  /**
   * 格式化生成的代码
   *
   * 对生成的代码进行基本的格式化处理
   * 确保代码缩进和换行符一致
   *
   * @param code 原始代码字符串
   * @returns 格式化后的代码字符串
   */
  static formatGeneratedCode(code: string): string {
    // 移除多余的空行
    return code.replace(/\n\s*\n\s*\n/g, '\n\n').trim()
  }

  /**
   * 验证生成的代码
   *
   * 进行基本的代码验证，确保生成的代码符合基本规范
   *
   * @param code 代码字符串
   * @returns 是否通过验证
   */
  static validateGeneratedCode(code: string): boolean {
    // 基本验证：不能为空，必须包含class关键字
    if (!code || code.trim().length === 0) {
      return false
    }

    // 检查是否包含基本的类定义或导出语句
    const hasClassOrExport = /\b(class|export)\b/.test(code)
    return hasClassOrExport
  }
}