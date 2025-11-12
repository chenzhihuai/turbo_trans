import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景7: 泛型继承 - 父类有泛型,子类部分具体化
 * 验证: 子类保留部分泛型参数,具体化部分参数
 */
@Serializable()
export class Storage<K, V> {
  public capacity: number;
  private items: Map<K, V>;
  private defaultValue: V;

  constructor(capacity: number, items: Map<K, V>, defaultValue: V) {
    this.capacity = capacity;
    this.items = items;
    this.defaultValue = defaultValue;
  }
}
