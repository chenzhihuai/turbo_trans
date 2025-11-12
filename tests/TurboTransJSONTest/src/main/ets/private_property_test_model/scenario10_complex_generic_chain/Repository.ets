import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景10: 复杂泛型继承链
 * 验证: 多层泛型继承,泛型参数的传递和具体化
 */
@Serializable()
export class Repository<T, ID> {
  public name: string;
  private cache: Map<ID, T>;

  constructor(name: string, cache: Map<ID, T>) {
    this.name = name;
    this.cache = cache;
  }
}
