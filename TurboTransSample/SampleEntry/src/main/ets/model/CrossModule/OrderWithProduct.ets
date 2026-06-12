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
// 跨模块导入：Product类带有@Serializable装饰器
import { Product } from 'common';

/**
 * 订单状态枚举
 */
export enum OrderStatus {
  PENDING = 'pending',
  PAID = 'paid',
  SHIPPED = 'shipped',
  DELIVERED = 'delivered',
  CANCELLED = 'cancelled'
}

/**
 * 订单类 - 跨模块@Serializable类型引用测试
 * 测试场景：
 * 1. 本类使用@Serializable装饰器
 * 2. 属性product引用跨模块的@Serializable类(Product)
 * 3. 属性productList引用跨模块@Serializable类数组
 * 4. 验证跨模块序列化器的正确导入和使用
 */
@Serializable()
export class OrderWithProduct {
  // 订单基础信息
  public orderId: string = '';
  public orderTime: string = '';
  public totalAmount: number = 0;
  public status: OrderStatus = OrderStatus.PENDING;
  // 跨模块@Serializable类作为属性（单个）
  public product: Product = new Product();
  // 跨模块@Serializable类作为属性（数组）
  public productList: Product[] = [];
  // 购买数量
  public quantity: number = 1;
  // 备注
  public remark: string = '';
}