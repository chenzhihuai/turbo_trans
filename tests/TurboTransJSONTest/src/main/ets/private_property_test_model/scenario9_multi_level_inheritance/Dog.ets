import { Serializable } from '@hadss/turbo-trans-core';
import { Mammal } from './Mammal';

@Serializable()
export class Dog extends Mammal {
  public breed: string;
  private chip_id: string;

  constructor(
    name: string,
    dna: string,
    warm_blooded: boolean,
    milk_type: string,
    breed: string,
    chip_id: string
  ) {
    super(name, dna, warm_blooded, milk_type);
    this.breed = breed;
    this.chip_id = chip_id;
  }
}
