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

// 生成日志内容的方法
export function generateLogContent(obj: ESObject, value: string = '', depth: number = 0): string {
  if (typeof obj === null || obj === undefined) {
    return '解析结果为空';
  }
  let log = `============ 第${depth}层 ============\n`;
  if (Array.isArray(obj)) {
    log += `当前结构为数组，元素个数为: ${obj.length}\n`;
    log += generateLogContent(obj[0], '[0]', depth + 1);
    return log;
  } else if (typeof obj === 'object') {
    const keys = Object.keys(obj);
    log += `当前结构为对象，Key数量为: ${keys.length}\n`;
    log += '展示前三个{Key: Value}：\n';
    const count = Math.min(3, keys.length);
    for (let i = 0; i < count; i++) {
      const key = keys[i];
      let value: ESObject = obj[key];
      log += `{${key}: `;

      if (Array.isArray(value)) {
        log += `Array[${value.length}]}\n`;
      } else if (value && typeof value === 'object') {
        log += `Object{${Object.keys(value).length}}}\n`;
      } else if (value && typeof value === 'string') {
        log += `"${value}"}\n`;
      } else {
        log += `${value}}\n`;
      }
    }

    if (keys.length > 0) {
      const firstKey = keys[0];
      let firstValue: ESObject = obj[firstKey];

      log += exploreDeepValue(firstValue, value + '.' + firstKey, depth + 1);
    }
    return log;
  }
  return `解析结果为基本类型：${obj.toString()}`;
}

function exploreDeepValue(value: ESObject, path: string, depth: number): string {
  let log = `============ 第${depth}层 ============\n` + '深搜到的第一个最底层元素:\n';
  if (depth > 30) { // 防止无限递归
    return log + `${path}: [已达到最大探索深度]\n`;
  }

  if (value === null || value === undefined) {
    return log + `{${path}: ${value}}\n`;
  }

  if (typeof value !== 'object') {
    if (typeof value === 'string') {
      return log + `{${path}: "${value}"}\n`;
    } else {
      return log + `{${path}: ${value}}\n`;
    }
  }

  if (Array.isArray(value)) {
    if (value.length === 0) {
      return log + `{${path}: [] (空数组)}\n`;
    }
    return exploreDeepValue(value[0], path + '.' + '[0]', depth + 1);
  }

  const keys = Object.keys(value);
  if (keys.length === 0) {
    return log + `{${path}: {} (空对象)}\n`;
  }

  const firstKey = keys[0];
  return exploreDeepValue(value[firstKey], path + '.' + firstKey, depth + 1);
}