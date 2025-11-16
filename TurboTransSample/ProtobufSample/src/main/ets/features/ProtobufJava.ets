/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { HMRouter } from '@hadss/hmrouter';
import { CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { util } from '@kit.ArkTS';
import { LengthMetrics } from '@kit.ArkUI';
import {
  camelCaseAndNoSendable_simple_test_pb2 as simple, pbjs
} from '@hadss/turbotransprotobufcommon';
import long from 'long';

@HMRouter({ pageUrl: PageRouteConstants.PROTOBUF_JAVA })
@Component
export default struct protobufJs {
  private title: string = 'JAVA序列化交互';
  private messageSimple: simple.simple_test_pb2 | pbjs.simple_test_pb2 |undefined = undefined;
  private res_simple: ArrayBuffer |Uint8Array| undefined = undefined;
  @State logString: string = '';

  private messageToString(message: simple.Isimple_test_pb2 | pbjs.simple_test_pb2): string {
    const lines: string[] = [];
    lines.push('{');
    lines.push('=== simple_test_pb2 ===');
    // 32位有符号整数
    lines.push(`  singular_int32: ${message.singularInt32},`);
    lines.push(`  optional_int32: ${message.optionalInt32},`);
    lines.push(`  repeated_int32: [${message.repeatedInt32?.join(', ')}],`);
    lines.push('');

    // 64位有符号整数
    lines.push(`  singular_int64: ${message.singularInt64},`);
    lines.push(`  optional_int64: ${message.optionalInt64},`);
    lines.push(`  repeated_int64: [${message.repeatedInt64?.map((v: number | bigint | long) => typeof v === 'bigint' ?
      `${v}` : v).join(', ')}],`);
    lines.push('');

    // 32位无符号整数
    lines.push(`  singular_uint32: ${message.singularUint32},`);
    lines.push(`  optional_uint32: ${message.optionalUint32},`);
    lines.push(`  repeated_uint32: [${message.repeatedUint32?.join(', ')}],`);
    lines.push('');

    // 64位无符号整数
    lines.push(`  singular_uint64: ${message.singularUint64},`);
    lines.push(`  optional_uint64: ${message.optionalUint64},`);
    lines.push(`  repeated_uint64: [${message.repeatedUint64?.map((v: number | bigint | long) => typeof v === 'bigint' ?
      `${v}` : v).join(', ')}],`);
    lines.push('');

    // 有符号整数 (变长编码)
    lines.push(`  singular_sint32: ${message.singularSint32},`);
    lines.push(`  optional_sint32: ${message.optionalSint32},`);
    lines.push(`  repeated_sint32: [${message.repeatedSint32?.join(', ')}],`);
    lines.push('');

    // 64位有符号整数 (变长编码)
    lines.push(`  singular_sint64: ${message.singularSint64},`);
    lines.push(`  optional_sint64: ${message.optionalSint64},`);
    lines.push(`  repeated_sint64: [${message.repeatedSint64?.map((v: number | bigint | long) => typeof v === 'bigint' ?
      `${Number(v)}` : v).join(', ')}],`);
    lines.push('');

    // 32位固定长度整数
    lines.push(`  singular_fixed32: ${message.singularFixed32},`);
    lines.push(`  optional_fixed32: ${message.optionalFixed32},`);
    lines.push(`  repeated_fixed32: [${message.repeatedFixed32?.join(', ')}],`);
    lines.push('');

    // 64位固定长度整数
    lines.push(`  singular_fixed64: ${message.singularFixed64},`);
    lines.push(`  optional_fixed64: ${message.optionalFixed64},`);
    lines.push(`  repeated_sfixed64: [${message.repeatedSfixed64?.map((v: number | bigint | long) =>
    typeof v === 'bigint' ? `${Number(v)}` : v.toString())?.join(', ')}]`);
    lines.push('');

    // 32位有符号固定长度整数
    lines.push(`  singular_sfixed32: ${message.singularSfixed32},`);
    lines.push(`  optional_sfixed32: ${message.optionalSfixed32},`);
    lines.push(`  repeated_sfixed32: [${message.repeatedSfixed32?.join(', ')}],`);
    lines.push('');

    // 64位有符号固定长度整数
    lines.push(`  singular_sfixed64: ${message.singularSfixed64},`);
    lines.push(`  optional_sfixed64: ${message.optionalSfixed64},`);
    lines.push(`  repeated_sfixed64: [${message.repeatedSfixed64?.map((v: number | bigint | long) => typeof v ===
      'bigint' ? `${Number(v)}` : v.toString())?.join(', ')}]`);
    lines.push('');

    // 浮点数
    lines.push(`  singular_float: ${message.singularFloat},`);
    lines.push(`  optional_float: ${message.optionalFloat},`);
    lines.push(`  repeated_float: [${message.repeatedFloat?.join(', ')}],`);
    lines.push('');

    // 双精度浮点数
    lines.push(`  singular_double: ${message.singularDouble},`);
    lines.push(`  optional_double: ${message.optionalDouble},`);
    lines.push(`  repeated_double: [${message.repeatedDouble?.join(', ')}],`);
    lines.push('');

    // 布尔值
    lines.push(`  singular_bool: ${message.singularBool},`);
    lines.push(`  optional_bool: ${message.optionalBool},`);
    lines.push(`  repeated_bool: [${message.repeatedBool?.join(', ')}],`);
    lines.push('');

    // 字符串
    lines.push(`  singular_string: "${message.singularString}",`);
    lines.push(`  optional_string: "${message.optionalString}",`);
    lines.push(`  repeated_string: [${message.repeatedString?.map(s => `"${s}"`).join(', ')}],`);
    lines.push('');

    // 字节数组
    lines.push(`  singular_bytes: new Uint8Array([${Array.from(message.singularBytes || []).join(', ')}]),`);
    lines.push(`  optional_bytes: new Uint8Array([${Array.from(message.optionalBytes || []).join(', ')}]),`);
    lines.push(`  repeated_bytes: [`);
    message.repeatedBytes?.forEach((bytes, index) => {
      const comma = index < (message.repeatedBytes?.length || 0) - 1 ? ',' : '';
      lines.push(`    new Uint8Array([${Array.from(bytes).join(', ')}])${comma}`);
    });
    lines.push('  ]');
    lines.push('}');

    return lines.join('\n');
  }

  aboutToDisappear(): void {
    this.res_simple = undefined;
    this.messageSimple = undefined;
  }

  aboutToAppear(): void {
    let message = new pbjs.simple_test_pb2();
    // 32位有符号整数
    message.singularInt32 = 85;
    message.optionalInt32 = 167;
    message.repeatedInt32 = [12, 7, 29, 18, 34];

    // 64位有符号整数 (支持 number 和 bigint)
    message.singularInt64 = 2847;
    message.optionalInt64 = 592390071992547;
    message.repeatedInt64 = [9007199254740991, 9007199254740992, 9007199254740993];

    // 32位无符号整数
    message.singularUint32 = 445;
    message.optionalUint32 = 278;
    message.repeatedUint32 = [87, 156, 93];

    // 64位无符号整数
    message.singularUint64 = 7456;
    message.optionalUint64 = 3812;
    message.repeatedUint64 = [9007199254740911, 9007199254740922, 9007199254740933];

    // 有符号整数 (变长编码)
    message.singularSint32 = -156;
    message.optionalSint32 = -89;
    message.repeatedSint32 = [-43, -127, -71];

    // 64位有符号整数 (变长编码)
    message.singularSint64 = -3487;
    message.optionalSint64 = -5926;
    message.repeatedSint64 = [-9007199254740941, -9007199254740942, -9007199254740943];

    // 32位固定长度整数
    message.singularFixed32 = 789123;
    message.optionalFixed32 = 234567;
    message.repeatedFixed32 = [456, 789, 234];

    // 64位固定长度整数
    message.singularFixed64 = 987654321;
    message.optionalFixed64 = 123456789;
    message.repeatedFixed64 = [9007199254740991, 9007199254740992, 9007199254740993];

    // 32位有符号固定长度整数
    message.singularSfixed32 = -456789;
    message.optionalSfixed32 = -234567;
    message.repeatedSfixed32 = [-678, -345, -912];

    // 64位有符号固定长度整数
    message.singularSfixed64 = -876543219;
    message.optionalSfixed64 = -345678912;
    message.repeatedSfixed64 = [-9007199254740991, -9007199254740992, -9007199254740993];

    // 浮点数
    message.singularFloat = 2.47;
    message.optionalFloat = 6.83;
    message.repeatedFloat = [4.7, 1.9, 8.2];

    // 双精度浮点数
    message.singularDouble = 2.71894583792;
    message.optionalDouble = 1.41421356237;
    message.repeatedDouble = [9.876, 5.432, 1.789];

    // 布尔值
    message.singularBool = false;
    message.optionalBool = true;
    message.repeatedBool = [false, true, false];

    // 字符串
    message.singularString = "Welcome to AI World!";
    message.optionalString = "Random Text Data";
    message.repeatedString = ["python", "javascript", "typescript"];

    // 字节数组
    message.singularBytes = new Uint8Array([0x4A, 0x61, 0x76, 0x61, 0x53]); // "JavaS" in bytes
    message.optionalBytes = new Uint8Array([45, 123, 89, 234, 67, 178, 0, 156]);
    message.repeatedBytes = [
      new Uint8Array([0x70, 0x72, 0x6F]), // "pro"
      new Uint8Array([0x67, 0x72, 0x61, 0x6D]), // "gram"
      new Uint8Array([0x65, 0x73, 0x63, 0x72, 0x69, 0x70, 0x74])// "escript"
    ];

    this.messageSimple = message
    this.logString = this.messageToString(this.messageSimple);
  }

  build() {
    Column() {
      Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Stretch }) {
        NavBar({ title: this.title });
        CaseDescriptor({
          desc: this.title
        });
        LogContainer({ logString: this.logString });
      }
      .flexGrow(2)
      .height(0);

      Flex({
        direction: FlexDirection.Column,
        alignItems: ItemAlign.Stretch,
        justifyContent: FlexAlign.Center,
        space: { main: LengthMetrics.vp(8) }
      }) {
        Button('PbJs序列化').onClick(() => {
          console.log("begin PbJs encode native");
          this.res_simple = pbjs.simple_test_pb2.encode(this.messageSimple as simple.simple_test_pb2).finish();
          console.log("end PbJs encode");
          let decoder = util.TextDecoder.create("utf-8");
          this.logString = decoder.decodeToString(this.res_simple as Uint8Array);
        }).height($r('app.float.vp_40'));
        Button('PbJs反序列化').onClick(() => {
          console.log("begin PbJs decode native");
          if(this.res_simple instanceof Uint8Array) {
            let ret_simple = pbjs.simple_test_pb2.decode(this.res_simple);
            this.logString = this.messageToString(ret_simple);
          }else {
            let ret_simple = pbjs.simple_test_pb2.decode( new Uint8Array(this.res_simple));
            this.logString = this.messageToString(ret_simple);``
          }
          console.log("end PbJs decode");
        }).height($r('app.float.vp_40'));
        Button('ProtoBuf序列化').onClick(() => {
          console.log("begin encode native");
          this.res_simple = simple.simple_test_pb2.encode(this.messageSimple as simple.simple_test_pb2);
          console.log("end encode");
          let decoder = util.TextDecoder.create("utf-8");
          this.logString = decoder.decodeToString(new Uint8Array(this.res_simple));
        }).height($r('app.float.vp_40'));
        Button('ProtoBuf反序列化').onClick(() => {
          console.log("begin decode native");
          if(this.res_simple instanceof Uint8Array){
            let ret_simple = simple.simple_test_pb2.decode(this.res_simple.buffer as ArrayBuffer) as simple.simple_test_pb2;
            this.logString = this.messageToString(ret_simple);
          }else {
            let ret_simple = simple.simple_test_pb2.decode(this.res_simple as ArrayBuffer) as simple.simple_test_pb2;
            this.logString = this.messageToString(ret_simple);
          }
          console.log("end decode");
        }).height($r('app.float.vp_40'));
      }
      .flexGrow(1)
      .height(0)
      .width('100%')
      .margin({
        top: 20
      });
    }
    .height('100%');
  };
}