import { HMJSON, IHMJSON } from '@hadss/hmserialization-json';
import { Champion } from '../model/Champion';
import { jsonStringifyCompat } from '../util/JSONCompat';

/**
 * Hilog tag used in this page.
 */
const TAG = 'Required example';

@Entry
@ComponentV2
struct RequiredExample {
  @Local decoded1: Champion | undefined;
  @Local decoded2: Champion | undefined;
  @Local decoded3: Champion | undefined;
  private readonly hmjson = this.buildHmjson();
  private readonly toDecode1: string = this.createToDecode1();
  private readonly toDecode2: string = this.createToDecode2();
  private readonly toDecode3: string = this.createToDecode3();

  private buildHmjson(): IHMJSON {
    return HMJSON;
  }

  private createToDecode1(): string {
    return '{"winner":{"gender":true,"age":30,"name":"Super Man","money":88888888}}';
  }

  private createToDecode2(): string {
    return '{"winner":{"gender":true,"age":30,"name":"Super Man","money":88888888},"cashPrize":0}';
  }

  private createToDecode3(): string {
    return '{"winner":{"gender":true,"age":30,"name":"Super Man","money":88888888},"cashPrize":5000000}';
  }

  build() {
    Column({ space: 10 }) {
      Text(`Case 1 result: ${jsonStringifyCompat(this.decoded1)}`);

      Button() {
        Text('Case 1: Decode with no cash prize, will crash.')
          .myTextStyle();
      }
      .myButtonStyle()
      .onClick(() => {
        this.decoded1 = this.hmjson.decodeFromString(this.toDecode1, Champion);
      });

      Text(`Case 2 result: ${jsonStringifyCompat(this.decoded2)}`);

      Button() {
        Text('Case 2: Decode with default cash prize, will success.')
          .myTextStyle();
      }
      .myButtonStyle()
      .onClick(() => {
        this.decoded2 = this.hmjson.decodeFromString(this.toDecode2, Champion);
      });

      Text(`Case 3 result: ${jsonStringifyCompat(this.decoded3)}`);

      Button() {
        Text('Case 3: Decode with non-default cash prize, will success.')
          .myTextStyle();
      }
      .myButtonStyle()
      .onClick(() => {
        this.decoded3 = this.hmjson.decodeFromString(this.toDecode3, Champion);
      });
    }
    .height('100%')
    .width('100%');
  }
}

@Extend(Button)
function myButtonStyle() {
  .borderRadius('50%');
}

@Extend(Text)
function myTextStyle() {
  .padding(8)
  .fontColor(Color.White);
}