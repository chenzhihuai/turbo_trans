import { Serializable } from '@hadss/turbo-trans-core';
import { Animal } from './Animal';

@Serializable()
export class Mammal extends Animal {
  public warm_blooded: boolean;
  private milk_type: string;

  constructor(name: string, dna: string, warm_blooded: boolean, milk_type: string) {
    super(name, dna);
    this.warm_blooded = warm_blooded;
    this.milk_type = milk_type;
  }
}
