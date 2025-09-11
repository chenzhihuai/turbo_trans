import * as chokidar from 'chokidar'
import { ITask, Logger } from '../../core';
import { TaskConstants } from '../constants/TaskConstants';
import { ITargetContext } from '../interfaces/ITargetContext';

/**
 * 监听任务
 * 监听文件变化并自动增量生成
 */
export class WatchTask implements ITask {
  readonly taskName: string = TaskConstants.WATCH_TASK
  readonly dependencies: string[] = [] // CLI任务无依赖
  readonly postDependencies: string[] = [] // CLI任务无依赖

  private watcher?: chokidar.FSWatcher

  async run(context: ITargetContext): Promise<void> {
    try {
      Logger.info('开始执行文件监听任务')

      // 构建监听路径
      const watchPaths = context.getCurrentTargetScanFiles()

      Logger.info(`开始监听文件变化: ${watchPaths.join(', ')}`)

      // 创建文件监听器
      this.watcher = chokidar.watch(watchPaths, {
        persistent: true,
        ignoreInitial: false // 初始时也触发一次
      })

      // 设置事件监听器
      this.setupWatchEvents(context)

      Logger.info('文件监听已启动，按 Ctrl+C 停止监听')

      return new Promise(_resolve => {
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
  private setupWatchEvents(context: ITargetContext): void {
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
  private generateCode(context: ITargetContext): void {
  }

  onError(error: Error, context: ITargetContext): void {
    Logger.error(`监听任务执行出错: ${error.message}\n${error.stack}`)

    // 清理资源
    if (this.watcher) {
      this.watcher.close()
      this.watcher = undefined
    }
  }
}
