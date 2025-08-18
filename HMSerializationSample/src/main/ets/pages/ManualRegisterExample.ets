import { serializersModule } from '@hadss/hmserialization-core';
import { IHMJSON, json } from '@hadss/hmserialization-json';
import { PersonSerializer } from '../model/handwritten/serializer/PersonSerializer';
import { PersonWithDefaultsSerializer } from '../model/handwritten/serializer/PersonWithDefaultsSerializer';
import { Person } from '../model/Person';
import { PersonWithDefaults } from '../model/PersonWithDefaults';

/**
 * Hilog tag used in this page.
 */
const TAG = 'manual register example';

@Entry
@ComponentV2
struct ManualRegisterExample {
  @Local personJsonString: string | undefined = undefined;
  @Local personObject: Person | undefined = undefined;
  @Local personWithDefaultObject: PersonWithDefaults | undefined = undefined;
  private readonly hmjson = this.buildHmjson();

  private buildHmjson(): IHMJSON {
    return json({
      serializersModule: serializersModule(builder => {
        builder.contextual<Person>(Person, PersonSerializer.INSTANCE);
        builder.contextual<Person>(PersonWithDefaults, PersonWithDefaultsSerializer.INSTANCE);
      })
    });
  }

  build() {
    Column({ space: 10 }) {
      Text(`Serialized Person: ${this.personJsonString}`);

      Button('Serialize Person')
        .onClick(() => {
          this.personJsonString = this.hmjson.encodeToString(new Person(true, 18, 'Tom', 1_000_000n));
        });

      Text(`Deserialized Person: ${this.jsonStringifyCompat(this.personObject)}`);

      Button('Deserialize Person')
        .onClick(() => {
          this.personObject = this.hmjson.decodeFromString<Person>(
            '{"gender":true,"age":32,"name":"An instance of Person","money":88888888}',
            Person
          );
        });

      Text(`Deserialized PersonWithDefaults: ${this.jsonStringifyCompat(this.personWithDefaultObject)}`);

      Button('Deserialize PersonWithDefaults')
        .onClick(() => {
          this.personWithDefaultObject = this.hmjson.decodeFromString<PersonWithDefaults>(
            '{"gender":false,"age":64,"name":"An instance of PersonWithDefaults, and is rich enough to break JSON number precision.","money":999999999999999999999999999}',
            PersonWithDefaults
          );
        });
    }
    .height('100%')
    .width('100%');
  }

  private jsonStringifyCompat(value: object): string {
    return JSON.stringify(value, (_key, value: Object | null | undefined) => {
      if (typeof value === 'bigint') {
        return value.toString();
      }
      return value as Object | null | undefined;
    });
  }
}