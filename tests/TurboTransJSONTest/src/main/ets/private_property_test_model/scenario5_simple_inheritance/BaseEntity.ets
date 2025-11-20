import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景5: 简单继承 - 父类无泛型
 * 验证: 子类能访问父类私有成员
 */
@Serializable()
export class BaseEntity {
  public id: number;
  private createdAt: number;
  private updatedAt: number;

  constructor(id: number, createdAt: number, updatedAt: number) {
    this.id = id;
    this.createdAt = createdAt;
    this.updatedAt = updatedAt;
  }
}
