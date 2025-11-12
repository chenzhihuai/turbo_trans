import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景8: 泛型继承 - 子类新增泛型参数
 * 验证: 子类有自己的泛型参数,同时继承父类泛型
 */
@Serializable()
export class Result<T> {
  public success: boolean;
  private data: T;
  private timestamp: number;

  constructor(success: boolean, data: T, timestamp: number) {
    this.success = success;
    this.data = data;
    this.timestamp = timestamp;
  }
}
