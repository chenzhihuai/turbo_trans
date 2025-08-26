import { Target } from '@ohos/hvigor-ohos-plugin'
import { ModuleBuildProfile } from '@ohos/hvigor-ohos-plugin/src/options/build/module-build-profile'
import { PathConstants } from '../core'
import { IModuleContext } from './interfaces/IModuleContext'
import { ITargetContext } from './interfaces/ITargetContext'
import path from 'path'

export class TargetContextImpl implements ITargetContext {
  readonly target: Target
  readonly context: IModuleContext
  private readonly targetOpt: ModuleBuildProfile.ModuleTargetBuildOpt

  private readonly DEFAULT_SOURCE_ROOT = PathConstants.DEFAULT_SOURCE_ROOT
  private readonly GENERATED_ROOT = PathConstants.GENERATED_ROOT

  private readonly taskDataStore: Map<string, unknown> = new Map()

  constructor(target: Target, context: IModuleContext) {
    this.target = target
    this.context = context
    this.targetOpt = context.buildProfileOpt.targets?.find((item: any) => item.name === target.getTargetName())!
  }

  get targetSourcRoots(): string[] {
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
    return this.targetSourcRoots.map((sourceRoot: string) => {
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

  setTaskData(key: string, data: unknown): void {
    this.taskDataStore.set(key, data)
  }

  getTaskData<T = unknown>(key: string): T | undefined {
    return this.taskDataStore.get(key) as T | undefined
  }

  getGeneratedRootDir(): string {
    const moduleRoot = this.context.moduleContext.getModulePath()
    const absolutePath = path.resolve(moduleRoot, this.GENERATED_ROOT)
    return path.normalize(absolutePath)
  }

  mapToGeneratedPath(absSourceFile: string): string {
    const normalizedFilePath = path.normalize(absSourceFile)
    const moduleRoot = this.context.moduleContext.getModulePath()
    const srcMainAbs = path.normalize(path.resolve(moduleRoot, this.DEFAULT_SOURCE_ROOT))
    const generatedRootAbs = this.getGeneratedRootDir()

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
}
