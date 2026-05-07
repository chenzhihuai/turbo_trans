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

import com.google.protobuf.ByteString;

import java.util.Random;

/**
 * BigDataTest
 *
 * @Description BigDataTest
 * @since 2025-11-29
 */
public class BigDataTest {
    /**
     * SEED
     */
    private static final long SEED = 123L;

    /**
     * LONG_STRING_LENGTH
     */
    private static final int LONG_STRING_LENGTH = 1000;

    /**
     * LONG_BYTES_LENGTH
     */
    private static final int LONG_BYTES_LENGTH = 20;

    /**
     * serializeProtobuf
     *
     * @param infoListSize infoListSize
     * @return byte[]
     */
    public static byte[] serializeProtobuf(int infoListSize) {
        return generateResp(infoListSize, new Random(SEED)).toByteArray();
    }

    /**
     * generateResp
     *
     * @param infoListSize infoListSize
     * @return Bigdata.Resp
     */
    private static Bigdata.Resp generateResp(int infoListSize) {
        return generateResp(infoListSize, new Random(SEED));
    }

    /**
     * generateResp
     *
     * @param infoListSize infoListSize
     * @param random random
     * @return Bigdata.Resp
     */
    private static Bigdata.Resp generateResp(int infoListSize, Random random) {
        return Bigdata.Resp.newBuilder().setA(random.nextInt()).setB(random.nextInt())
            .setC(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).setD(generateInfoList(infoListSize, random)).build();
    }

    /**
     * generateInfoList
     *
     * @param size size
     * @param random random
     * @return Bigdata.InfoList
     */
    private static Bigdata.InfoList generateInfoList(int size, Random random) {
        Bigdata.InfoList.Builder builder = Bigdata.InfoList.newBuilder();
        for (int i = 0; i < size; i++) {
            builder.addA(generateInfo(random));
        }
        return builder.build();
    }

    /**
     * generateInfo
     *
     * @param random random
     * @return Bigdata.Info
     */
    private static Bigdata.Info generateInfo(Random random) {
        return Bigdata.Info.newBuilder().setA(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setB(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).setC(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setD(random.nextInt()).setE(random.nextInt()).setF(random.nextInt())
            .setG(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).setH(random.nextInt()).setI(generateTInfo(random))
            .setJ(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).setK(generateTList(5, random))
            .setL(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).setM(random.nextInt()).setN(random.nextInt())
            .setO(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).build();
    }

    /**
     * generateTList
     *
     * @param size size
     * @param random random
     * @return Bigdata.TList
     */
    private static Bigdata.TList generateTList(int size, Random random) {
        Bigdata.TList.Builder builder = Bigdata.TList.newBuilder();
        for (int i = 0; i < size; i++) {
            builder.addItems(generateTInfo(random));
        }
        return builder.build();
    }

    /**
     * generateTInfo
     *
     * @param random random
     * @return Bigdata.TInfo
     */
    private static Bigdata.TInfo generateTInfo(Random random) {
        Bigdata.TInfo.Builder builder =
            Bigdata.TInfo.newBuilder().setA(random.nextInt()).setB(generateRandomBytes(LONG_BYTES_LENGTH, random))
                .setC(generateRandomBytes(LONG_BYTES_LENGTH, random)).setF(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
                .setG(random.nextInt()).setH(generateRandomBytes(LONG_BYTES_LENGTH, random))
                .setI(generateRandomBytes(LONG_BYTES_LENGTH, random)).setK(random.nextInt()).setL(random.nextBoolean())
                .setM(generateTStatus(random)).setN(generateSInfo(random)).setO(generateFSource(random));

        for (int i = 0; i < 5; i++) {
            builder.addD(generateRandomBytes(LONG_BYTES_LENGTH, random));
        }

        for (int i = 0; i < 3; i++) {
            builder.addJ(generateLId(random));
        }

        return builder.build();
    }

    /**
     * generateLId
     *
     * @param random random
     * @return Bigdata.LId
     */
    private static Bigdata.LId generateLId(Random random) {
        return Bigdata.LId.newBuilder().setA(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setB(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).setC(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setD(random.nextInt()).setE(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).build();
    }

    /**
     * generateTStatus
     *
     * @param random random
     * @return Bigdata.TStatus
     */
    private static Bigdata.TStatus generateTStatus(Random random) {
        return Bigdata.TStatus.newBuilder().setA(random.nextInt()).setB(random.nextInt()).build();
    }

    /**
     * generateSInfo
     *
     * @param random random
     * @return Bigdata.SInfo
     */
    private static Bigdata.SInfo generateSInfo(Random random) {
        return Bigdata.SInfo.newBuilder().setA(random.nextInt()).setB(random.nextInt())
            .setC(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).setD(generateRandomString(LONG_STRING_LENGTH, random))
            .setE(random.nextLong() & 0x7FFFFFFFFFFFFFFFL).setF(generateRandomString(LONG_STRING_LENGTH, random))
            .build();
    }

    /**
     * generateFSource
     *
     * @param random random
     * @return Bigdata.FSource
     */
    private static Bigdata.FSource generateFSource(Random random) {
        return Bigdata.FSource.newBuilder().setA(random.nextInt()).setB(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .build();
    }

    /**
     * generateRandomString
     *
     * @param length length
     * @param random random
     * @return String
     */
    private static String generateRandomString(int length, Random random) {
        StringBuilder sb = new StringBuilder(length);
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        for (int i = 0; i < length; i++) {
            sb.append(chars.charAt(random.nextInt(chars.length())));
        }
        return sb.toString();
    }

    /**
     * generateRandomBytes
     *
     * @param length length
     * @param random random
     * @return ByteString
     */
    private static ByteString generateRandomBytes(int length, Random random) {
        byte[] bytes = new byte[length];
        random.nextBytes(bytes);
        return ByteString.copyFrom(bytes);
    }
}