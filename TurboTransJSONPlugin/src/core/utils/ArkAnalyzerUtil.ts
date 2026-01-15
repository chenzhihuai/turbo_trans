/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { ArkClass, Scene, SceneConfig } from 'arkanalyzer';
import { SceneOptions } from 'arkanalyzer/lib/Config';
import { Logger } from '../logger/Logger';

/**
 * 类信息接口
 */
export interface ClassInfo {
  className: string;
  filePath: string;
  moduleName: string;
}

/**
 * 缓存键生成器
 */
function createCacheKey(className: string, moduleName?: string): string {
  return moduleName ? `${moduleName}::${className}` : className;
}

export class ArkAnalyzerUtil {
  private static instance: ArkAnalyzerUtil;
  private scene: Scene | null = null;
  private isInitialized: boolean = false;
  /** 缓存: cacheKey -> ClassInfo[] */
  private classCache = new Map<string, ClassInfo[]>();
  /** 全量类名索引缓存 */
  private allClassesIndexed = false;

  private constructor() {
  }

  public static getInstance(): ArkAnalyzerUtil {
    if (!ArkAnalyzerUtil.instance) {
      ArkAnalyzerUtil.instance = new ArkAnalyzerUtil();
    }
    return ArkAnalyzerUtil.instance;
  }

  /**
   * 初始化ArkAnalyzer
   * @param projectRoot 项目根目录
   */
  public init(projectRoot: string): boolean {
    if (this.isInitialized) {
      return true;
    }

    Logger.info('[TurboTrans] Initializing ArkAnalyzerUtil...');
    const startTime = Date.now();

    try {
      this.scene = new Scene();
      const options: SceneOptions = {
        supportFileExts: ['.ets', '.d.ets'],
        projectName: 'TurboTransJSONProject'
      };
      const config = new SceneConfig(options);

      config.buildFromProjectDir(projectRoot);
      this.scene.buildSceneFromProjectDir(config);
      this.scene.buildScene4HarmonyProject();
      this.scene.inferTypes();

      this.isInitialized = true;
      Logger.info(`[TurboTrans] ArkAnalyzerUtil initialized in ${Date.now() - startTime}ms`);
      return true;
    } catch (e) {
      Logger.error('[TurboTrans] Failed to initialize ArkAnalyzerUtil:', e);
      return false;
    }
  }

  /**
   * 根据类名查找所有匹配的类信息
   * @param className 类名
   * @returns 匹配的类信息数组
   */
  public findClassByName(className: string): ClassInfo[] {
    if (!this.ensureInitialized()) {
      return [];
    }

    const cacheKey = createCacheKey(className);
    const cached = this.classCache.get(cacheKey);
    if (cached) {
      Logger.info(`[TurboTrans] Cache hit for class: ${className}`);
      return cached;
    }

    const results = this.searchClassByName(className);
    this.classCache.set(cacheKey, results);
    Logger.info(`[TurboTrans] Found ${results.length} class(es) for: ${className}`);
    return results;
  }

  /**
   * 在指定模块中查找类
   * @param className 类名
   * @param moduleName 模块名
   * @returns 匹配的类信息，未找到返回null
   */
  public findClassInModule(className: string, moduleName: string): ClassInfo | null {
    if (!this.ensureInitialized()) {
      return null;
    }

    const cacheKey = createCacheKey(className, moduleName);
    const cached = this.classCache.get(cacheKey);
    if (cached && cached.length > 0) {
      Logger.info(`[TurboTrans] Cache hit for class: ${className} in module: ${moduleName}`);
      return cached[0];
    }

    const result = this.searchClassInModule(className, moduleName);
    if (result) {
      this.classCache.set(cacheKey, [result]);
    }
    return result;
  }

  public clearCache(): void {
    this.classCache.clear();
    this.allClassesIndexed = false;
    Logger.info('[TurboTrans] Class cache cleared');
  }

  // ==================== 私有辅助方法 ====================

  /**
   * 确保已初始化
   */
  private ensureInitialized(): boolean {
    if (!this.isInitialized || !this.scene) {
      Logger.warn('[TurboTrans] ArkAnalyzerUtil not initialized');
      return false;
    }
    return true;
  }

  /**
   * 从ArkClass提取ClassInfo
   */
  private extractClassInfo(arkClass: ArkClass): ClassInfo {
    const arkFile = arkClass.getDeclaringArkFile();
    return {
      className: arkClass.getName(),
      filePath: arkFile.getFilePath(),
      moduleName: arkFile.getModuleName() ?? ''
    };
  }

  /**
   * 判断文件路径是否为源文件（排除generated目录）
   * @param filePath 文件路径
   * @returns 如果是源文件返回true，如果是generated目录中的文件返回false
   */
  private isSourceFile(filePath: string): boolean {
    const normalizedPath = filePath.replace(/\\/g, '/');
    return !normalizedPath.includes('/generated/');
  }

  /**
   * 搜索指定名称的类
   */
  private searchClassByName(className: string): ClassInfo[] {
    const allClasses = this.scene!.getClasses();
    return allClasses
      .filter(arkClass => arkClass.getName() === className)
      .map(arkClass => this.extractClassInfo(arkClass))
      .filter(classInfo => this.isSourceFile(classInfo.filePath));
  }

  /**
   * 在指定模块中搜索类（支持智能模块名匹配）
   */
  private searchClassInModule(className: string, moduleName: string): ClassInfo | null {
    const allClasses = this.scene!.getClasses();
    const matchingClasses = allClasses
      .filter(arkClass => arkClass.getName() === className)
      .filter(arkClass => {
        const filePath = arkClass.getDeclaringArkFile().getFilePath();
        return this.isSourceFile(filePath);
      });

    if (matchingClasses.length === 0) {
      return null;
    }

    // 如果只有一个匹配，直接返回
    if (matchingClasses.length === 1) {
      return this.extractClassInfo(matchingClasses[0]);
    }

    // 多个匹配时，使用智能模块名匹配
    const targetClass = this.findBestModuleMatch(matchingClasses, moduleName);
    return targetClass ? this.extractClassInfo(targetClass) : null;
  }

  /**
   * 智能匹配模块名，按优先级尝试多种匹配策略
   */
  private findBestModuleMatch(classes: ArkClass[], importModuleName: string): ArkClass | null {
    // 策略1：精确匹配
    const exactMatch = classes.find(c =>
      c.getDeclaringArkFile().getModuleName() === importModuleName
    );
    if (exactMatch) {
      return exactMatch;
    }

    // 策略2：忽略大小写匹配
    const caseInsensitiveMatch = classes.find(c =>
      this.moduleNameEqualsIgnoreCase(c.getDeclaringArkFile().getModuleName(), importModuleName)
    );
    if (caseInsensitiveMatch) {
      return caseInsensitiveMatch;
    }

    // 策略3：去除组织名前缀后匹配
    const normalizedMatch = classes.find(c =>
      this.normalizedModuleNameEquals(c.getDeclaringArkFile().getModuleName(), importModuleName)
    );
    if (normalizedMatch) {
      return normalizedMatch;
    }

    Logger.warn(`[TurboTrans] No module match found for: ${importModuleName}`);
    return null;
  }

  /**
   * 忽略大小写比较模块名
   */
  private moduleNameEqualsIgnoreCase(arkModuleName: string | undefined, importModuleName: string): boolean {
    if (!arkModuleName) {
      return false;
    }
    return arkModuleName.toLowerCase() === importModuleName.toLowerCase();
  }

  /**
   * 标准化模块名后比较
   * 处理情况：
   * - @hadss/turbo-trans-core vs turbo-trans-core
   * - @org/module vs module
   */
  private normalizedModuleNameEquals(arkModuleName: string | undefined, importModuleName: string): boolean {
    if (!arkModuleName) {
      return false;
    }

    const normalizedArk = this.normalizeModuleName(arkModuleName);
    const normalizedImport = this.normalizeModuleName(importModuleName);

    return normalizedArk.toLowerCase() === normalizedImport.toLowerCase();
  }

  /**
   * 标准化模块名：去除组织名前缀
   */
  private normalizeModuleName(moduleName: string): string {
    if (moduleName.startsWith('@')) {
      const parts = moduleName.split('/');
      // @org/module -> module
      return parts.length >= 2 ? parts[1] : moduleName;
    }
    return moduleName;
  }
}
