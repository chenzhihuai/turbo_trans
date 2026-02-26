/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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

/**
 * 常量后缀
 */
export const CONSTANT_SUFFIX = "_SERIAL_NAME";

/**
 * 获得序列化名称常量名
 * @param className 类名
 * @returns 序列化名称常量名
 */
export function getSerialNameConstantName(className: string): string {
  return `${className}${CONSTANT_SUFFIX}`;
}