import { Serializable } from '@hadss/turbo-trans-core';
import { CrudRepository } from './CrudRepository';
import { UserEntity } from '../scenario5_simple_inheritance/UserEntity';

@Serializable()
export class UserRepository extends CrudRepository<UserEntity> {
  private indexByUsername: Map<string, number>;

  constructor(
    name: string,
    cache: Map<number, UserEntity>,
    autoIncrement: number,
    indexByUsername: Map<string, number>
  ) {
    super(name, cache, autoIncrement);
    this.indexByUsername = indexByUsername;
  }
}
