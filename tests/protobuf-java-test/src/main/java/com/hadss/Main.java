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

package com.hadss;

import com.hadss.turboTransProtobuf.EnumTestPb2Test;
import com.hadss.turboTransProtobuf.EnumTestPb3Test;
import com.hadss.turboTransProtobuf.MapTestPb3Test;
import com.hadss.turboTransProtobuf.SimpleTestPb2Test;
import com.hadss.turboTransProtobuf.OneofTestPb3Test;
import com.hadss.turboTransProtobuf.SimpleTestPb3Test;
import com.hadss.turboTransProtobuf.BigDataTest;
import com.hadss.turboTransProtobuf.OrderDataTest;
import com.hadss.util.BinaryFileUtils;

import java.io.IOException;

/**
 * Main
 *
 * @Description Main
 * @since 2025-11-29
 */
public class Main {
    /**
     * TEST_FILEPATH
     */
    public static final String TEST_FILEPATH = "../TurboTransProtobufTest/src/main/resources/rawfile/";

    /**
     * SAMPLE_FILEPATH
     */
    public static final String SAMPLE_FILEPATH = "../../TurboTransSample/ProtobufSample/src/main/resources/rawfile/";

    public static void main(String[] args) throws IOException {
        BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "EnumTestPb2Test.bin", EnumTestPb2Test.serializeProtobuf());
        BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "EnumTestPb3Test.bin", EnumTestPb3Test.serializeProtobuf());
        BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "MapTestPb3Test.bin", MapTestPb3Test.serializeProtobuf());
        BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "OneofTestPb3Test.bin", OneofTestPb3Test.serializeProtobuf());
        BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "SimpleTestPb2Test.bin", SimpleTestPb2Test.serializeProtobuf());
        BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "SimpleTestPb3Test.bin", SimpleTestPb3Test.serializeProtobuf());
        BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "BigDataTest-2000.bin", BigDataTest.serializeProtobuf(2000));
        BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "BigDataTest-10000.bin", BigDataTest.serializeProtobuf(10000));
        BinaryFileUtils.writeBinaryFile(TEST_FILEPATH + "BigDataTest-20000.bin", BigDataTest.serializeProtobuf(20000));

        // sample
        BinaryFileUtils.writeBinaryFile(SAMPLE_FILEPATH + "SimpleTestPb2Test.bin",
            SimpleTestPb2Test.serializeProtobuf());
        BinaryFileUtils.writeBinaryFile(SAMPLE_FILEPATH + "OrderData_java.bin", OrderDataTest.serializeProtobuf());
    }
}
