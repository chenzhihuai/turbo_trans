package com.hadss.turboTransProtobuf;


import java.io.IOException;

/**
 * @Description
 */
public class EnumTestPb3Test {

  /**
   * 构造对象并设置值，返回序列化的二进制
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
   */
  public static boolean deserializeAndVerify(byte[] binaryData) {
    try {
      EnumTestPb3.enum_test_pb3 deserializedMessage = EnumTestPb3.enum_test_pb3.parseFrom(binaryData);

      boolean singularValid = deserializedMessage.getSingularIntegerEnum() == EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE;
      boolean optionalValid = deserializedMessage.hasOptionalIntegerEnum() &&
              deserializedMessage.getOptionalIntegerEnum() == EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE;

      boolean repeatedValid = deserializedMessage.getRepeatedIntegerEnumCount() == 2 &&
              deserializedMessage.getRepeatedIntegerEnum(0) == EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_ACTIVE &&
              deserializedMessage.getRepeatedIntegerEnum(1) == EnumTestPb3.enum_test_pb3_enum.ENUM_TEST_PB3_INACTIVE;

      boolean innerEnumValid = deserializedMessage.getInnerEnum() == EnumTestPb3.enum_test_pb3.inner_enum.inner_enum_ACTIVE;

      return singularValid && optionalValid && repeatedValid && innerEnumValid;

    } catch (IOException e) {
      System.err.println("反序列化失败: " + e.getMessage());
      return false;
    }
  }

}
