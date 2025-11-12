import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景11: 嵌套泛型私有成员
 * 验证: 私有成员类型为嵌套泛型(如 Array<Map<K, V>>)
 */
@Serializable()
export class NestedGeneric<K, V> {
  public id: string;
  private groups: Array<Map<K, V>>;
  private lookup: Map<K, Array<V>>;

  constructor(id: string, groups: Array<Map<K, V>>, lookup: Map<K, Array<V>>) {
    this.id = id;
    this.groups = groups;
    this.lookup = lookup;
  }
}
