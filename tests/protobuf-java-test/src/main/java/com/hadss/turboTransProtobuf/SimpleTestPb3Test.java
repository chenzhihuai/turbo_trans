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
 * @Description
 * @Author zsy
 */
public class SimpleTestPb3Test {
  /**
   * 构造对象并设置值，返回序列化的二进制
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

    builder.setSingularBytes(com.google.protobuf.ByteString.copyFrom(new byte[]{1, 2, 3}));
    builder.setOptionalBytes(com.google.protobuf.ByteString.copyFrom(new byte[]{4, 5, 6}));
    builder.addRepeatedBytes(com.google.protobuf.ByteString.copyFrom(new byte[]{7, 8, 9}));
    builder.addRepeatedBytes(com.google.protobuf.ByteString.copyFrom(new byte[]{10, 11, 12}));

    SimpleTestPb3.simple_test_pb3 message = builder.build();
    return message.toByteArray();
  }

  /**
   * 输入二进制，反序列化并验证结果
   */
  public static boolean deserializeAndVerify(byte[] binaryData) {
    try {
      SimpleTestPb3.simple_test_pb3 deserializedMessage = SimpleTestPb3.simple_test_pb3.parseFrom(binaryData);

      boolean int32Valid = deserializedMessage.getSingularInt32() == 100 &&
              deserializedMessage.getOptionalInt32() == 200 &&
              deserializedMessage.getRepeatedInt32Count() == 2 &&
              deserializedMessage.getRepeatedInt32(0) == 300 &&
              deserializedMessage.getRepeatedInt32(1) == 400;

      boolean int64Valid = deserializedMessage.getSingularInt64() == 1000L &&
              deserializedMessage.getOptionalInt64() == 2000L &&
              deserializedMessage.getRepeatedInt64Count() == 2 &&
              deserializedMessage.getRepeatedInt64(0) == 3000L &&
              deserializedMessage.getRepeatedInt64(1) == 4000L;

      boolean uint32Valid = deserializedMessage.getSingularUint32() == 500 &&
              deserializedMessage.getOptionalUint32() == 600 &&
              deserializedMessage.getRepeatedUint32Count() == 2 &&
              deserializedMessage.getRepeatedUint32(0) == 700 &&
              deserializedMessage.getRepeatedUint32(1) == 800;

      boolean uint64Valid = deserializedMessage.getSingularUint64() == 5000L &&
              deserializedMessage.getOptionalUint64() == 6000L &&
              deserializedMessage.getRepeatedUint64Count() == 2 &&
              deserializedMessage.getRepeatedUint64(0) == 7000L &&
              deserializedMessage.getRepeatedUint64(1) == 8000L;

      boolean sint32Valid = deserializedMessage.getSingularSint32() == -100 &&
              deserializedMessage.getOptionalSint32() == -200 &&
              deserializedMessage.getRepeatedSint32Count() == 2 &&
              deserializedMessage.getRepeatedSint32(0) == -300 &&
              deserializedMessage.getRepeatedSint32(1) == -400;

      boolean sint64Valid = deserializedMessage.getSingularSint64() == -1000L &&
              deserializedMessage.getOptionalSint64() == -2000L &&
              deserializedMessage.getRepeatedSint64Count() == 2 &&
              deserializedMessage.getRepeatedSint64(0) == -3000L &&
              deserializedMessage.getRepeatedSint64(1) == -4000L;

      boolean fixed32Valid = deserializedMessage.getSingularFixed32() == 10000 &&
              deserializedMessage.getOptionalFixed32() == 20000 &&
              deserializedMessage.getRepeatedFixed32Count() == 2 &&
              deserializedMessage.getRepeatedFixed32(0) == 30000 &&
              deserializedMessage.getRepeatedFixed32(1) == 40000;

      boolean fixed64Valid = deserializedMessage.getSingularFixed64() == 100000L &&
              deserializedMessage.getOptionalFixed64() == 200000L &&
              deserializedMessage.getRepeatedFixed64Count() == 2 &&
              deserializedMessage.getRepeatedFixed64(0) == 300000L &&
              deserializedMessage.getRepeatedFixed64(1) == 400000L;

      boolean sfixed32Valid = deserializedMessage.getSingularSfixed32() == -10000 &&
              deserializedMessage.getOptionalSfixed32() == -20000 &&
              deserializedMessage.getRepeatedSfixed32Count() == 2 &&
              deserializedMessage.getRepeatedSfixed32(0) == -30000 &&
              deserializedMessage.getRepeatedSfixed32(1) == -40000;

      boolean sfixed64Valid = deserializedMessage.getSingularSfixed64() == -100000L &&
              deserializedMessage.getOptionalSfixed64() == -200000L &&
              deserializedMessage.getRepeatedSfixed64Count() == 2 &&
              deserializedMessage.getRepeatedSfixed64(0) == -300000L &&
              deserializedMessage.getRepeatedSfixed64(1) == -400000L;

      boolean floatValid = Math.abs(deserializedMessage.getSingularFloat() - 1.5f) < 0.001f &&
              Math.abs(deserializedMessage.getOptionalFloat() - 2.5f) < 0.001f &&
              deserializedMessage.getRepeatedFloatCount() == 2 &&
              Math.abs(deserializedMessage.getRepeatedFloat(0) - 3.5f) < 0.001f &&
              Math.abs(deserializedMessage.getRepeatedFloat(1) - 4.5f) < 0.001f;

      boolean doubleValid = Math.abs(deserializedMessage.getSingularDouble() - 10.5) < 0.001 &&
              Math.abs(deserializedMessage.getOptionalDouble() - 20.5) < 0.001 &&
              deserializedMessage.getRepeatedDoubleCount() == 2 &&
              Math.abs(deserializedMessage.getRepeatedDouble(0) - 30.5) < 0.001 &&
              Math.abs(deserializedMessage.getRepeatedDouble(1) - 40.5) < 0.001;

      boolean boolValid = deserializedMessage.getSingularBool() == true &&
              deserializedMessage.getOptionalBool() == false &&
              deserializedMessage.getRepeatedBoolCount() == 2 &&
              deserializedMessage.getRepeatedBool(0) == true &&
              deserializedMessage.getRepeatedBool(1) == false;

      boolean stringValid = "singular string".equals(deserializedMessage.getSingularString()) &&
              "optional string".equals(deserializedMessage.getOptionalString()) &&
              deserializedMessage.getRepeatedStringCount() == 2 &&
              "repeated string 1".equals(deserializedMessage.getRepeatedString(0)) &&
              "repeated string 2".equals(deserializedMessage.getRepeatedString(1));

      boolean bytesValid = deserializedMessage.getSingularBytes().equals(com.google.protobuf.ByteString.copyFrom(new byte[]{1, 2, 3})) &&
              deserializedMessage.getOptionalBytes().equals(com.google.protobuf.ByteString.copyFrom(new byte[]{4, 5, 6})) &&
              deserializedMessage.getRepeatedBytesCount() == 2 &&
              deserializedMessage.getRepeatedBytes(0).equals(com.google.protobuf.ByteString.copyFrom(new byte[]{7, 8, 9})) &&
              deserializedMessage.getRepeatedBytes(1).equals(com.google.protobuf.ByteString.copyFrom(new byte[]{10, 11, 12}));

      return int32Valid && int64Valid && uint32Valid && uint64Valid &&
              sint32Valid && sint64Valid && fixed32Valid && fixed64Valid &&
              sfixed32Valid && sfixed64Valid && floatValid && doubleValid &&
              boolValid && stringValid && bytesValid;

    } catch (IOException e) {
      System.err.println("反序列化失败: " + e.getMessage());
      return false;
    }
  }
}
