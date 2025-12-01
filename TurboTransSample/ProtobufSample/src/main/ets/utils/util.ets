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
import { com } from "../protobuf/order_data";
import { Isimple_test_pb2, simple_test_pb2 } from "../protobuf/simple_test_pb2";
import { collections } from "@kit.ArkTS";

export function compareUint8Array(array1: Uint8Array, array2: Uint8Array): string {
  if (array1.length !== array2.length) {
    return `长度不同 (Array1: ${array1.length},Array2:${array2.length})`;
  }
  let diffIndices: number[] = [];
  for (let i = 0; i < array1.length; i++) {
    if (array1[i] !== array2[i]) {
      diffIndices.push(i);
    }
  }
  if (diffIndices.length === 0) {
    return "内容一致";
  }
  return `差异为索引为:${diffIndices.join(',')}`;

}

export function orderQueryResponseToString(message: com.hadss.OrderQueryResponse): string {
  const lines: string[] = [];
  lines.push('=== OrderQueryResponse ===');
  lines.push('{');
  lines.push(`\t"orders": [{`);
  lines.push(`\t\t{`);
  lines.push(`\t\t\t"order_id": ${message.orders[0].order_id}`);
  lines.push(`\t\t\t"items": [`);
  lines.push(`\t\t\t\t{`);
  lines.push(`\t\t\t\t\t"quantity": ${message.orders[0].items[0].quantity}`);
  lines.push(`\t\t\t\t\t"total_price": ${message.orders[0].items[0].total_price}`);
  lines.push(`\t\t\t\t\t"product": {`);
  lines.push(`\t\t\t\t\t\t"product_id": ${message.orders[0].items[0].product?.product_id}`);
  lines.push(`\t\t\t\t\t\t"product_name": ${message.orders[0].items[0].product?.product_name}`);
  lines.push(`\t\t\t\t\t\t"unit_price": ${message.orders[0].items[0].product?.unit_price}`);
  lines.push(`\t\t\t\t\t}`);
  lines.push(`\t\t\t\t},`);
  lines.push(`\t\t\t\t{`);
  lines.push(`\t\t\t\t\t"quantity": ${message.orders[0].items[1].quantity}`);
  lines.push(`\t\t\t\t\t"total_price": ${message.orders[0].items[1].total_price}`);
  lines.push(`\t\t\t\t\t"product": {`);
  lines.push(`\t\t\t\t\t\t"product_id": ${message.orders[0].items[1].product?.product_id}`);
  lines.push(`\t\t\t\t\t\t"product_name": ${message.orders[0].items[1].product?.product_name}`);
  lines.push(`\t\t\t\t\t\t"unit_price": ${message.orders[0].items[1].product?.unit_price}`);
  lines.push(`\t\t\t\t\t}`);
  lines.push(`\t\t\t\t}`);
  lines.push(`\t\t\t]`);
  lines.push(`\t\t\t"pay_method": ${message.orders[0].pay_method}`);
  lines.push(`\t\t\t"status": ${message.orders[0].status}`);
  lines.push(`\t\t\t"total_amount": ${message.orders[0].total_amount}`);
  lines.push(`\t\t\t"create_time": ${message.orders[0].create_time}`);
  lines.push(`\t\t\t"user": {`);
  lines.push(`\t\t\t\"tuser_id": ${message.orders[0].user?.user_id}`);
  lines.push(`\t\t\t\t"username": ${message.orders[0].user?.username}`);
  lines.push(`\t\t\t\t"phone": ${message.orders[0].user?.phone}`);
  lines.push(`\t\t\t}`);
  lines.push(`\t\t}`);
  lines.push(`\t],`);
  lines.push(`\t"total": ${message.total}`);
  lines.push(`}`);
  return lines.join('\n');
}

export function getUint8ArrayChecksum(data: Uint8Array): number {
  const checksum = data.reduce((sum, byte) => sum + byte, 0);
  return checksum;
}

export function simpleTestPb2ToString(message: Isimple_test_pb2): string {
  const lines: string[] = [];
  lines.push('{');
  lines.push('=== simple_test_pb2 ===');
  // 32位有符号整数
  lines.push(`  singular_int32: ${message.singular_int32},`);
  lines.push(`  optional_int32: ${message.optional_int32},`);
  lines.push(`  repeated_int32: [${message.repeated_int32?.join(', ')}],`);
  lines.push('');

  // 64位有符号整数
  lines.push(`  singular_int64: ${message.singular_int64},`);
  lines.push(`  optional_int64: ${message.optional_int64}n,`);
  lines.push(`  repeated_int64: [${message.repeated_int64?.map(v => typeof v === 'bigint' ? `${v}n` :
    v).join(', ')}],`);
  lines.push('');

  // 32位无符号整数
  lines.push(`  singular_uint32: ${message.singular_uint32},`);
  lines.push(`  optional_uint32: ${message.optional_uint32},`);
  lines.push(`  repeated_uint32: [${message.repeated_uint32?.join(', ')}],`);
  lines.push('');

  // 64位无符号整数
  lines.push(`  singular_uint64: ${message.singular_uint64},`);
  lines.push(`  optional_uint64: ${message.optional_uint64}n,`);
  lines.push(`  repeated_uint64: [${message.repeated_uint64?.map(v => typeof v === 'bigint' ? `${v}n` :
    v).join(', ')}],`);
  lines.push('');

  // 有符号整数 (变长编码)
  lines.push(`  singular_sint32: ${message.singular_sint32},`);
  lines.push(`  optional_sint32: ${message.optional_sint32},`);
  lines.push(`  repeated_sint32: [${message.repeated_sint32?.join(', ')}],`);
  lines.push('');

  // 64位有符号整数 (变长编码)
  lines.push(`  singular_sint64: ${message.singular_sint64},`);
  lines.push(`  optional_sint64: ${message.optional_sint64}n,`);
  lines.push(`  repeated_sint64: [${message.repeated_sint64?.map(v => typeof v === 'bigint' ? `${v}n` :
    v).join(', ')}],`);
  lines.push('');

  // 32位固定长度整数
  lines.push(`  singular_fixed32: ${message.singular_fixed32},`);
  lines.push(`  optional_fixed32: ${message.optional_fixed32},`);
  lines.push(`  repeated_fixed32: [${message.repeated_fixed32?.join(', ')}],`);
  lines.push('');

  // 64位固定长度整数
  lines.push(`  singular_fixed64: ${message.singular_fixed64},`);
  lines.push(`  optional_fixed64: ${message.optional_fixed64}n,`);
  lines.push(`  repeated_fixed64: [${message.repeated_fixed64?.map(v => typeof v === 'bigint' ? `${v}n` :
    v).join(', ')}],`);
  lines.push('');

  // 32位有符号固定长度整数
  lines.push(`  singular_sfixed32: ${message.singular_sfixed32},`);
  lines.push(`  optional_sfixed32: ${message.optional_sfixed32},`);
  lines.push(`  repeated_sfixed32: [${message.repeated_sfixed32?.join(', ')}],`);
  lines.push('');

  // 64位有符号固定长度整数
  lines.push(`  singular_sfixed64: ${message.singular_sfixed64},`);
  lines.push(`  optional_sfixed64: ${message.optional_sfixed64}n,`);
  lines.push(`  repeated_sfixed64: [${message.repeated_sfixed64?.map(v => typeof v === 'bigint' ? `${v}n` :
    v).join(', ')}],`);
  lines.push('');

  // 浮点数
  lines.push(`  singular_float: ${message.singular_float},`);
  lines.push(`  optional_float: ${message.optional_float},`);
  lines.push(`  repeated_float: [${message.repeated_float?.join(', ')}],`);
  lines.push('');

  // 双精度浮点数
  lines.push(`  singular_double: ${message.singular_double},`);
  lines.push(`  optional_double: ${message.optional_double},`);
  lines.push(`  repeated_double: [${message.repeated_double?.join(', ')}],`);
  lines.push('');

  // 布尔值
  lines.push(`  singular_bool: ${message.singular_bool},`);
  lines.push(`  optional_bool: ${message.optional_bool},`);
  lines.push(`  repeated_bool: [${message.repeated_bool?.join(', ')}],`);
  lines.push('');

  // 字符串
  lines.push(`  singular_string: "${message.singular_string}",`);
  lines.push(`  optional_string: "${message.optional_string}",`);
  lines.push(`  repeated_string: [${message.repeated_string?.map(s => `"${s}"`).join(', ')}],`);
  lines.push('');

  // 字节数组
  lines.push(`  singular_bytes: new Uint8Array([${Array.from(message.singular_bytes || []).join(', ')}]),`);
  lines.push(`  optional_bytes: new Uint8Array([${Array.from(message.optional_bytes || []).join(', ')}]),`);
  lines.push(`  repeated_bytes: [`);
  message.repeated_bytes?.forEach((bytes, index) => {
    const comma = index < (message.repeated_bytes?.length || 0) - 1 ? ',' : '';
    lines.push(`    new Uint8Array([${Array.from(bytes).join(', ')}])${comma}`);
  });
  lines.push('  ]');
  lines.push('}');

  lines.push('');
  lines.push('}');

  return lines.join('\n');
}

export function genSimpleTestPb2Data() {
  let message_simple = new simple_test_pb2();
  message_simple.singular_int32 = 100;
  message_simple.optional_int32 = 200;
  message_simple.repeated_int32 = new collections.Array(1, 2, 3, 4, 5);

  // 64位有符号整数 (支持 number 和 bigint)
  message_simple.singular_int64 = 1000;
  message_simple.optional_int64 = 2000n;
  message_simple.repeated_int64 = new collections.Array(1000n, 2000n, 3000n);


  // 32位无符号整数
  message_simple.singular_uint32 = 300;
  message_simple.optional_uint32 = 400;
  message_simple.repeated_uint32 = new collections.Array(10, 20, 30);

  // 64位无符号整数 (支持 number 和 bigint)
  message_simple.singular_uint64 = 5000n;
  message_simple.optional_uint64 = 6000n;
  message_simple.repeated_uint64 = new collections.Array(5000n, 6000n, 7000n);

  // 有符号整数 (变长编码)
  message_simple.singular_sint32 = -100;
  message_simple.optional_sint32 = -200;
  message_simple.repeated_sint32 = new collections.Array(-1, -2, -3);

  // 64位有符号整数 (变长编码)
  message_simple.singular_sint64 = -1000n;
  message_simple.optional_sint64 = -2000n;
  message_simple.repeated_sint64 = new collections.Array(1000n, -2000n, -3000n);

  // 32位固定长度整数
  message_simple.singular_fixed32 = 123456;
  message_simple.optional_fixed32 = 654321;
  message_simple.repeated_fixed32 = new collections.Array(111, 222, 333);

  // 64位有符号整数 (变长编码)
  message_simple.singular_fixed64 = 1234567890n;
  message_simple.optional_fixed64 = 9876543210n;
  message_simple.repeated_fixed64 = new collections.Array(111111n, 222222n, 333333n);

  // 32位固定长度整数
  message_simple.singular_sfixed32 = -123456;
  message_simple.optional_sfixed32 = 654321;
  message_simple.repeated_sfixed32 = new collections.Array(-111, -222, -333);

  // 64位有符号整数 (变长编码)
  message_simple.singular_sfixed64 = -1234567890n;
  message_simple.optional_sfixed64 = -9876543210n;
  message_simple.repeated_sfixed64 = new collections.Array(-111111n, -222222n, -333333n);

  //浮点数
  message_simple.singular_float = -3.14;
  message_simple.optional_float = 2.718;
  message_simple.repeated_float = new collections.Array(1.1, 2.2, 3.3);

  //双精度浮点数
  message_simple.singular_double = 3.14159265359;
  message_simple.optional_double = 2.71828182846;
  message_simple.repeated_double = new collections.Array(1.111, 2.222, 3.333);

  //布尔值
  message_simple.singular_bool = true;
  message_simple.optional_bool = false;
  message_simple.repeated_bool = new collections.Array(true, false, true);

  //字符串
  message_simple.singular_string = "Hello, World!";
  message_simple.optional_string = "Optional String";
  message_simple.repeated_string = new collections.Array("apple", "banana", "cherry");

  //字节数组
  message_simple.singular_bytes = new collections.Uint8Array([0x48, 0x65, 0x6c, 0x6c, 0x6f]);
  message_simple.optional_bytes = new collections.Uint8Array([12, 45, 67, 89, 123, 255, 0, 42]);
  message_simple.repeated_bytes =
    new collections.Array(new collections.Uint8Array([0x61, 0x62, 0x63]), // "abc"
      new collections.Uint8Array([0x64, 0x65, 0x66]), // "def"
      new collections.Uint8Array([0x67, 0x68, 0x69])); // "ghi"
  return message_simple;

}