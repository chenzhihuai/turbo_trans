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

package com.hadss.util;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.FileInputStream;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.OutputStream;
import java.io.FileOutputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;

/**
 * BinaryFileUtils
 *
 * @Description 二进制文件操作工具类，提供读取和写入二进制文件的功能
 * @since 2025-11-29
 */
public class BinaryFileUtils {
    /**
     * 从指定路径读取二进制文件内容
     *
     * @param filePath 文件路径
     * @return 二进制文件内容的字节数组，如果文件为空则返回空数组
     * @throws IOException 如果读取过程中发生I/O错误（如文件不存在、权限不足等）
     */
    public static byte[] readBinaryFile(String filePath) throws IOException {
        if (!Files.exists(Paths.get(filePath))) {
            throw new FileNotFoundException("文件不存在: " + filePath);
        }

        if (!Files.isRegularFile(Paths.get(filePath))) {
            throw new IOException("路径指向的不是文件: " + filePath);
        }

        try (InputStream fis = new FileInputStream(filePath); BufferedInputStream bis = new BufferedInputStream(fis);
            ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[8192];
            int bytesRead;
            while ((bytesRead = bis.read(buffer)) != -1) {
                baos.write(buffer, 0, bytesRead);
            }
            return baos.toByteArray();
        }
    }

    /**
     * 将二进制数据写入指定路径的文件
     *
     * @param filePath 目标文件路径
     * @param data 要写入的二进制数据
     * @throws IOException 如果写入过程中发生I/O错误（如权限不足、路径无效等）
     */
    public static void writeBinaryFile(String filePath, byte[] data) throws IOException {
        if (data == null) {
            throw new IllegalArgumentException("写入数据不能为null");
        }

        File file = new File(filePath);
        File parentDir = file.getParentFile();
        if (parentDir != null && !parentDir.exists()) {
            boolean dirCreated = parentDir.mkdirs();
            if (!dirCreated) {
                throw new IOException("无法创建父目录: " + parentDir.getAbsolutePath());
            }
        }

        try (OutputStream fos = new FileOutputStream(file); BufferedOutputStream bos = new BufferedOutputStream(fos)) {
            bos.write(data);
            bos.flush();
        }
    }
}