import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景6: 泛型继承 - 父类有泛型,子类具体化
 * 验证: 子类完全具体化父类泛型参数
 */
@Serializable()
export class GenericContainer<T> {
  public name: string;
  private data: T;
  private cache: T;

  constructor(name: string, data: T, cache: T) {
    this.name = name;
    this.data = data;
    this.cache = cache;
  }
}
