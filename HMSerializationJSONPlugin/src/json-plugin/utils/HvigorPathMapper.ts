import * as fs from 'fs'
import * as path from 'path'
import { IPathMapper } from '../../core'
import { ITargetContext } from '../interfaces/ITargetContext'

/**
 * Hvigor环境的路径映射器实现
 * 
 * 基于ITargetContext实现环境特定的路径映射逻辑
 */
export class HvigorPathMapper implements IPathMapper {
  constructor(private context: ITargetContext) {}
  getModuleName(): string {
    // 这里需要获取oh-package.json5中配置的name
    // module.json5中可以出现大写，oh-package.json5中不允许，会自动转换为全小写
    return this.context.context.moduleContext.getModuleName().toLowerCase()
  }

  /**
   * 将源文件路径映射为输出文件路径
   * 使用context的mapToGeneratedPath方法
   */
  mapToOutputPath(sourcePath: string): string {
    return this.context.mapToGeneratedPath(sourcePath)
  }

  /**
   * 获取输出根目录
   * 使用context的getGeneratedRootDir方法
   */
  getOutputRoot(): string {
    return this.context.getGeneratedRootDir()
  }

  /**
   * 获取文件的相对路径
   * 将绝对路径转换为相对于项目根目录的路径
   */
  getRelativePath(absolutePath: string): string {
    const outputRoot = this.getOutputRoot()
    // 从输出根目录推断项目根目录
    // 假设输出根目录为: <module>/src/generated
    const moduleRoot = path.dirname(path.dirname(outputRoot))
    
    try {
      return path.relative(moduleRoot, absolutePath)
    } catch (error) {
      // 如果相对路径计算失败，返回原路径
      return absolutePath
    }
  }

  /**
   * 检查输出路径是否有效
   * 验证路径是否在允许的输出目录范围内
   */
  isValidOutputPath(outputPath: string): boolean {
    try {
      const outputRoot = this.getOutputRoot()
      const resolvedOutputPath = path.resolve(outputPath)
      const resolvedOutputRoot = path.resolve(outputRoot)
      
      // 检查输出路径是否在输出根目录下
      return resolvedOutputPath.startsWith(resolvedOutputRoot)
    } catch (error) {
      return false
    }
  }

  /**
   * 确保输出目录存在
   * 创建输出文件所需的目录结构
   */
  ensureOutputDirectory(outputPath: string): void {
    try {
      const dirPath = path.dirname(outputPath)
      if (!fs.existsSync(dirPath)) {
        fs.mkdirSync(dirPath, { recursive: true })
      }
    } catch (error) {
      // 目录创建失败时静默处理，让后续的文件写入操作处理错误
    }
  }
}