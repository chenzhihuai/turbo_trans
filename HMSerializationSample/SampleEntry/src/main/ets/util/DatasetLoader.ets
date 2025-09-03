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

import { hilog } from '@kit.PerformanceAnalysisKit';
import { util } from '@kit.ArkTS';
import { common } from '@kit.AbilityKit';

const TAG = 'DatasetLoader';
const DOMAIN = 0x0002;

/**
 * 数据集类型枚举
 */
export enum DatasetType {
  SMALL = 'small',
  MEDIUM = 'medium', 
  LARGE = 'large',
  HUGE = 'huge'
}

/**
 * 数据集信息接口
 */
export interface DatasetInfo {
  name: string;
  type: DatasetType;
  fileName: string;
  description: string;
  estimatedSize: string;
}

/**
 * 数据集加载结果接口
 */
export interface DatasetLoadResult {
  success: boolean;
  data?: string;
  error?: string;
  loadTime: number;
  size: number;
}

/**
 * 数据集加载器
 * 从 GitHub 下载真实的 JSON 数据集并提供缓存功能
 */
export class DatasetLoader {
  // 内存缓存
  private static cache: Map<DatasetType, string> = new Map();
  // 数据集配置
  private static readonly DATASETS: Map<DatasetType, DatasetInfo> = new Map();

  /**
   * 获取所有数据集信息
   */
  static getAllDatasetInfo(): DatasetInfo[] {
    DatasetLoader.initDatasets();
    return Array.from(DatasetLoader.DATASETS.values());
  }

  /**
   * 获取指定数据集信息
   */
  static getDatasetInfo(type: DatasetType): DatasetInfo | undefined {
    DatasetLoader.initDatasets();
    return DatasetLoader.DATASETS.get(type);
  }

  /**
   * 加载数据集
   * @param type 数据集类型
   * @param forceReload 是否强制重新加载
   * @returns 加载结果
   */
  static loadDataset(type: DatasetType, forceReload: boolean = false): DatasetLoadResult {
    const startTime = Date.now();

    // 检查缓存
    if (!forceReload && DatasetLoader.cache.has(type)) {
      const cachedData = DatasetLoader.cache.get(type)!;
      hilog.info(DOMAIN, TAG, `从缓存加载数据集: ${type}`);
      return {
        success: true,
        data: cachedData,
        loadTime: Date.now() - startTime,
        size: cachedData.length
      };
    }

    DatasetLoader.initDatasets();
    const datasetInfo = DatasetLoader.DATASETS.get(type);
    if (!datasetInfo) {
      return {
        success: false,
        error: `未知的数据集类型: ${type}`,
        loadTime: Date.now() - startTime,
        size: 0
      };
    }

    hilog.info(DOMAIN, TAG, `开始从资源文件加载数据集: ${datasetInfo.name}`);

    try {
      // 获取应用上下文
      const resourceMgr = (AppStorage.get('context') as common.Context).resourceManager;

      // 从 rawfile 目录读取文件
      const rawFileData = resourceMgr.getRawFileContentSync(datasetInfo.fileName);

      // 将 ArrayBuffer 转换为字符串

      const decoder = util.TextDecoder.create('utf-8');
      const data = decoder.decodeToString(rawFileData);

      // 验证 JSON 格式
      try {
        JSON.parse(data);
      } catch (parseError) {
        hilog.error(DOMAIN, TAG, `数据集JSON格式无效: ${parseError}`);
        return {
          success: false,
          error: `JSON格式无效: ${parseError}`,
          loadTime: Date.now() - startTime,
          size: 0
        };
      }

      // 缓存数据
      DatasetLoader.cache.set(type, data);

      const loadTime = Date.now() - startTime;
      hilog.info(DOMAIN, TAG, `数据集加载成功: ${datasetInfo.name}, 大小: ${data.length} bytes, 耗时: ${loadTime}ms`);

      return {
        success: true,
        data: data,
        loadTime: loadTime,
        size: data.length
      };
    } catch (error) {
      const errorMsg = `资源文件加载异常: ${error}`;
      hilog.error(DOMAIN, TAG, errorMsg);
      return {
        success: false,
        error: errorMsg,
        loadTime: Date.now() - startTime,
        size: 0
      };
    }
  }

  /**
   * 预加载所有数据集
   */
  static preloadAllDatasets(): Map<DatasetType, DatasetLoadResult> {
    hilog.info(DOMAIN, TAG, '开始预加载所有数据集');

    const results = new Map<DatasetType, DatasetLoadResult>();

    const types: DatasetType[] = [DatasetType.SMALL, DatasetType.MEDIUM, DatasetType.LARGE, DatasetType.HUGE];
    for (const type of types) {
      const result = DatasetLoader.loadDataset(type);
      results.set(type, result);

      if (!result.success) {
        hilog.warn(DOMAIN, TAG, `数据集 ${type} 预加载失败: ${result.error}`);
      }
    }

    return results;
  }

  /**
   * 清除缓存
   */
  static clearCache(type?: DatasetType): void {
    if (type) {
      DatasetLoader.cache.delete(type);
      hilog.info(DOMAIN, TAG, `已清除数据集缓存: ${type}`);
    } else {
      DatasetLoader.cache.clear();
      hilog.info(DOMAIN, TAG, '已清除所有数据集缓存');
    }
  }

  /**
   * 获取缓存状态
   */
  static getCacheStatus(): Map<DatasetType, boolean> {
    const status = new Map<DatasetType, boolean>();
    const types: DatasetType[] = [DatasetType.SMALL, DatasetType.MEDIUM, DatasetType.LARGE, DatasetType.HUGE];
    for (const type of types) {
      status.set(type, DatasetLoader.cache.has(type));
    }
    return status;
  }

  /**
   * 初始化数据集配置
   */
  private static initDatasets(): void {
    if (DatasetLoader.DATASETS.size > 0) {
      return;
    }

    const smallInfo: DatasetInfo = {
      name: 'Small Dataset',
      type: DatasetType.SMALL,
      fileName: 'small.json',
      description: '小型数据集，简单结构，适合快速测试',
      estimatedSize: '~1KB'
    };

    const mediumInfo: DatasetInfo = {
      name: 'Medium Dataset',
      type: DatasetType.MEDIUM,
      fileName: 'github_events.json',
      description: '中型数据集，GitHub事件数据，包含多种事件类型的复杂嵌套结构',
      estimatedSize: '~52KB'
    };

    const largeInfo: DatasetInfo = {
      name: 'Large Dataset',
      type: DatasetType.LARGE,
      fileName: 'twitter.json',
      description: '大型数据集，Twitter状态数据，包含深度嵌套的用户和实体信息',
      estimatedSize: '~500KB'
    };

    const hugeInfo: DatasetInfo = {
      name: 'Huge Dataset',
      type: DatasetType.HUGE,
      fileName: 'gsoc-2018.json',
      description: '超大型数据集，Google Summer of Code 2018项目数据，大型复杂JSON',
      estimatedSize: '~2.5MB'
    };

    DatasetLoader.DATASETS.set(DatasetType.SMALL, smallInfo);
    DatasetLoader.DATASETS.set(DatasetType.MEDIUM, mediumInfo);
    DatasetLoader.DATASETS.set(DatasetType.LARGE, largeInfo);
    DatasetLoader.DATASETS.set(DatasetType.HUGE, hugeInfo);
  }
}