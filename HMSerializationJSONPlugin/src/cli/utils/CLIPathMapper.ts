import fs from 'fs'
import path from 'path'
import { IPathMapper } from '../../core/interfaces/IPathMapper'
import { ICLIContext } from '../interfaces/ICLIContext'

/**
 * CLI环境的路径映射器
 * 类似HvigorPathMapper，但适配CLI环境
 */
export class CLIPathMapper implements IPathMapper {
  private context: ICLIContext

  constructor(context: ICLIContext) {
    this.context = context
  }

  mapToOutputPath(sourceFilePath: string): string {
    // 将源文件映射到生成目录中对应的路径
    return this.context.mapToGeneratedPath(sourceFilePath)
  }

  getOutputRoot(): string {
    return this.context.getGeneratedRootDir()
  }

  getModuleName(): string {
    return this.context.getModuleName()
  }

  getRelativePath(absolutePath: string): string {
    const moduleRoot = this.context.getModuleRoot()
    return path.relative(moduleRoot, absolutePath)
  }

  isValidOutputPath(outputPath: string): boolean {
    // 检查路径是否在输出根目录内
    const outputRoot = this.getOutputRoot()
    const resolvedOutputPath = path.resolve(outputPath)
    const resolvedOutputRoot = path.resolve(outputRoot)
    
    // 确保输出路径在输出根目录内
    return resolvedOutputPath.startsWith(resolvedOutputRoot)
  }

  ensureOutputDirectory(outputPath: string): void {
    const dir = path.dirname(outputPath)
    if (!fs.existsSync(dir)) {
      fs.mkdirSync(dir, { recursive: true })
    }
  }

  shouldSaveGeneratedFile(): boolean {
    // CLI环境下默认保存生成的文件
    return this.context.options.saveGeneratedFile ?? true
  }
}