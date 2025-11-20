import { Serializable } from '@hadss/turbo-trans-core';
import { Result } from './Result';

@Serializable()
export class PagedResult<T, M> extends Result<Array<T>> {
  private metadata: M;
  private pageSize: number;

  constructor(
    success: boolean,
    data: Array<T>,
    timestamp: number,
    metadata: M,
    pageSize: number
  ) {
    super(success, data, timestamp);
    this.metadata = metadata;
    this.pageSize = pageSize;
  }
}
