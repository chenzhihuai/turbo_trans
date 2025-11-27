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
import { LengthMetrics } from '@kit.ArkUI';
import { util } from '@kit.ArkTS';
import { CaseDescriptor, LogContainer, NavBar, PageRouteConstants } from 'common';
import {
  defaultPatternAndNoSendable_oneof_test_pb3 as oneof,
  defaultPatternAndNoSendable_map_test_pb3 as map
} from '@hadss/turbotransprotobufcommon';

@HMRouter({ pageUrl: PageRouteConstants.PROTOBUF_COMPLEX_TYPE })
@Component
export default struct protobufComplexType {
  private title: string = '复杂数据类型';
  private message_oneof: oneof.oneof_test_pb3 = new oneof.oneof_test_pb3();
  private message_map: map.map_test_pb3 = new map.map_test_pb3();
  private res_oneof: ArrayBuffer | undefined = undefined;
  private res_map: ArrayBuffer | undefined = undefined;
  @State logString: string = '';

  private messageToString(message_oneof: oneof.oneof_test_pb3, message_map: map.map_test_pb3): string {
    let result = '{\n=== oneof_test_pb3 ===\n';
    // oneof字段格式化
    result += '  string_int32_1: ' + (message_oneof.string_int32_1) + ',\n';
    result += '  string_enum_1: ' + (message_oneof.string_enum_1) + ',\n';
    result += '  string_message_1: { content: "' + (message_oneof.string_message_1?.content) + '" },\n';
    result += '  onlyone_0: "' + (message_oneof.onlyone_0) + '",\n';

    result += '=== map_test_pb3 ===\n{\n';
    // 32位整数类型 - 直接遍历
    result += '  map_int32_int32: new Map([\n';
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
    result += '  map_int64_int64: new Map([\n';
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
    result += '  map_uint32_uint32: new Map([\n';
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
    result += '  map_uint64_uint64: new Map([\n';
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
    result += '  map_sint32_sint32: new Map([\n';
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
    result += '  map_sint64_sint64: new Map([\n';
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
    result += '  map_fixed32_fixed32: new Map([\n';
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
    result += '  map_fixed64_fixed64: new Map([\n';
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
    result += '  map_sfixed32_sfixed32: new Map([\n';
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
    result += '  map_sfixed64_sfixed64: new Map([\n';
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
    result += '  map_bool_bool: new Map([\n';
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
    result += '  map_string_string: new Map([\n';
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
    result += '  map_string_float: new Map([\n';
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
    result += '  map_string_double: new Map([\n';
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
    result += '  map_string_bytes: new Map([\n';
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
    result += '  map_string_enum: new Map([\n';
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
    result += '  map_string_message: new Map([\n';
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

  aboutToAppear(): void {
    this.message_oneof.string_int32_0 = "hello";
    this.message_oneof.string_int32_1 = 123;
    this.message_oneof.string_enum_0 = "abc";
    this.message_oneof.string_enum_1 = oneof.oneof_test_pb3_enum.ONEOF_TEST_PB3_INACTIVE;
    this.message_oneof.string_message_0 = "boss";
    let message = new oneof.oneof_test_pb3_message();
    message.content = "嵌套消息内容";
    this.message_oneof.string_message_1 = message;
    this.message_oneof.onlyone_0 = "唯一字段值";

    this.message_map.map_int32_int32 = new Map<number, number>([[1, 100], [2, 200]]);
    this.message_map.map_int64_int64 = new Map<bigint, bigint>([[1000n, 10000n]]);
    this.message_map.map_uint32_uint32 = new Map<number, number>([[1, 100]]);
    this.message_map.map_uint64_uint64 = new Map<bigint, bigint>([[1000n, 10000n]]);
    this.message_map.map_sint32_sint32 = new Map<number, number>([[1, 100], [3, 200]]);
    this.message_map.map_sint64_sint64 = new Map<number | bigint, number | bigint>([[1000n, 10000n], [10, 100]]);
    this.message_map.map_fixed32_fixed32 = new Map<number, number>([[1, 100]]);
    this.message_map.map_fixed64_fixed64 = new Map<number | bigint, number | bigint>([[1, 100], [1000n, 10000n]]);
    this.message_map.map_sfixed32_sfixed32 = new Map<number, number>([[1, 100]]);
    this.message_map.map_sfixed64_sfixed64 = new Map<bigint, bigint>([[1000n, 10000n]]);
    this.message_map.map_bool_bool = new Map<boolean, boolean>([[true, true]]);
    this.message_map.map_string_string = new Map<string, string>([["abc", "value"]]);
    this.message_map.map_string_float = new Map<string, number>([["abc", 3.14]]);
    this.message_map.map_string_double = new Map<string, number>([["key", 2.71828]]);
    this.message_map.map_string_bytes = new Map<string, Uint8Array>([["key", new Uint8Array([65, 66, 67])]]);
    this.message_map.map_string_enum = new Map<string, number>([["key", 1]]);
    this.message_map.map_string_message = new Map<string, map.Imap_test_pb3_inner>([["msg1", { content: "消息内容" }]]);

    this.logString = this.messageToString(this.message_oneof, this.message_map);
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
          this.res_oneof = oneof.oneof_test_pb3.encode(this.message_oneof) as ArrayBuffer;
          this.res_map = map.map_test_pb3.encode(this.message_map) as ArrayBuffer;
          console.log("end encode");
          let decoder = util.TextDecoder.create("utf-8");
          this.logString = decoder.decodeToString(new Uint8Array(this.res_oneof)) +
          decoder.decodeToString(new Uint8Array(this.res_map));
        }).height($r('app.float.vp_40'));
        Button('ProtoBuf反序列化').onClick(() => {
          console.log("begin decode native");
          if (this.res_oneof == undefined) {
            return;
          }
          let ret_simple = oneof.oneof_test_pb3.decode(this.res_oneof as ArrayBuffer) as oneof.oneof_test_pb3;
          let ret_enum = map.map_test_pb3.decode(this.res_map as ArrayBuffer) as map.map_test_pb3;
          console.log("end decode");
          this.logString = this.messageToString(ret_simple, ret_enum);
        }).height($r('app.float.vp_40'));
      }
      .width('100%');
    };
  }
}