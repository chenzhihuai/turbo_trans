import * as chokidar from 'chokidar'
import path from 'path'
import { AbstractTask, Logger } from '../../core'
import { ICLIContext } from '../interfaces/ICLIContext'
import { CLITaskConstants } from '../constants/CLITaskConstants'
import { UnifiedCodeGenerationEngine } from '../../core/services/UnifiedCodeGenerationEngine'
import { CLIPathMapper } from '../utils/CLIPathMapper'

/**
 * 监听任务
 * 监听文件变化并自动增量生成
 */
export class WatchTask extends AbstractTask {
  readonly taskName: string = CLITaskConstants.WATCH_TASK
  readonly dependencies: string[] = [] // CLI任务无依赖
  readonly postDependencies: string[] = [] // CLI任务无依赖

  private readonly engine = new UnifiedCodeGenerationEngine()
  private watcher?: chokidar.FSWatcher

  async run(context: ICLIContext): Promise<void> {
    try {
      Logger.info('开始执行文件监听任务')

      const moduleRoot = context.getModuleRoot()
      const scanDirs = context.options.scanDir || []

      if (scanDirs.length === 0) {
        Logger.warn('未配置扫描目录，监听任务无法执行')
        return
      }

      // 构建监听路径
      const watchPaths = context.getScanFiles()

      Logger.info(`开始监听文件变化: ${watchPaths.join(', ')}`)

      // 创建文件监听器
      this.watcher = chokidar.watch(watchPaths, {
        persistent: true,
        ignoreInitial: false // 初始时也触发一次
      })

      // 设置事件监听器
      this.setupWatchEvents(context)

      Logger.info('文件监听已启动，按 Ctrl+C 停止监听')

      return new Promise(resolve => {
        // 进程会一直运行，直到用户手动停止
        // resolve永远不会被调用，除非出现错误或用户停止
      })
    } catch (error) {
      Logger.error(`文件监听任务启动失败: ${error}`)
      throw error
    }
  }

  /**
   * 设置文件监听事件
   */
  private setupWatchEvents(context: ICLIContext): void {
    if (!this.watcher) return

    let debounceTimer: NodeJS.Timeout | null = null

    // 防抖处理，避免频繁触发
    const debouncedGenerate = () => {
      if (debounceTimer) {
        clearTimeout(debounceTimer)
      }
      debounceTimer = setTimeout(() => {
        this.generateCode(context)
      }, 500) // 500ms 防抖
    }

    this.watcher
      .on('add', (filePath: string) => {
        Logger.info(`检测到新文件: ${filePath}`)
        debouncedGenerate()
      })
      .on('change', (filePath: string) => {
        Logger.info(`检测到文件变化: ${filePath}`)
        debouncedGenerate()
      })
      .on('unlink', (filePath: string) => {
        Logger.info(`检测到文件删除: ${filePath}`)
        debouncedGenerate()
      })
      .on('error', (error: unknown) => {
        Logger.error(`文件监听出错: ${error}`)
      })
      .on('ready', () => {
        Logger.info('初始文件扫描完成，开始监听文件变化...')
      })
  }

  /**
   * 执行代码生成
   */
  private generateCode(context: ICLIContext): void {
    try {
      Logger.info('开始增量代码生成...')

      // 重新扫描文件（因为可能有文件被添加或删除）
      const scanDirs = context.options.scanDir || []
      context.initScanFiles(scanDirs)

      const scanFiles = context.getScanFiles()
      if (scanFiles.length === 0) {
        Logger.info('未找到需要扫描的文件')
        return
      }

      // 执行代码分析
      const analysisService = this.engine.getAnalysisService()
      const analysisResult = analysisService.analyzeFiles(scanFiles)

      if (analysisResult.size === 0) {
        Logger.info('未发现@Serializable类')
        return
      }

      Logger.info(`发现 ${analysisResult.size} 个@Serializable类`)

      // 执行代码生成
      const generationService = this.engine.getGenerationService()
      const pathMapper = new CLIPathMapper(context)

      const generationResult = generationService.generateCode(analysisResult, pathMapper)

      Logger.info(`增量生成完成，生成 ${generationResult.generatedFiles.length} 个文件`)
    } catch (error) {
      Logger.error(`增量代码生成失败: ${error}`)
    }
  }

  onError(error: Error, context: ICLIContext): void {
    Logger.error(`监听任务执行出错: ${error.message}`)
    Logger.error(`模块: ${context.getModuleName()}`)

    // 清理资源
    if (this.watcher) {
      this.watcher.close()
      this.watcher = undefined
    }
  }
}
