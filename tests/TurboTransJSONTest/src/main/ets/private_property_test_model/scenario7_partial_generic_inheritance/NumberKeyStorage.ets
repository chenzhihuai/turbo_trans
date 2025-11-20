import { Serializable } from '@hadss/turbo-trans-core';
import { Storage } from './Storage';

@Serializable()
export class NumberKeyStorage<V> extends Storage<number, V> {
  private compression: boolean;

  constructor(
    capacity: number,
    items: Map<number, V>,
    defaultValue: V,
    compression: boolean
  ) {
    super(capacity, items, defaultValue);
    this.compression = compression;
  }
}
