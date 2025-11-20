import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景12: 混合公共和私有成员
 * 验证: 大量属性混合,确保顺序和索引正确
 */
@Serializable()
export class MixedVisibility {
  public field1: string;
  private field2: number;
  public field3: boolean;
  private field4: string;
  public field5: number;
  private field6: Array<string>;
  public field7: Map<string, number>;
  private field8: bigint;

  constructor(
    field1: string,
    field2: number,
    field3: boolean,
    field4: string,
    field5: number,
    field6: Array<string>,
    field7: Map<string, number>,
    field8: bigint
  ) {
    this.field1 = field1;
    this.field2 = field2;
    this.field3 = field3;
    this.field4 = field4;
    this.field5 = field5;
    this.field6 = field6;
    this.field7 = field7;
    this.field8 = field8;
  }
}
