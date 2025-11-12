import { Serializable } from '@hadss/turbo-trans-core';
import { GenericContainer } from './GenericContainer';

@Serializable()
export class StringContainer extends GenericContainer<string> {
  private encoding: string;

  constructor(name: string, data: string, cache: string, encoding: string) {
    super(name, data, cache);
    this.encoding = encoding;
  }
}
