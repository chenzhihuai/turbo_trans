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
 * SimpleTestPb3Test
 *
 * @Description SimpleTestPb3Test
 * @since 2025-11-29
 */
public class SimpleTestPb3Test {
    /**
     * addBuild
     *
     * @param builder builder
     */
    private static void addBuild(SimpleTestPb3.simple_test_pb3.Builder builder) {
        builder.setSingularSint64(-1000L);
        builder.setOptionalSint64(-2000L);
        builder.addRepeatedSint64(-3000L);
        builder.addRepeatedSint64(-4000L);

        builder.setSingularFixed32(10000);
        builder.setOptionalFixed32(20000);
        builder.addRepeatedFixed32(30000);
        builder.addRepeatedFixed32(40000);

        builder.setSingularFixed64(100000L);
        builder.setOptionalFixed64(200000L);
        builder.addRepeatedFixed64(300000L);
        builder.addRepeatedFixed64(400000L);

        builder.setSingularSfixed32(-10000);
        builder.setOptionalSfixed32(-20000);
        builder.addRepeatedSfixed32(-30000);
        builder.addRepeatedSfixed32(-40000);

        builder.setSingularSfixed64(-100000L);
        builder.setOptionalSfixed64(-200000L);
        builder.addRepeatedSfixed64(-300000L);
        builder.addRepeatedSfixed64(-400000L);

        builder.setSingularFloat(1.5f);
        builder.setOptionalFloat(2.5f);
        builder.addRepeatedFloat(3.5f);
        builder.addRepeatedFloat(4.5f);

        builder.setSingularDouble(10.5);
        builder.setOptionalDouble(20.5);
        builder.addRepeatedDouble(30.5);
        builder.addRepeatedDouble(40.5);

        builder.setSingularBool(true);
        builder.setOptionalBool(false);
        builder.addRepeatedBool(true);
        builder.addRepeatedBool(false);

        builder.setSingularString("singular string");
        builder.setOptionalString("optional string");
        builder.addRepeatedString("repeated string 1");
        builder.addRepeatedString("repeated string 2");

        builder.setSingularBytes(com.google.protobuf.ByteString.copyFrom(new byte[] {1, 2, 3}));
        builder.setOptionalBytes(com.google.protobuf.ByteString.copyFrom(new byte[] {4, 5, 6}));
        builder.addRepeatedBytes(com.google.protobuf.ByteString.copyFrom(new byte[] {7, 8, 9}));
        builder.addRepeatedBytes(com.google.protobuf.ByteString.copyFrom(new byte[] {10, 11, 12}));
    }

    /**
     * 构造对象并设置值，返回序列化的二进制
     *
     * @return byte[]
     */
    public static byte[] serializeProtobuf() {
        SimpleTestPb3.simple_test_pb3.Builder builder = SimpleTestPb3.simple_test_pb3.newBuilder();

        builder.setSingularInt32(100);
        builder.setOptionalInt32(200);
        builder.addRepeatedInt32(300);
        builder.addRepeatedInt32(400);

        builder.setSingularInt64(1000L);
        builder.setOptionalInt64(2000L);
        builder.addRepeatedInt64(3000L);
        builder.addRepeatedInt64(4000L);

        builder.setSingularUint32(500);
        builder.setOptionalUint32(600);
        builder.addRepeatedUint32(700);
        builder.addRepeatedUint32(800);

        builder.setSingularUint64(5000L);
        builder.setOptionalUint64(6000L);
        builder.addRepeatedUint64(7000L);
        builder.addRepeatedUint64(8000L);

        builder.setSingularSint32(-100);
        builder.setOptionalSint32(-200);
        builder.addRepeatedSint32(-300);
        builder.addRepeatedSint32(-400);

        addBuild(builder);
        SimpleTestPb3.simple_test_pb3 message = builder.build();
        return message.toByteArray();
    }
}
