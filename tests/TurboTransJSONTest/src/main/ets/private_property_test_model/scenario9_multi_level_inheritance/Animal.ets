import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景9: 多层继承
 * 验证: 三层继承关系,每层都有私有成员
 */
@Serializable()
export class Animal {
  public name: string;
  private dna: string;

  constructor(name: string, dna: string) {
    this.name = name;
    this.dna = dna;
  }
}
