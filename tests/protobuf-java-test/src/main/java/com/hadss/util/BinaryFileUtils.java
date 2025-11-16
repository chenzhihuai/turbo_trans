package com.hadss.util;

/**
 * @Description
 * @Author zsy
 */
import java.io.*;
import java.nio.file.Files;
import java.nio.file.Paths;

/**
 * 二进制文件操作工具类，提供读取和写入二进制文件的功能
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
    // 检查文件是否存在
    if (!Files.exists(Paths.get(filePath))) {
      throw new FileNotFoundException("文件不存在: " + filePath);
    }

    // 检查是否为文件（不是目录）
    if (!Files.isRegularFile(Paths.get(filePath))) {
      throw new IOException("路径指向的不是文件: " + filePath);
    }

    // 使用try-with-resources自动关闭流
    try (InputStream fis = new FileInputStream(filePath);
         BufferedInputStream bis = new BufferedInputStream(fis);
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
   * @param data     要写入的二进制数据
   * @throws IOException 如果写入过程中发生I/O错误（如权限不足、路径无效等）
   */
  public static void writeBinaryFile(String filePath, byte[] data) throws IOException {
    if (data == null) {
      throw new IllegalArgumentException("写入数据不能为null");
    }

    // 确保父目录存在
    File file = new File(filePath);
    File parentDir = file.getParentFile();
    if (parentDir != null && !parentDir.exists()) {
      boolean dirCreated = parentDir.mkdirs();
      if (!dirCreated) {
        throw new IOException("无法创建父目录: " + parentDir.getAbsolutePath());
      }
    }

    try (OutputStream fos = new FileOutputStream(file);
         BufferedOutputStream bos = new BufferedOutputStream(fos)) {
      bos.write(data);
      bos.flush();
    }
  }
}