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

import { Serializable } from '@hadss/turbo-trans-core';
// 跨模块导入测试 - 嵌套类
import { Address } from 'common';

/**
 * 跨模块嵌套类测试
 * 测试场景：
 * 1. 跨模块类作为属性
 * 2. 跨模块类作为数组元素
 * 3. 跨模块类作为可选属性
 */
@Serializable()
export class NestedClassTest {
  public title: string = '';
  // 跨模块类作为必选属性
  public primaryAddress: Address = new Address();
  // 跨模块类作为可选属性
  public secondaryAddress?: Address;
  // 跨模块类数组
  public deliveryAddresses: Address[] = [];
  // Map 类型使用跨模块类
  public addressBook: Map<string, Address> = new Map();
}