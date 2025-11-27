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
  camelCaseAndNoSendable_simple_test_pb2 as simple,
  defaultPatternAndNoSendable_enum_test_pb3 as enum_pb3
} from '@hadss/turbotransprotobufcommon';

@HMRouter({ pageUrl: PageRouteConstants.PROTOBUF_BASIC_TYPE })
@Component
export default struct protobufBasicType {
  private title: string = '基础类型序列化';
  private message_simple: simple.Isimple_test_pb2 | undefined = undefined;
  private message_enum: enum_pb3.Ienum_test_pb3 | undefined = undefined;
  private res_simple: ArrayBuffer | undefined = undefined;
  private res_enum: ArrayBuffer | undefined = undefined;
  @State logString: string = '';

  private messageToString(message: simple.Isimple_test_pb2,
    message_enum: enum_pb3.Ienum_test_pb3): string {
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
    lines.push(`  optional_int64: ${message.optionalInt64}n,`);
    lines.push(`  repeated_int64: [${message.repeatedInt64?.map(v => typeof v === 'bigint' ? `${v}n` :
      v).join(', ')}],`);
    lines.push('');

    // 32位无符号整数
    lines.push(`  singular_uint32: ${message.singularUint32},`);
    lines.push(`  optional_uint32: ${message.optionalUint32},`);
    lines.push(`  repeated_uint32: [${message.repeatedUint32?.join(', ')}],`);
    lines.push('');

    // 64位无符号整数
    lines.push(`  singular_uint64: ${message.singularUint64},`);
    lines.push(`  optional_uint64: ${message.optionalUint64}n,`);
    lines.push(`  repeated_uint64: [${message.repeatedUint64?.map(v => typeof v === 'bigint' ? `${v}n` :
      v).join(', ')}],`);
    lines.push('');

    // 有符号整数 (变长编码)
    lines.push(`  singular_sint32: ${message.singularSint32},`);
    lines.push(`  optional_sint32: ${message.optionalSint32},`);
    lines.push(`  repeated_sint32: [${message.repeatedSint32?.join(', ')}],`);
    lines.push('');

    // 64位有符号整数 (变长编码)
    lines.push(`  singular_sint64: ${message.singularSint64},`);
    lines.push(`  optional_sint64: ${message.optionalSint64}n,`);
    lines.push(`  repeated_sint64: [${message.repeatedSint64?.map(v => typeof v === 'bigint' ? `${v}n` :
      v).join(', ')}],`);
    lines.push('');

    // 32位固定长度整数
    lines.push(`  singular_fixed32: ${message.singularFixed32},`);
    lines.push(`  optional_fixed32: ${message.optionalFixed32},`);
    lines.push(`  repeated_fixed32: [${message.repeatedFixed32?.join(', ')}],`);
    lines.push('');

    // 64位固定长度整数
    lines.push(`  singular_fixed64: ${message.singularFixed64},`);
    lines.push(`  optional_fixed64: ${message.optionalFixed64}n,`);
    lines.push(`  repeated_fixed64: [${message.repeatedFixed64?.map(v => typeof v === 'bigint' ? `${v}n` :
      v).join(', ')}],`);
    lines.push('');

    // 32位有符号固定长度整数
    lines.push(`  singular_sfixed32: ${message.singularSfixed32},`);
    lines.push(`  optional_sfixed32: ${message.optionalSfixed32},`);
    lines.push(`  repeated_sfixed32: [${message.repeatedSfixed32?.join(', ')}],`);
    lines.push('');

    // 64位有符号固定长度整数
    lines.push(`  singular_sfixed64: ${message.singularSfixed64},`);
    lines.push(`  optional_sfixed64: ${message.optionalSfixed64}n,`);
    lines.push(`  repeated_sfixed64: [${message.repeatedSfixed64?.map(v => typeof v === 'bigint' ? `${v}n` :
      v).join(', ')}],`);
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

    lines.push('');
    lines.push('=== enum_test_pb3 ===');
    lines.push('{');
    lines.push(`  singular_integer_enum: ${message_enum.singular_integer_enum},`);
    lines.push(`  optional_integer_enum: ${message_enum.optional_integer_enum},`);
    lines.push(`  repeated_integer_enum: [${message_enum.repeated_integer_enum?.join(', ')}],`);
    lines.push(`  inner_enum_: ${message_enum.inner_enum_},`);
    lines.push('}');

    return lines.join('\n');
  }

  aboutToDisappear(): void {
    this.res_simple = undefined;
    this.res_enum = undefined;
    this.message_simple = undefined;
    this.message_enum = undefined;
  }

  aboutToAppear(): void {
    this.message_simple = {
      // 32位有符号整数
      singularInt32: 100,
      optionalInt32: 200,
      repeatedInt32: [1, 2, 3, 4, 5],

      // 64位有符号整数 (支持 number 和 bigint)
      singularInt64: 1000,
      optionalInt64: 2000n, // 使用 bigint
      repeatedInt64: [1000n, 2000n, 3000n],

      // 32位无符号整数
      singularUint32: 300,
      optionalUint32: 400,
      repeatedUint32: [10, 20, 30],

      // 64位无符号整数 (支持 number 和 bigint)
      singularUint64: 5000n,
      optionalUint64: 6000n, // 使用 bigint
      repeatedUint64: [5000n, 6000n, 7000n],

      // 有符号整数 (变长编码)
      singularSint32: -100,
      optionalSint32: -200,
      repeatedSint32: [-1, -2, -3],

      // 64位有符号整数 (变长编码)
      singularSint64: -1000n,
      optionalSint64: -2000n,
      repeatedSint64: [-1000n, -2000n, -3000n],

      // 32位固定长度整数
      singularFixed32: 123456,
      optionalFixed32: 654321,
      repeatedFixed32: [111, 222, 333],

      // 64位固定长度整数
      singularFixed64: 1234567890n,
      optionalFixed64: 9876543210n,
      repeatedFixed64: [111111n, 222222n, 333333n],

      // 32位有符号固定长度整数
      singularSfixed32: -123456,
      optionalSfixed32: -654321,
      repeatedSfixed32: [-111, -222, -333],

      // 64位有符号固定长度整数
      singularSfixed64: -1234567890n,
      optionalSfixed64: -9876543210n,
      repeatedSfixed64: [-111111n, -222222n, -333333n],

      // 浮点数
      singularFloat: 3.14,
      optionalFloat: 2.718,
      repeatedFloat: [1.1, 2.2, 3.3],

      // 双精度浮点数
      singularDouble: 3.14159265359,
      optionalDouble: 2.71828182846,
      repeatedDouble: [1.111, 2.222, 3.333],

      // 布尔值
      singularBool: true,
      optionalBool: false,
      repeatedBool: [true, false, true],

      // 字符串
      singularString: "Hello, World!",
      optionalString: "Optional String",
      repeatedString: ["apple", "banana", "cherry"],

      // 字节数组
      singularBytes: new Uint8Array([0x48, 0x65, 0x6c, 0x6c, 0x6f]), // "Hello" in bytes
      optionalBytes: new Uint8Array([12, 45, 67, 89, 123, 255, 0, 42]),
      repeatedBytes: [
        new Uint8Array([0x61, 0x62, 0x63]), // "abc"
        new Uint8Array([0x64, 0x65, 0x66]), // "def"
        new Uint8Array([0x67, 0x68, 0x69])// "ghi"
      ]
    };
    this.message_enum = {
      singular_integer_enum: 2,
      optional_integer_enum: 1,
      repeated_integer_enum: [0, 1, 2],
      inner_enum_: 3
    };
    this.logString = this.messageToString(this.message_simple, this.message_enum);
  }

  build() {
    Column() {
      Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Stretch }) {
        NavBar({ title: this.title });
        CaseDescriptor({
          desc: this.title
        });
        LogContainer({ logString: this.logString });
      }.height('80%');

      Flex({
        direction: FlexDirection.Column,
        alignItems: ItemAlign.Stretch,
        space: { main: LengthMetrics.vp(8) }
      }) {
        Button('ProtoBuf序列化').onClick(() => {
          console.log("begin encode native");
          let simpleCls = simple.simple_test_pb2.create(this.message_simple);
          this.res_simple = simple.simple_test_pb2.encode(simpleCls);
          let enumCls = enum_pb3.enum_test_pb3.create(this.message_enum);
          this.res_enum = enum_pb3.enum_test_pb3.encode(enumCls);
          console.log("end encode");
          let decoder = util.TextDecoder.create("utf-8");
          this.logString = decoder.decodeToString(new Uint8Array(this.res_simple)) +
          decoder.decodeToString(new Uint8Array(this.res_enum));
        }).height($r('app.float.vp_40'));
        Button('ProtoBuf反序列化').onClick(() => {
          console.log("begin decode native");
          if (this.res_simple == undefined) {
            return;
          }
          let ret_simple = simple.simple_test_pb2.decode(this.res_simple as ArrayBuffer) as simple.simple_test_pb2;
          let ret_enum = enum_pb3.enum_test_pb3.decode(this.res_enum as ArrayBuffer) as enum_pb3.enum_test_pb3;
          console.log("end decode");
          this.logString = this.messageToString(ret_simple, ret_enum);
        }).height($r('app.float.vp_40'));
      }
      .width('100%');
    };
  };
}