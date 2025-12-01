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

package com.hadss.turboTransProtobuf;

import java.io.IOException;

/**
 * OneofTestPb3Test
 *
 * @Description OneofTestPb3Test
 * @since 2025-11-29
 */
public class OneofTestPb3Test {
    /**
     * 构造对象并设置值，返回序列化的二进制
     *
     * @return byte[]
     */
    public static byte[] serializeProtobuf() {
        OneofTestPb3.oneof_test_pb3.Builder builder = OneofTestPb3.oneof_test_pb3.newBuilder();

        builder.setStringInt321(123);

        builder.setStringEnum1(OneofTestPb3.oneof_test_pb3_enum.ONEOF_TEST_PB3_ACTIVE);

        OneofTestPb3.oneof_test_pb3_message messageInner =
            OneofTestPb3.oneof_test_pb3_message.newBuilder().setContent("test message content").build();
        builder.setStringMessage1(messageInner);

        builder.setOnlyone0("only one string value");

        OneofTestPb3.oneof_test_pb3 message = builder.build();
        return message.toByteArray();
    }

    /**
     * deserializeAndVerify
     *
     * @param binaryData binaryData
     * @return boolean
     */
    public static boolean deserializeAndVerify(byte[] binaryData) {
        try {
            OneofTestPb3.oneof_test_pb3 deserializedMessage = OneofTestPb3.oneof_test_pb3.parseFrom(binaryData);

            boolean stringInt32Valid = deserializedMessage.hasStringInt321()
                && deserializedMessage.getStringInt321() == 123 && !deserializedMessage.hasStringInt320();

            boolean stringEnumValid = deserializedMessage.hasStringEnum1()
                && deserializedMessage.getStringEnum1() == OneofTestPb3.oneof_test_pb3_enum.ONEOF_TEST_PB3_ACTIVE
                && !deserializedMessage.hasStringEnum0();

            boolean stringMessageValid = deserializedMessage.hasStringMessage1()
                && "test message content".equals(deserializedMessage.getStringMessage1().getContent())
                && !deserializedMessage.hasStringMessage0();

            boolean onlyoneValid =
                deserializedMessage.hasOnlyone0() && "only one string value".equals(deserializedMessage.getOnlyone0());

            return stringInt32Valid && stringEnumValid && stringMessageValid && onlyoneValid;

        } catch (IOException e) {
            return false;
        }
    }
}
