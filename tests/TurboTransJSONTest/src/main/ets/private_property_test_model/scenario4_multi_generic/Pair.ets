import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景4: 多泛型参数类
 * 验证: 多个泛型参数在私有成员中的使用
 */
@Serializable()
export class Pair<K, V> {
  public id: number;
  private key: K;
  private value: V;
  private history: Array<V>;

  constructor(id: number, key: K, value: V, history: Array<V>) {
    this.id = id;
    this.key = key;
    this.value = value;
    this.history = history;
  }
}
