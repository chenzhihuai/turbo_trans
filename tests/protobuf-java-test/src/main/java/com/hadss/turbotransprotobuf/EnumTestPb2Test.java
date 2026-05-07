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

import java.io.IOException;

/**
 * EnumTestPb2Test
 *
 * @Description EnumTestPb2Test
 * @since 2025-11-29
 */
public class EnumTestPb2Test {
    /**
     * 构造对象并设置值，返回序列化的二进制
     *
     * @return byte[]
     */
    public static byte[] serializeProtobuf() {
        EnumTestPb2.enum_test_pb2.Builder builder = EnumTestPb2.enum_test_pb2.newBuilder();
        builder.setRequiredIntegerEnum(EnumTestPb2.enum_test_pb2_enum.ENUM_TEST_PB2_ACTIVE);
        EnumTestPb2.enum_test_pb2 message = builder.build();
        return message.toByteArray();
    }

    /**
     * 输入二进制，反序列化并验证结果
     *
     * @param binaryData binaryData
     * @return boolean
     */
    public static boolean deserializeAndVerify(byte[] binaryData) {
        try {
            EnumTestPb2.enum_test_pb2 deserializedMessage = EnumTestPb2.enum_test_pb2.parseFrom(binaryData);
            return deserializedMessage.getRequiredIntegerEnum() == EnumTestPb2.enum_test_pb2_enum.ENUM_TEST_PB2_ACTIVE;
        } catch (IOException e) {
            return false;
        }
    }
}
