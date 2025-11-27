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
import { collections, taskpool, util } from '@kit.ArkTS';
import { LengthMetrics } from '@kit.ArkUI';
import {
  camelCaseAndSendable_simple_test_pb2 as simple,
} from '@hadss/turbotransprotobufcommon';

@HMRouter({ pageUrl: PageRouteConstants.PROTOBUF_SENDABLE })
@Component
export default struct protobufSendable {
  private title: string = '基础类型Sendable序列化';
  private message_simple: simple.Isimple_test_pb2 | undefined = undefined;
  private res_simple: ArrayBuffer | undefined = undefined;
  @State logString: string = '';

  private messageToString(message: simple.Isimple_test_pb2): string {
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

    return lines.join('\n');
  }

  aboutToDisappear(): void {
    this.res_simple = undefined;
    this.message_simple = undefined;
  }

  aboutToAppear(): void {
    this.message_simple = new simple.simple_test_pb2();
    // 整数类型
    this.message_simple.singularInt32 = 1;
    this.message_simple.optionalInt32 = 2;
    this.message_simple.repeatedInt32 = new collections.Array(3, 2147483647);

    this.message_simple.singularInt64 = 4n;
    this.message_simple.optionalInt64 = 5n;
    this.message_simple.repeatedInt64 = new collections.Array(6n, 9007199254740991n);

    this.message_simple.singularUint32 = 7;
    this.message_simple.optionalUint32 = 8;
    this.message_simple.repeatedUint32 = new collections.Array(9, 4294967295);

    this.message_simple.singularUint64 = 10n;
    this.message_simple.optionalUint64 = 11n;
    this.message_simple.repeatedUint64 = new collections.Array(12n, 9007199254740991n);

    this.message_simple.singularSint32 = 13;
    this.message_simple.optionalSint32 = 14;
    this.message_simple.repeatedSint32 = new collections.Array(15, 2147483647);

    this.message_simple.singularSint64 = 16n;
    this.message_simple.optionalSint64 = 17n;
    this.message_simple.repeatedSint64 = new collections.Array(18n, 9007199254740991n);

    // 固定长度整数类型
    this.message_simple.singularFixed32 = 19;
    this.message_simple.optionalFixed32 = 20;
    this.message_simple.repeatedFixed32 = new collections.Array(21);

    this.message_simple.singularFixed64 = 22n;
    this.message_simple.optionalFixed64 = 23n;
    this.message_simple.repeatedFixed64 = new collections.Array(24n);

    this.message_simple.singularSfixed32 = 25;
    this.message_simple.optionalSfixed32 = 26;
    this.message_simple.repeatedSfixed32 = new collections.Array(27);

    this.message_simple.singularSfixed64 = 28n;
    this.message_simple.optionalSfixed64 = 29n;
    this.message_simple.repeatedSfixed64 = new collections.Array(30n);

    // 浮点数类型
    this.message_simple.singularFloat = 31;
    this.message_simple.optionalFloat = 32;
    this.message_simple.repeatedFloat = new collections.Array(33, 3.141592);

    this.message_simple.singularDouble = 34;
    this.message_simple.optionalDouble = 35;
    this.message_simple.repeatedDouble = new collections.Array(36, 2.718281);

    // 布尔类型
    this.message_simple.singularBool = true;
    this.message_simple.optionalBool = true;
    this.message_simple.repeatedBool = new collections.Array(true, false);

    // 字符串类型
    this.message_simple.singularString = "40";
    this.message_simple.optionalString = "41";
    this.message_simple.repeatedString = new collections.Array("42", "hello");

    // 字节类型
    // 字节类型
    this.message_simple.singularBytes = new collections.Uint8Array([0x34, 0x33]);
    this.message_simple.optionalBytes = new collections.Uint8Array([0x34, 0x34]); // "44"
    this.message_simple.repeatedBytes = new collections.Array(
      new collections.Uint8Array([0x34, 0x35]),
      new collections.Uint8Array([0x65, 0x66, 0x67])
    );

    this.logString = this.messageToString(this.message_simple);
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
          console.log("end encode");
          let decoder = util.TextDecoder.create("utf-8");
          this.logString = decoder.decodeToString(new Uint8Array(this.res_simple));
        }).height($r('app.float.vp_40'));
        Button('ProtoBuf反序列化').onClick(async () => {
          console.log("begin decode native");
          if (this.res_simple == undefined) {
            return;
          }
          let ret_simple = simple.simple_test_pb2.decode(this.res_simple as ArrayBuffer) as simple.simple_test_pb2;
          console.log("end decode");
          const hash = util.getHash(ret_simple)
          const taskPoolHash =  await taskpool.execute(getHash,ret_simple)
          if (hash === taskPoolHash) {
            console.log('[Thread] Same execution')
          } else {
            console.log('[Thread] Different execution')
          }
          this.logString = this.messageToString(ret_simple);
        }).height($r('app.float.vp_40'));
      }
      .width('100%');
    };
  };
}

@Concurrent
function getHash(obj:ESObject):number{
  return util.getHash(obj)
}