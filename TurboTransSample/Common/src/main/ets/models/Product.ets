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
import { BaseEntity } from './BaseEntity';

/**
 * 产品状态枚举 - 用于跨模块枚举解析测试
 */
export enum ProductStatus {
  DRAFT = 'draft',
  ACTIVE = 'active',
  INACTIVE = 'inactive',
  ARCHIVED = 'archived'
}

/**
 * 产品类 - 跨模块@Serializable装饰器测试
 * 测试场景：
 * 1. Common模块中使用@Serializable装饰器
 * 2. 继承跨模块类 (BaseEntity)
 * 3. 使用本模块枚举 (ProductStatus)
 * 4. 供其他模块引用和组合使用
 */
@Serializable()
export class Product extends BaseEntity {
  // 基础属性
  public name: string = '';
  public description: string = '';
  public price: number = 0;
  public stock: number = 0;
  // 本模块枚举类型
  public status: ProductStatus = ProductStatus.DRAFT;
  // 标签数组
  public tags: string[] = [];
  // 是否上架
  public isPublished: boolean = false;
}