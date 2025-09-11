import { FileUtil } from '@ohos/hvigor';
import * as path from "path";
import * as fs from "fs";
import {ITaskContext} from '../interfaces';

export default class SerializationPathUtil extends FileUtil {
  static dirname(p: string): string {
    return path.dirname(p);
  }

  static relative(from: string, to: string): string {
    return path.relative(from, to);
  }

  static join(...paths: string[]): string {
    return path.join(...paths);
  }

  static pathResolve(...paths: string[]): string {
    return path.resolve(...paths);
  }

  static exist(filePath: string): boolean {
    return fs.existsSync(filePath);
  }

  /**
   * 计算模块化导入路径
   * 将绝对文件路径转换为模块化导入路径
   * 
   * @param absolutePath 绝对文件路径，例如: /project/sampleentry/src/generated/ets/model/Person.ets
   * @param context 任务上下文，提供模块名称和路径上下文
   * @returns 模块化导入路径，例如: sampleentry/ets/model/Person
   */
  static calculateModularImportPath(absolutePath: string, context: ITaskContext): string {
    const packageName = context.getPackageName();

    const moduleRelativePath = context.calculateSourceRootToModuleRoot(absolutePath);
    
    // 移除文件扩展名
    const pathWithoutExtension = this.removeFileExtension(moduleRelativePath);
    
    // 拼接模块化路径
    return `${packageName}/${pathWithoutExtension}`;
  }

  /**
   * 移除文件扩展名
   * 
   * @param filePath 文件路径
   * @returns 无扩展名的路径
   */
  private static removeFileExtension(filePath: string): string {
    const lastDotIndex = filePath.lastIndexOf('.');
    if (lastDotIndex > 0) {
      return filePath.substring(0, lastDotIndex);
    }
    return filePath;
  }
}