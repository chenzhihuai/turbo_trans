package com.hadss;


import com.hadss.turboTransProtobuf.*;
import com.hadss.util.BinaryFileUtils;

import java.io.IOException;

/**
 * @Description
 * @Author zsy
 */
public class Main {
  public static final String TEST_FILEPATH = "../TurboTransProtobufTest/src/main/resources/rawfile/";
  public static final String SAMPLE_FILEPATH = "../../TurboTransSample/ProtobufSample/src/main/resources/rawfile/";

  public static void main(String[] args) throws IOException {
    BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "EnumTestPb2Test.bin", EnumTestPb2Test.serializeProtobuf());
    BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "EnumTestPb3Test.bin", EnumTestPb3Test.serializeProtobuf());
    BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "MapTestPb3Test.bin", MapTestPb3Test.serializeProtobuf());
    BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "OneofTestPb3Test.bin", OneofTestPb3Test.serializeProtobuf());
    BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "SimpleTestPb2Test.bin", SimpleTestPb2Test.serializeProtobuf());
    BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "SimpleTestPb3Test.bin", SimpleTestPb3Test.serializeProtobuf());

    // sample
    BinaryFileUtils.writeBinaryFile(SAMPLE_FILEPATH + "SimpleTestPb2Test.bin", SimpleTestPb2Test.serializeProtobuf());

  }
}
