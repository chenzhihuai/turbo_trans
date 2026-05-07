/*
 * Copyright (c) 2025 Huawei Device Co., Ltd. Licensed under the Apache License, Version 2.0 (the "License"); you may
 * not use this file except in compliance with the License. You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on
 * an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License for the
 * specific language governing permissions and limitations under the License.
 */

package com.hadss.turbotransprotobuf;

/**
 * MapTestPb3Test
 *
 * @Description MapTestPb3Test
 * @since 2025-11-29
 */
public class MapTestPb3Test {
    /**
     * 构造对象并设置值，返回序列化的二进制
     *
     * @return byte[]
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

        builder.putMapStringBytes("bytes_key1", com.google.protobuf.ByteString.copyFrom(new byte[] {0x01, 0x0, 0x03}));
        builder.putMapStringBytes("bytes_key2", com.google.protobuf.ByteString.copyFrom(new byte[] {0x04, 0x05, 0x06}));

        builder.putMapStringEnum("enum_key1", MapTestPb3.map_test_pb3_enum.ACTIVE);
        builder.putMapStringEnum("enum_key2", MapTestPb3.map_test_pb3_enum.INACTIVE);

        MapTestPb3.map_test_pb3_inner inner1 =
            MapTestPb3.map_test_pb3_inner.newBuilder().setContent("inner_content1").build();
        MapTestPb3.map_test_pb3_inner inner2 =
            MapTestPb3.map_test_pb3_inner.newBuilder().setContent("inner_content2").build();
        builder.putMapStringMessage("message_key1", inner1);
        builder.putMapStringMessage("message_key2", inner2);

        MapTestPb3.map_test_pb3 message = builder.build();
        return message.toByteArray();
    }
}
