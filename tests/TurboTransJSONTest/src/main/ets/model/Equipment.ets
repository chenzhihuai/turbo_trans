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

/**
 * 装备类 - 用于测试 @PlainValue 对自定义类的处理
 */
@Serializable()
export class Equipment {
  public name: string = '';
  public function: string = '';

  constructor(name: string = '', functionDesc: string = '') {
    this.name = name;
    this.function = functionDesc;
  }

  // 这个方法在使用 @PlainValue 时无法调用
  public use(): string {
    return `Using ${this.name} for ${this.function}`;
  }
}
