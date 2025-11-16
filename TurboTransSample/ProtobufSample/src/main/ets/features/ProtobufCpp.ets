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
import { BaseContainerStyles, CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { util } from '@kit.ArkTS';
import { LengthMetrics } from '@kit.ArkUI';
import { GetSimpleTestPb2EncodeRes, GetSimpleTestPb2DecodeRes } from 'libprotobufsample.so';
import {
  camelCaseAndNoSendable_simple_test_pb2 as simple
} from '@hadss/turbotransprotobufcommon';
import long from 'long';

@HMRouter({ pageUrl: PageRouteConstants.PROTOBUF_CPP })
@Component
export default struct ProtobufCpp {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private messageSimple: simple.simple_test_pb2 |undefined = undefined;
  private title: string = 'cpp序列化交互';
  @State logString: string = '';
  encodeRes: ArrayBuffer | undefined = undefined;

  private messageToString(message: simple.simple_test_pb2): string {
    const lines: string[] = [];
    lines.push('{');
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

  aboutToAppear(): void {
    this.encodeRes = GetSimpleTestPb2EncodeRes();
    this.logString = GetSimpleTestPb2DecodeRes(this.encodeRes);

    let expectedSimple: ESObject = JSON.parse(GetSimpleTestPb2DecodeRes(this.encodeRes));
    this.messageSimple = new simple.simple_test_pb2();
    // 基本数值类型
    this.messageSimple.singularInt32 = expectedSimple['singular_int32'] as number;
    this.messageSimple.optionalInt32 = expectedSimple['optional_int32'] as number;
    this.messageSimple.repeatedInt32 = expectedSimple['repeated_int32'] as number[];

    // 64位整数类型（使用 BigInt）
    this.messageSimple.singularInt64 = BigInt(expectedSimple['singular_int64']);
    this.messageSimple.optionalInt64 = BigInt(expectedSimple['optional_int64']);
    this.messageSimple.repeatedInt64 = (expectedSimple['repeated_int64'] as number[]).map(v => BigInt(v));

    // 无符号32位整数
    this.messageSimple.singularUint32 = expectedSimple['singular_uint32'] as number;
    this.messageSimple.optionalUint32 = expectedSimple['optional_uint32'] as number;
    this.messageSimple.repeatedUint32 = expectedSimple['repeated_uint32'] as number[];

    // 无符号64位整数
    this.messageSimple.singularUint64 = BigInt(expectedSimple['singular_uint64']);
    this.messageSimple.optionalUint64 = BigInt(expectedSimple['optional_uint64']);
    this.messageSimple.repeatedUint64 = (expectedSimple['repeated_uint64'] as number[]).map(v => BigInt(v));

    // 有符号变长编码整数
    this.messageSimple.singularSint32 = expectedSimple['singular_sint32'] as number;
    this.messageSimple.optionalSint32 = expectedSimple['optional_sint32'] as number;
    this.messageSimple.repeatedSint32 = expectedSimple['repeated_sint32'] as number[];

    // 有符号变长编码64位整数
    this.messageSimple.singularSint64 = BigInt(expectedSimple['singular_sint64']);
    this.messageSimple.optionalSint64 = BigInt(expectedSimple['optional_sint64']);
    this.messageSimple.repeatedSint64 = (expectedSimple['repeated_sint64'] as number[]).map(v => BigInt(v));

    // 固定32位整数
    this.messageSimple.singularFixed32 = expectedSimple['singular_fixed32'] as number;
    this.messageSimple.optionalFixed32 = expectedSimple['optional_fixed32'] as number;
    this.messageSimple.repeatedFixed32 = expectedSimple['repeated_fixed32'] as number[];

    // 固定64位整数
    this.messageSimple.singularFixed64 = BigInt(expectedSimple['singular_fixed64']);
    this.messageSimple.optionalFixed64 = BigInt(expectedSimple['optional_fixed64']);
    this.messageSimple.repeatedFixed64 = (expectedSimple['repeated_fixed64'] as number[]).map(v => BigInt(v));

    // 有符号固定32位整数
    this.messageSimple.singularSfixed32 = expectedSimple['singular_sfixed32'] as number;
    this.messageSimple.optionalSfixed32 = expectedSimple['optional_sfixed32'] as number;
    this.messageSimple.repeatedSfixed32 = expectedSimple['repeated_sfixed32'] as number[];

    // 有符号固定64位整数
    this.messageSimple.singularSfixed64 = BigInt(expectedSimple['singular_sfixed64']);
    this.messageSimple.optionalSfixed64 = BigInt(expectedSimple['optional_sfixed64']);
    this.messageSimple.repeatedSfixed64 = (expectedSimple['repeated_sfixed64'] as number[]).map(v => BigInt(v));

    // 浮点数
    this.messageSimple.singularFloat = expectedSimple['singular_float'] as number;
    this.messageSimple.optionalFloat = expectedSimple['optional_float'] as number;
    this.messageSimple.repeatedFloat = expectedSimple['repeated_float'] as number[];

    // 双精度浮点数
    this.messageSimple.singularDouble = expectedSimple['singular_double'] as number;
    this.messageSimple.optionalDouble = expectedSimple['optional_double'] as number;
    this.messageSimple.repeatedDouble = expectedSimple['repeated_double'] as number[];

    // 布尔值
    this.messageSimple.singularBool = expectedSimple['singular_bool'] as boolean;
    this.messageSimple.optionalBool = expectedSimple['optional_bool'] as boolean;
    this.messageSimple.repeatedBool = expectedSimple['repeated_bool'] as boolean[];

    // 字符串
    this.messageSimple.singularString = expectedSimple['singular_string'] as string;
    this.messageSimple.optionalString = expectedSimple['optional_string'] as string;
    this.messageSimple.repeatedString = expectedSimple['repeated_string'] as string[];

    // 字节数组
    this.messageSimple.singularBytes = new Uint8Array(expectedSimple['singular_bytes'] as Uint8Array);
    this.messageSimple.optionalBytes = new Uint8Array(expectedSimple['optional_bytes'] as Uint8Array);
    this.messageSimple.repeatedBytes = (expectedSimple['repeated_bytes'] as Uint8Array[]).map(arr => new Uint8Array(arr));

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
        Button('cpp序列化').onClick(() => {
          console.log("begin cpp encode native");
          let decoder = util.TextDecoder.create("utf-8");
          this.logString = decoder.decodeToString(new Uint8Array(this.encodeRes));
          console.log("end cpp encode");
        }).height($r('app.float.vp_40'));
        Button('cpp反序列化').onClick(() => {
          console.log("begin cpp decode native");
          this.logString = GetSimpleTestPb2DecodeRes(this.encodeRes);
          console.log("end PbJs decode");
        }).height($r('app.float.vp_40'));
        Button('ProtoBuf序列化').onClick(() => {
          console.log("begin encode native");
          let decoder = util.TextDecoder.create("utf-8");
          this.logString = decoder.decodeToString(new Uint8Array(this.encodeRes));
          console.log("end encode");
        }).height($r('app.float.vp_40'));
        Button('ProtoBuf反序列化').onClick(() => {
          console.log("begin decode native");
          this.logString = this.messageToString(this.messageSimple as simple.simple_test_pb2);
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
  }
}