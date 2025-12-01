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
 * EnumTestPb3Test
 *
 * @Description EnumTestPb3Test
 * @since 2025-11-29
 */
public class EnumTestPb3Test {
    /**
     * 构造对象并设置值，返回序列化的二进制
     *
     * @return byte[]
     */
    public static byte[] serializeProtobuf() {
        EnumTestPb3.enum_test_pb3.Builder builder = EnumTestPb3.enum_test_pb3.newBuilder();
        builder.setSingularIntegerEnum(EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE);
        builder.setOptionalIntegerEnum(EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE);
        builder.addRepeatedIntegerEnum(EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE);
        builder.addRepeatedIntegerEnum(EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE);
        builder.setInnerEnum(EnumTestPb3.enum_test_pb3.inner_enum.inner_enum_ACTIVE);

        EnumTestPb3.enum_test_pb3 message = builder.build();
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
            EnumTestPb3.enum_test_pb3 deserializedMessage = EnumTestPb3.enum_test_pb3.parseFrom(binaryData);

            boolean singularValid =
                deserializedMessage.getSingularIntegerEnum() == EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE;
            boolean optionalValid = deserializedMessage.hasOptionalIntegerEnum() && deserializedMessage
                .getOptionalIntegerEnum() == EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE;

            boolean repeatedValid = deserializedMessage.getRepeatedIntegerEnumCount() == 2
                && deserializedMessage.getRepeatedIntegerEnum(0) == EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE
                && deserializedMessage
                    .getRepeatedIntegerEnum(1) == EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE;

            boolean innerEnumValid =
                deserializedMessage.getInnerEnum() == EnumTestPb3.enum_test_pb3.inner_enum.inner_enum_ACTIVE;

            return singularValid && optionalValid && repeatedValid && innerEnumValid;
        } catch (IOException e) {
            return false;
        }
    }
}
