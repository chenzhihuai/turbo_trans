import { serializersModule } from '@hadss/hmserialization-core';
import { IHMJSON, json } from '@hadss/hmserialization-json';
import { PersonSerializer } from '../model/handwritten/serializer/PersonSerializer';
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
      })
    });
  }

  build() {
    Column({ space: 10 }) {
      Text(`Serialized Person: ${this.personJsonString}`);

      Button('Serialize Person')
        .onClick(() => {
          this.personJsonString = this.hmjson.encodeToString(new Person(true, 18, 'Alice'));
        });

      // todo by 叶宁 下面这段代代码没有删除，在实现了反序列化的基础功能后有用.
      // Text(`Deserialized Person: ${JSON.stringify(this.personObject)}`);
      //
      // Button('Deserialize Person')
      //   .onClick(() => {
      //     this.personObject = this.hmjson.decodeFromString<Person>('', Person);
      //   });
      //
      // Text(`Deserialized PersonWithDefaults: ${JSON.stringify(this.personWithDefaultObject)}`);
      //
      // Button('Deserialize PersonWithDefaults')
      //   .onClick(() => {
      //     this.personWithDefaultObject = this.hmjson.decodeFromString<PersonWithDefaults>('', PersonWithDefaults);
      //   });
    }
    .height('100%')
    .width('100%');
  }
}