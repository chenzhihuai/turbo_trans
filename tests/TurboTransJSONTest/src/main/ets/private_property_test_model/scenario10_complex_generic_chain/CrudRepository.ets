import { Serializable } from '@hadss/turbo-trans-core';
import { Repository } from './Repository';

@Serializable()
export class CrudRepository<T> extends Repository<T, number> {
  private autoIncrement: number;

  constructor(name: string, cache: Map<number, T>, autoIncrement: number) {
    super(name, cache);
    this.autoIncrement = autoIncrement;
  }
}
