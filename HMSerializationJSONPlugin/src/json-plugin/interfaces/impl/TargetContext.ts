import { Target } from '@ohos/hvigor-ohos-plugin'
import { ModuleBuildProfile } from '@ohos/hvigor-ohos-plugin/src/options/build/module-build-profile'
import { PathConstants} from '../../../core';
import { IModuleContext } from '../IModuleContext'
import { ITargetContext } from '../ITargetContext'
import path from 'path'
import fs from 'fs';

export class TargetContextImpl implements ITargetContext {
  readonly target: Target
  readonly context: IModuleContext
  private readonly targetOpt: ModuleBuildProfile.ModuleTargetBuildOpt

  private readonly DEFAULT_SOURCE_ROOT = PathConstants.DEFAULT_SOURCE_ROOT
  private readonly GENERATED_ROOT = PathConstants.GENERATED_ROOT

  constructor(target: Target, context: IModuleContext) {
    this.target = target
    this.context = context
    this.targetOpt = context.buildProfileOpt.targets?.find((item: any) => item.name === target.getTargetName())!
  }

  /**
   * 获取当前目标的扫描文件
   * 从所有扫描文件中筛选出属于当前目标源代码根目录的文件
   *
   * @returns 当前目标的扫描文件路径数组，只包含属于当前目标源代码根目录的文件
   */
  getCurrentTargetScanFiles(): string[] {
    // 获取当前目标的所有源代码根目录的绝对路径
    const absoluteSourceRoots = this.getAbsoluteSourceRoots()

    // 过滤扫描文件，只保留在当前目标源代码根目录下的文件
    return this.context.scanFiles.filter(item => {
      // 标准化文件路径格式，确保路径分隔符统一
      const normalizedFilePath = path.normalize(item)

      // 检查文件路径是否以任一源代码根目录开头
      // 这样可以确保只处理属于当前目标的文件
      return absoluteSourceRoots.some(sourceRoot => normalizedFilePath.startsWith(sourceRoot))
    })
  }

  getModuleName(): string {
    return this.context.moduleContext.getModuleName()
  }

  getPackageName(): string {
    // 这里需要获取oh-package.json5中配置的name
    // module.json5中可以出现大写，oh-package.json5中不允许，会自动转换为全小写
    return this.context.moduleContext.getModuleName().toLowerCase()
  }

  mapToOutputPath(absSourceFile: string): string {
    const normalizedFilePath = path.normalize(absSourceFile)
    const moduleRoot = this.context.moduleContext.getModulePath()
    const srcMainAbs = path.normalize(path.resolve(moduleRoot, this.DEFAULT_SOURCE_ROOT))
    const generatedRootAbs = this.getOutputRoot()

    // 优先基于 src/main 做路径映射
    if (normalizedFilePath.startsWith(srcMainAbs + path.sep)) {
      const relativeToSrcMain = path.relative(srcMainAbs, normalizedFilePath)
      return path.join(generatedRootAbs, relativeToSrcMain)
    }

    // 如果文件不在 src/main 下，退化为：找到匹配的任一 sourceRoot，映射到 generated 根下
    const absoluteSourceRoots = this.getAbsoluteSourceRoots()
    const matchedRoot = absoluteSourceRoots.find(root => normalizedFilePath.startsWith(root))
    if (matchedRoot) {
      const rel = path.relative(matchedRoot, normalizedFilePath)
      return path.join(generatedRootAbs, rel)
    }

    // 否则直接放在 generated 根下，保持文件名
    return path.join(generatedRootAbs, path.basename(normalizedFilePath))
  }

  getOutputRoot(): string {
    const moduleRoot = this.context.moduleContext.getModulePath()
    const absolutePath = path.resolve(moduleRoot, this.GENERATED_ROOT)
    return path.normalize(absolutePath)
  }

  getRelativePath(absolutePath: string): string {
    const outputRoot = this.getOutputRoot()
    // 从输出根目录推断项目根目录
    // 假设输出根目录为: <module>/src/generated
    const moduleRoot = path.dirname(path.dirname(outputRoot))

    try {
      return path.relative(moduleRoot, absolutePath).replaceAll(path.sep, '/')
    } catch (error) {
      // 如果相对路径计算失败，返回原路径
      return absolutePath
    }
  }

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

  calculateSourceRootToModuleRoot(absolutePath: string): string {
    // 处理Windows环境路径兼容性
    const normalizedAbsolutePath = absolutePath.replaceAll(path.sep, '/')

    // 获取所有源根路径并标准化为统一格式（以 / 结尾）
    const sourceRoots = this.getAbsoluteSourceRoots().map(root =>
      root.replaceAll(path.sep, '/').replace(/\/$/, '') + '/'
    )

    // 找到匹配的源根路径
    const sourceRoot = sourceRoots.find(root => normalizedAbsolutePath.startsWith(root))

    if (!sourceRoot) {
      throw new Error(`无法找到匹配的源根路径: ${normalizedAbsolutePath}。可用的源根路径: ${sourceRoots.join(', ')}`)
    }

    // 计算相对路径，移除源根路径的尾部分隔符进行计算
    const sourceRootForRelative = sourceRoot.replace(/\/$/, '')
    const absolutePathForRelative = normalizedAbsolutePath.replace(/\/$/, '')

    return path.relative(sourceRootForRelative, absolutePathForRelative).replaceAll(path.sep, '/')
  }

  private get targetSourceRoots(): string[] {
    if (!this.targetOpt.source?.sourceRoots) {
      return [this.DEFAULT_SOURCE_ROOT]
    }
    // 检查默认路径是否已包含在sourceRoots中
    if (!this.targetOpt.source.sourceRoots.includes(this.DEFAULT_SOURCE_ROOT)) {
      return [this.DEFAULT_SOURCE_ROOT, ...this.targetOpt.source.sourceRoots]
    }
    return this.targetOpt.source.sourceRoots
  }

  /**
   * 获取当前目标的源代码根目录的绝对路径
   * 将配置的相对路径源代码根目录转换为标准化的绝对路径
   *
   * @returns 标准化的绝对路径数组，每个路径都以路径分隔符结尾
   */
  private getAbsoluteSourceRoots(): string[] {
    // 获取当前模块的根目录路径
    const moduleRoot = this.context.moduleContext.getModulePath()

    // 将每个相对路径源代码根目录转换为绝对路径
    return this.targetSourceRoots.map((sourceRoot: string) => {
      // 将相对路径解析为基于模块根目录的绝对路径
      // path.resolve 会处理相对路径符号（如 ../ ./）
      const absolutePath = path.resolve(moduleRoot, sourceRoot)

      // 标准化路径格式，确保路径分隔符统一，处理多余的分隔符
      const normalizedPath = path.normalize(absolutePath)

      // 确保路径以分隔符结尾，避免路径匹配错误
      // 例如：/project/src 不会错误匹配 /project/src2
      return normalizedPath.endsWith(path.sep) ? normalizedPath : normalizedPath + path.sep
    })
  }
}
