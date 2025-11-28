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
  lines.push(`\t\t\t\t\t\t"product_id": ${message.orders[0].items[0].product.product_id}`);
  lines.push(`\t\t\t\t\t\t"product_name": ${message.orders[0].items[0].product.product_name}`);
  lines.push(`\t\t\t\t\t\t"unit_price": ${message.orders[0].items[0].product.unit_price}`);
  lines.push(`\t\t\t\t\t}`);
  lines.push(`\t\t\t\t},`);
  lines.push(`\t\t\t\t{`);
  lines.push(`\t\t\t\t\t"quantity": ${message.orders[0].items[1].quantity}`);
  lines.push(`\t\t\t\t\t"total_price": ${message.orders[0].items[1].total_price}`);
  lines.push(`\t\t\t\t\t"product": {`);
  lines.push(`\t\t\t\t\t\t"product_id": ${message.orders[0].items[1].product.product_id}`);
  lines.push(`\t\t\t\t\t\t"product_name": ${message.orders[0].items[1].product.product_name}`);
  lines.push(`\t\t\t\t\t\t"unit_price": ${message.orders[0].items[1].product.unit_price}`);
  lines.push(`\t\t\t\t\t}`);
  lines.push(`\t\t\t\t}`);
  lines.push(`\t\t\t]`);
  lines.push(`\t\t\t"pay_method": ${message.orders[0].pay_method}`);
  lines.push(`\t\t\t"status": ${message.orders[0].status}`);
  lines.push(`\t\t\t"total_amount": ${message.orders[0].total_amount}`);
  lines.push(`\t\t\t"create_time": ${message.orders[0].create_time}`);
  lines.push(`\t\t\t"user": {`);
  lines.push(`\t\t\t\"tuser_id": ${message.orders[0].user.user_id}`);
  lines.push(`\t\t\t\t"username": ${message.orders[0].user.username}`);
  lines.push(`\t\t\t\t"phone": ${message.orders[0].user.phone}`);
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