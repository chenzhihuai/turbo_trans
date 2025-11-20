import { Serializable } from '@hadss/turbo-trans-core';

/**
 * 测试场景1: 简单类 - 仅包含私有成员
 * 验证: 私有成员的基础类型序列化
 */
@Serializable()
export class SimplePrivate {
  public name: string;
  public age: number;
  private secret: string;
  private code: number;

  constructor(name: string, age: number, secret: string, code: number) {
    this.name = name;
    this.age = age;
    this.secret = secret;
    this.code = code;
  }
}
