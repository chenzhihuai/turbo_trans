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

import com.google.protobuf.ByteString;

import java.util.Random;

public class BigDataTest {
  private static final long SEED = 123;
  private static final int LONG_STRING_LENGTH = 1000;
  private static final int LONG_BYTES_LENGTH = 20;

  public static void main(String[] args) {
    int dataSize = 2000;
    Bigdata.Resp resp = generateResp(dataSize, new Random(SEED));
    System.out.println("生成完成！数据大小（MB）：" + resp.toByteArray().length / 1024 / 1024);
    System.out.println("生成完成！数据大小（MB）：" + generateResp(20000, new Random(SEED)).toByteArray().length / 1024 / 1024);
  }

  public static byte[] serializeProtobuf(int infoListSize) {
    return generateResp(infoListSize, new Random(SEED)).toByteArray();
  }

  private static Bigdata.Resp generateResp(int infoListSize) {
    return generateResp(infoListSize, new Random(SEED));
  }


  private static Bigdata.Resp generateResp(int infoListSize, Random random) {
    return Bigdata.Resp.newBuilder()
            .setA(random.nextInt())
            .setB(random.nextInt())
            .setC(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setD(generateInfoList(infoListSize, random))
            .build();
  }

  private static Bigdata.InfoList generateInfoList(int size, Random random) {
    Bigdata.InfoList.Builder builder = Bigdata.InfoList.newBuilder();
    for (int i = 0; i < size; i++) {
      builder.addA(generateInfo(random));
    }
    return builder.build();
  }

  // 生成单个Info消息
  private static Bigdata.Info generateInfo(Random random) {
    return Bigdata.Info.newBuilder()
            .setA(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setB(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setC(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setD(random.nextInt())
            .setE(random.nextInt())
            .setF(random.nextInt())
            .setG(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setH(random.nextInt())
            .setI(generateTInfo(random))
            .setJ(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setK(generateTList(5, random))
            .setL(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setM(random.nextInt())
            .setN(random.nextInt())
            .setO(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .build();
  }

  private static Bigdata.TList generateTList(int size, Random random) {
    Bigdata.TList.Builder builder = Bigdata.TList.newBuilder();
    for (int i = 0; i < size; i++) {
      builder.addItems(generateTInfo(random));
    }
    return builder.build();
  }

  private static Bigdata.TInfo generateTInfo(Random random) {
    Bigdata.TInfo.Builder builder = Bigdata.TInfo.newBuilder()
            .setA(random.nextInt())
            .setB(generateRandomBytes(LONG_BYTES_LENGTH, random))
            .setC(generateRandomBytes(LONG_BYTES_LENGTH, random))
            .setF(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setG(random.nextInt())
            .setH(generateRandomBytes(LONG_BYTES_LENGTH, random))
            .setI(generateRandomBytes(LONG_BYTES_LENGTH, random))
            .setK(random.nextInt())
            .setL(random.nextBoolean())
            .setM(generateTStatus(random))
            .setN(generateSInfo(random))
            .setO(generateFSource(random));

    for (int i = 0; i < 5; i++) {
      builder.addD(generateRandomBytes(LONG_BYTES_LENGTH, random));
    }

    for (int i = 0; i < 3; i++) {
      builder.addJ(generateLId(random));
    }

    return builder.build();
  }

  private static Bigdata.LId generateLId(Random random) {
    return Bigdata.LId.newBuilder()
            .setA(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setB(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setC(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setD(random.nextInt())
            .setE(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .build();
  }

  private static Bigdata.TStatus generateTStatus(Random random) {
    return Bigdata.TStatus.newBuilder()
            .setA(random.nextInt())
            .setB(random.nextInt())
            .build();
  }

  private static Bigdata.SInfo generateSInfo(Random random) {
    return Bigdata.SInfo.newBuilder()
            .setA(random.nextInt())
            .setB(random.nextInt())
            .setC(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setD(generateRandomString(LONG_STRING_LENGTH, random)) // 超长字符串
            .setE(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .setF(generateRandomString(LONG_STRING_LENGTH, random)) // 超长字符串
            .build();
  }

  private static Bigdata.FSource generateFSource(Random random) {
    return Bigdata.FSource.newBuilder()
            .setA(random.nextInt())
            .setB(random.nextLong() & 0x7FFFFFFFFFFFFFFFL)
            .build();
  }

  private static String generateRandomString(int length, Random random) {
    StringBuilder sb = new StringBuilder(length);
    String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
    for (int i = 0; i < length; i++) {
      sb.append(chars.charAt(random.nextInt(chars.length())));
    }
    return sb.toString();
  }

  private static ByteString generateRandomBytes(int length, Random random) {
    byte[] bytes = new byte[length];
    random.nextBytes(bytes);
    return ByteString.copyFrom(bytes);
  }
}