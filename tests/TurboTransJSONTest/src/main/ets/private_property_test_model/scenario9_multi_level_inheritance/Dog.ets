import { Serializable } from '@hadss/turbo-trans-core';
import { Mammal } from './Mammal';

@Serializable()
export class Dog extends Mammal {
  public breed: string;
  private chipId: string;

  constructor(
    name: string,
    dna: string,
    warmBlooded: boolean,
    milkType: string,
    breed: string,
    chipId: string
  ) {
    super(name, dna, warmBlooded, milkType);
    this.breed = breed;
    this.chipId = chipId;
  }
}
