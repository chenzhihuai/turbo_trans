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
import { Serializable, PlainValue } from '@hadss/turbo-trans-core';
import { Equipment } from './Equipment';

/**
 * 测试场景1: 多维数组使用 @PlainValue 优化
 * 场景说明：GPS路线坐标，使用二维数组存储，数据量大时性能优化明显
 */
@Serializable()
export class UserWithPlainValueArray {
  public id: string = '';
  // 使用 @PlainValue 跳过类型转换，直接使用 JSON 解析的原始数组
  @PlainValue()
  public favoriteRouteCoordinates: number[][] = [];

  constructor(id: string = '', coordinates: number[][] = []) {
    this.id = id;
    this.favoriteRouteCoordinates = coordinates;
  }
}

/**
 * 测试场景2: 自定义类使用 @PlainValue（仅属性访问）
 * 场景说明：只需要访问属性，不需要调用方法的场景
 */
@Serializable()
export class UserWithPlainValueObject {
  public id: string = '';
  // 使用 @PlainValue 跳过类型转换，equipment 将是简单对象
  @PlainValue()
  public equipment: Equipment = new Equipment();

  constructor(id: string = '', equipment: Equipment = new Equipment()) {
    this.id = id;
    this.equipment = equipment;
  }
}

/**
 * 测试场景3: 混合使用 - 部分属性使用 @PlainValue
 * 场景说明：性能敏感的属性使用 @PlainValue，其他属性正常序列化
 */
@Serializable()
export class UserWithMixedProperties {
  public id: string = '';
  // 正常序列化的装备（可以调用方法）
  public primaryEquipment: Equipment = new Equipment();
  // 使用 @PlainValue 的多维数组
  @PlainValue()
  public skillMatrix: number[][] = [];
  // 使用 @PlainValue 的对象（只读属性）
  @PlainValue()
  public secondaryEquipment: Equipment = new Equipment();

  constructor(
    id: string = '',
    primaryEquipment: Equipment = new Equipment(),
    skillMatrix: number[][] = [],
    secondaryEquipment: Equipment = new Equipment()
  ) {
    this.id = id;
    this.primaryEquipment = primaryEquipment;
    this.skillMatrix = skillMatrix;
    this.secondaryEquipment = secondaryEquipment;
  }
}

/**
 * 测试场景4: 三维数组 - 极端性能优化场景
 * 场景说明：3D空间数据或时间序列数据
 */
@Serializable()
export class DataWithMultiDimensionalArray {
  public name: string = '';
  // 三维数组：[时间][经度][纬度]
  @PlainValue()
  public spatialData: number[][][] = [];

  constructor(name: string = '', spatialData: number[][][] = []) {
    this.name = name;
    this.spatialData = spatialData;
  }
}
