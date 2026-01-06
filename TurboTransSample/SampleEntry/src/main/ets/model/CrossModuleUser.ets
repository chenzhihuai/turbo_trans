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
// 跨模块导入测试
import { Address, BaseEntity, ISerializable, UserStatus } from 'common';

/**
 * 跨模块类型解析测试类
 * 测试场景：
 * 1. 继承跨模块类 (BaseEntity)
 * 2. 使用跨模块枚举 (UserStatus)
 * 3. 实现跨模块接口 (ISerializable)
 * 4. 使用跨模块类作为属性类型 (Address)
 */
@Serializable()
export class CrossModuleUser extends BaseEntity implements ISerializable {
  // 基础属性
  public username: string = '';
  public email: string = '';
  public age: number = 0;
  // 跨模块枚举类型
  public status: UserStatus = UserStatus.PENDING;
  // 跨模块类类型
  public address: Address = new Address();
  // 跨模块类数组
  public addressList: Address[] = [];

  // 实现接口方法
  toJSON(): string {
    return JSON.stringify(this);
  }

  fromJSON(json: string): void {
    const obj: ESObject = JSON.parse(json);
  }
}