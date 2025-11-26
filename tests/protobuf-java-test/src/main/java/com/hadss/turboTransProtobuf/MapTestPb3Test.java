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

package com.hadss.turboTransProtobuf;

import java.io.IOException;

/**
 * @Description MapTestPb3Test
 */
public class MapTestPb3Test {
  /**
   * 构造对象并设置值，返回序列化的二进制
   */
  public static byte[] serializeProtobuf() {
    MapTestPb3.map_test_pb3.Builder builder = MapTestPb3.map_test_pb3.newBuilder();

    builder.putMapInt32Int32(1, 100);
    builder.putMapInt32Int32(2, 200);

    builder.putMapInt64Int64(1000L, 10000L);
    builder.putMapInt64Int64(2000L, 20000L);

    builder.putMapUint32Uint32(10, 100);
    builder.putMapUint32Uint32(20, 200);

    builder.putMapUint64Uint64(100L, 1000L);
    builder.putMapUint64Uint64(200L, 2000L);

    builder.putMapSint32Sint32(-1, -10);
    builder.putMapSint32Sint32(-2, -20);

    builder.putMapSint64Sint64(-100L, -1000L);
    builder.putMapSint64Sint64(-200L, -2000L);

    builder.putMapFixed32Fixed32(1000, 10000);
    builder.putMapFixed32Fixed32(2000, 20000);

    builder.putMapFixed64Fixed64(10000L, 100000L);
    builder.putMapFixed64Fixed64(20000L, 200000L);

    builder.putMapSfixed32Sfixed32(-1000, -10000);
    builder.putMapSfixed32Sfixed32(-2000, -20000);

    builder.putMapSfixed64Sfixed64(-10000L, -100000L);
    builder.putMapSfixed64Sfixed64(-20000L, -200000L);

    builder.putMapBoolBool(true, false);
    builder.putMapBoolBool(false, true);

    builder.putMapStringString("key1", "value1");
    builder.putMapStringString("key2", "value2");

    builder.putMapStringFloat("float_key1", 1.1f);
    builder.putMapStringFloat("float_key2", 2.2f);

    builder.putMapStringDouble("double_key1", 11.11);
    builder.putMapStringDouble("double_key2", 22.22);

    builder.putMapStringBytes("bytes_key1", com.google.protobuf.ByteString.copyFrom(new byte[]{1, 2, 3}));
    builder.putMapStringBytes("bytes_key2", com.google.protobuf.ByteString.copyFrom(new byte[]{4, 5, 6}));

    builder.putMapStringEnum("enum_key1", MapTestPb3.map_test_pb3_enum.ACTIVE);
    builder.putMapStringEnum("enum_key2", MapTestPb3.map_test_pb3_enum.INACTIVE);

    MapTestPb3.map_test_pb3_inner inner1 = MapTestPb3.map_test_pb3_inner.newBuilder()
            .setContent("inner_content1")
            .build();
    MapTestPb3.map_test_pb3_inner inner2 = MapTestPb3.map_test_pb3_inner.newBuilder()
            .setContent("inner_content2")
            .build();
    builder.putMapStringMessage("message_key1", inner1);
    builder.putMapStringMessage("message_key2", inner2);

    MapTestPb3.map_test_pb3 message = builder.build();
    return message.toByteArray();
  }

  /**
   * 输入二进制，反序列化并验证结果
   */
  public static boolean deserializeAndVerify(byte[] binaryData) {
    try {
      MapTestPb3.map_test_pb3 deserializedMessage = MapTestPb3.map_test_pb3.parseFrom(binaryData);

      boolean mapInt32Valid = deserializedMessage.getMapInt32Int32Map().get(1) == 100 &&
              deserializedMessage.getMapInt32Int32Map().get(2) == 200;

      boolean mapInt64Valid = deserializedMessage.getMapInt64Int64Map().get(1000L) == 10000L &&
              deserializedMessage.getMapInt64Int64Map().get(2000L) == 20000L;

      boolean mapUint32Valid = deserializedMessage.getMapUint32Uint32Map().get(10) == 100 &&
              deserializedMessage.getMapUint32Uint32Map().get(20) == 200;

      boolean mapUint64Valid = deserializedMessage.getMapUint64Uint64Map().get(100L) == 1000L &&
              deserializedMessage.getMapUint64Uint64Map().get(200L) == 2000L;

      boolean mapSint32Valid = deserializedMessage.getMapSint32Sint32Map().get(-1) == -10 &&
              deserializedMessage.getMapSint32Sint32Map().get(-2) == -20;

      boolean mapSint64Valid = deserializedMessage.getMapSint64Sint64Map().get(-100L) == -1000L &&
              deserializedMessage.getMapSint64Sint64Map().get(-200L) == -2000L;

      boolean mapFixed32Valid = deserializedMessage.getMapFixed32Fixed32Map().get(1000) == 10000 &&
              deserializedMessage.getMapFixed32Fixed32Map().get(2000) == 20000;

      boolean mapFixed64Valid = deserializedMessage.getMapFixed64Fixed64Map().get(10000L) == 100000L &&
              deserializedMessage.getMapFixed64Fixed64Map().get(20000L) == 200000L;

      boolean mapSfixed32Valid = deserializedMessage.getMapSfixed32Sfixed32Map().get(-1000) == -10000 &&
              deserializedMessage.getMapSfixed32Sfixed32Map().get(-2000) == -20000;

      boolean mapSfixed64Valid = deserializedMessage.getMapSfixed64Sfixed64Map().get(-10000L) == -100000L &&
              deserializedMessage.getMapSfixed64Sfixed64Map().get(-20000L) == -200000L;

      boolean mapBoolValid = deserializedMessage.getMapBoolBoolMap().get(true) == false &&
              deserializedMessage.getMapBoolBoolMap().get(false) == true;

      boolean mapStringValid = "value1".equals(deserializedMessage.getMapStringStringMap().get("key1")) &&
              "value2".equals(deserializedMessage.getMapStringStringMap().get("key2"));

      boolean mapFloatValid = Math.abs(deserializedMessage.getMapStringFloatMap().get("float_key1") - 1.1f) < 0.001f &&
              Math.abs(deserializedMessage.getMapStringFloatMap().get("float_key2") - 2.2f) < 0.001f;

      boolean mapDoubleValid = Math.abs(deserializedMessage.getMapStringDoubleMap().get("double_key1") - 11.11) < 0.001 &&
              Math.abs(deserializedMessage.getMapStringDoubleMap().get("double_key2") - 22.22) < 0.001;

      boolean mapBytesValid = deserializedMessage.getMapStringBytesMap().get("bytes_key1").equals(
              com.google.protobuf.ByteString.copyFrom(new byte[]{1, 2, 3})) &&
              deserializedMessage.getMapStringBytesMap().get("bytes_key2").equals(
                      com.google.protobuf.ByteString.copyFrom(new byte[]{4, 5, 6}));

      boolean mapEnumValid = deserializedMessage.getMapStringEnumMap().get("enum_key1") == MapTestPb3.map_test_pb3_enum.ACTIVE &&
              deserializedMessage.getMapStringEnumMap().get("enum_key2") == MapTestPb3.map_test_pb3_enum.INACTIVE;

      boolean mapMessageValid = "inner_content1".equals(deserializedMessage.getMapStringMessageMap().get("message_key1").getContent()) &&
              "inner_content2".equals(deserializedMessage.getMapStringMessageMap().get("message_key2").getContent());

      return mapInt32Valid && mapInt64Valid && mapUint32Valid && mapUint64Valid &&
              mapSint32Valid && mapSint64Valid && mapFixed32Valid && mapFixed64Valid &&
              mapSfixed32Valid && mapSfixed64Valid && mapBoolValid && mapStringValid &&
              mapFloatValid && mapDoubleValid && mapBytesValid && mapEnumValid && mapMessageValid;

    } catch (IOException e) {
      System.err.println("反序列化失败: " + e.getMessage());
      return false;
    }
  }
}
