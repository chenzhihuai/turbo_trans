import { Serializable } from '@hadss/turbo-trans-core';
import { BaseEntity } from './BaseEntity';

@Serializable()
export class UserEntity extends BaseEntity {
  public username: string;
  private password: string;
  private salt: string;

  constructor(
    id: number,
    createdAt: number,
    updatedAt: number,
    username: string,
    password: string,
    salt: string
  ) {
    super(id, createdAt, updatedAt);
    this.username = username;
    this.password = password;
    this.salt = salt;
  }
}
