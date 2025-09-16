/**
 * 路径相关常量定义
 */
export class PathConstants {
  /** 默认源代码根目录 */
  static readonly DEFAULT_SOURCE_ROOT = './src/main'
  
  /** 生成代码根目录 */
  static readonly GENERATED_ROOT = './src/generated'
  
  /** 支持的文件扩展名 */
  static readonly SUPPORTED_FILE_EXTENSIONS = ['.ets']
  
  /** 默认扫描目录 */
  static readonly DEFAULT_SCAN_DIRS = ['src/main/ets']
}