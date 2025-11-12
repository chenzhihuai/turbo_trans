import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景3: 泛型类 - 单个泛型参数
 * 验证: 泛型参数作为私有成员类型
 */
@Serializable()
export class GenericBox<T> {
  public label: string;
  private value: T;
  private backup: T;

  constructor(label: string, value: T, backup: T) {
    this.label = label;
    this.value = value;
    this.backup = backup;
  }
}
