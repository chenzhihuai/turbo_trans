import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景2: 混合类型私有成员
 * 验证: 私有成员包含复杂类型(对象、数组等)
 */
@Serializable()
export class ComplexPrivate {
  public id: number;
  private tags: string[];
  private metadata: Map<string, string>;
  private flag: boolean;
  private amount: bigint;

  constructor(
    id: number,
    tags: string[],
    metadata: Map<string, string>,
    flag: boolean,
    amount: bigint
  ) {
    this.id = id;
    this.tags = tags;
    this.metadata = metadata;
    this.flag = flag;
    this.amount = amount;
  }
}
