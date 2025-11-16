package com.hadss.turboTransProtobuf;


import java.io.IOException;

/**
 * @Description
 */
public class EnumTestPb2Test {

  /**
   * 构造对象并设置值，返回序列化的二进制
   */
  public static byte[] serializeProtobuf() {
    EnumTestPb2.enum_test_pb2.Builder builder = EnumTestPb2.enum_test_pb2.newBuilder();
    builder.setRequiredIntegerEnum(EnumTestPb2.enum_test_pb2_enum.ENUM_TEST_PB2_ACTIVE);
    EnumTestPb2.enum_test_pb2 message = builder.build();
    return message.toByteArray();
  }

  /**
   * 输入二进制，反序列化并验证结果
   */
  public static boolean deserializeAndVerify(byte[] binaryData) {
    try {
      EnumTestPb2.enum_test_pb2 deserializedMessage = EnumTestPb2.enum_test_pb2.parseFrom(binaryData);
      return deserializedMessage.getRequiredIntegerEnum() == EnumTestPb2.enum_test_pb2_enum.ENUM_TEST_PB2_ACTIVE;
    } catch (IOException e) {
      System.err.println("反序列化失败: " + e.getMessage());
      return false;
    }
  }

}
