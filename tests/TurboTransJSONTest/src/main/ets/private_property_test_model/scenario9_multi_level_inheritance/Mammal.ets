import { Serializable } from '@hadss/turbo-trans-core';
import { Animal } from './Animal';

@Serializable()
export class Mammal extends Animal {
  public warmBlooded: boolean;
  private milkType: string;

  constructor(name: string, dna: string, warmBlooded: boolean, milkType: string) {
    super(name, dna);
    this.warmBlooded = warmBlooded;
    this.milkType = milkType;
  }
}
