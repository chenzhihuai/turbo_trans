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
import { collections } from '@kit.ArkTS';
import { CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import { oneof_test_pb3, oneof_test_pb3_enum, oneof_test_pb3_message } from '../protobuf/oneof_test_pb3';
import { Imap_test_pb3_inner, map_test_pb3, map_test_pb3_inner } from '../protobuf/map_test_pb3';

@HMRouter({ pageUrl: PageRouteConstants.PROTOBUF_COMPLEX_TYPE })
@Component
export default struct protobufComplexType {
  private title: string = '复杂数据类型';
  private message_oneof: oneof_test_pb3 = new oneof_test_pb3();
  private message_map: map_test_pb3 = new map_test_pb3();
  private res_oneof: ArrayBuffer | undefined = undefined;
  private res_map: ArrayBuffer | undefined = undefined;
  @State logString: string = '';

  private messageToString(message_oneof: oneof_test_pb3, message_map: map_test_pb3): string {
    let result = '{\n=== oneof_test_pb3 ===\n';
    // oneof字段格式化
    result += '  string_int32_1: ' + (message_oneof.string_int32_1) + ',\n';
    result += '  string_enum_1: ' + (message_oneof.string_enum_1) + ',\n';
    result += '  string_message_1: { content: "' + (message_oneof.string_message_1?.content) + '" },\n';
    result += '  onlyone_0: "' + (message_oneof.onlyone_0) + '",\n';

    result += '=== map_test_pb3 ===\n{\n';
    // 32位整数类型 - 直接遍历
    result += '  map_int32_int32: new collections.Map([\n';
    let isFirst = true;
    for (const entry of message_map.map_int32_int32.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    [' + key + ', ' + value + ']';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // 64位整数类型 - 直接遍历
    result += '  map_int64_int64: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_int64_int64.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0] as bigint;
      const value = entry[1] as bigint;
      result += '    [' + key + 'n, ' + value + 'n]';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // uint32类型
    result += '  map_uint32_uint32: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_uint32_uint32.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    [' + key + ', ' + value + ']';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // uint64类型
    result += '  map_uint64_uint64: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_uint64_uint64.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0] as bigint;
      const value = entry[1] as bigint;
      result += '    [' + key + 'n, ' + value + 'n]';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // sint32类型
    result += '  map_sint32_sint32: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_sint32_sint32.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    [' + key + ', ' + value + ']';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // sint64类型
    result += '  map_sint64_sint64: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_sint64_sint64.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0] as bigint;
      const value = entry[1] as bigint;
      result += '    [' + key + 'n, ' + value + 'n]';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // fixed32类型
    result += '  map_fixed32_fixed32: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_fixed32_fixed32.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    [' + key + ', ' + value + ']';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // fixed64类型
    result += '  map_fixed64_fixed64: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_fixed64_fixed64.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0] as bigint;
      const value = entry[1] as bigint;
      result += '    [' + key + 'n, ' + value + 'n]';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // sfixed32类型
    result += '  map_sfixed32_sfixed32: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_sfixed32_sfixed32.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    [' + key + ', ' + value + ']';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // sfixed64类型
    result += '  map_sfixed64_sfixed64: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_sfixed64_sfixed64.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0] as bigint;
      const value = entry[1] as bigint;
      result += '    [' + key + 'n, ' + value + 'n]';
      isFirst = false;
    }
    result += '\n  ]),\n\n';


    // bool类型
    result += '  map_bool_bool: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_bool_bool.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    [' + key + ', ' + value + ']';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // string-string类型
    result += '  map_string_string: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_string_string.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    ["' + key + '", "' + value + '"]';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // string-float类型
    result += '  map_string_float: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_string_float.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    ["' + key + '", ' + value + ']';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // string-double类型
    result += '  map_string_double: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_string_double.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    ["' + key + '", ' + value + ']';
      isFirst = false;
    }
    result += '\n  ]),\n\n';


    // string-bytes类型
    result += '  map_string_bytes: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_string_bytes.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      const bytes = Array.from(value).join(', ');
      result += '    ["' + key + '", new Uint8Array([' + bytes + '])]';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // string-enum类型
    result += '  map_string_enum: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_string_enum.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      result += '    ["' + key + '", ' + value + ']';
      isFirst = false;
    }
    result += '\n  ]),\n';

    // string-message类型
    result += '  map_string_message: new collections.Map([\n';
    isFirst = true;
    for (const entry of message_map.map_string_message.entries()) {
      if (!isFirst) {
        result += ',\n';
      }
      const key = entry[0];
      const value = entry[1];
      const content = value.content || '';
      result += '    ["' + key + '", { content: "' + content + '" }]';
      isFirst = false;
    }
    result += '\n  ])\n';

    result += '}\n}';

    return result;
  }

  printLog(newMsg: string) {
    let message = newMsg;
    this.logString = message;
  }

  aboutToAppear(): void {
    this.message_oneof.string_int32_0 = 'hello';
    this.message_oneof.string_int32_1 = 123;
    this.message_oneof.string_enum_0 = 'abc';
    this.message_oneof.string_enum_1 = oneof_test_pb3_enum.ONEOF_TEST_PB3_INACTIVE;
    this.message_oneof.string_message_0 = 'boss';
    let message = new oneof_test_pb3_message();
    message.content = '嵌套消息内容';
    this.message_oneof.string_message_1 = message;
    this.message_oneof.onlyone_0 = '唯一字段值';

    this.message_map.map_int32_int32 = new collections.Map<number, number>([[1, 100], [2, 200]]);
    this.message_map.map_int64_int64 = new collections.Map<bigint, bigint>([[1000n, 10000n]]);
    this.message_map.map_uint32_uint32 = new collections.Map<number, number>([[1, 100]]);
    this.message_map.map_uint64_uint64 = new collections.Map<bigint, bigint>([[1000n, 10000n]]);
    this.message_map.map_sint32_sint32 = new collections.Map<number, number>([[1, 100], [3, 200]]);
    this.message_map.map_sint64_sint64 =
      new collections.Map<number | bigint, number | bigint>([[1000n, 10000n], [10, 100]]);
    this.message_map.map_fixed32_fixed32 = new collections.Map<number, number>([[1, 100]]);
    this.message_map.map_fixed64_fixed64 =
      new collections.Map<number | bigint, number | bigint>([[1, 100], [1000n, 10000n]]);
    this.message_map.map_sfixed32_sfixed32 = new collections.Map<number, number>([[1, 100]]);
    this.message_map.map_sfixed64_sfixed64 = new collections.Map<bigint, bigint>([[1000n, 10000n]]);
    this.message_map.map_bool_bool = new collections.Map<boolean, boolean>([[true, true]]);
    this.message_map.map_string_string = new collections.Map<string, string>([['abc', 'value']]);
    this.message_map.map_string_float = new collections.Map<string, number>([['abc', 3.14]]);
    this.message_map.map_string_double = new collections.Map<string, number>([['key', 2.71828]]);
    this.message_map.map_string_bytes =
      new collections.Map<string, collections.Uint8Array>([['key', new collections.Uint8Array([65, 66, 67])]]);
    this.message_map.map_string_enum = new collections.Map<string, number>([['key', 1]]);
    const inner = new map_test_pb3_inner();
    inner.content = '消息内容';
    this.message_map.map_string_message = new collections.Map<string, Imap_test_pb3_inner>([['msg1', inner]]);


    try {
      this.res_oneof = oneof_test_pb3.encode(this.message_oneof) as ArrayBuffer;
    } catch (error) {
      this.printLog('序列化失败');
      return;
    }
    try {
      this.res_map = map_test_pb3.encode(this.message_map) as ArrayBuffer;
    } catch (error) {
      this.printLog('序列化失败');
      return;
    }
    let ret_simple: oneof_test_pb3;
    let ret_map: map_test_pb3;
    try {
      ret_simple = oneof_test_pb3.decode(this.res_oneof as ArrayBuffer) as oneof_test_pb3;
    } catch (error) {
      this.printLog('反序列化失败');
      return;
    }
    try {
      ret_map = map_test_pb3.decode(this.res_map as ArrayBuffer) as map_test_pb3;
    } catch (error) {
      this.printLog('反序列化失败');
      return;
    }
    this.printLog(this.messageToString(ret_simple, ret_map));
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
    };
  }
}