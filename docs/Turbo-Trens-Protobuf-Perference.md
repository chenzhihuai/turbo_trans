# Turbo Trans Protobuf 性能测试报告
本文档展示了TurboTransProtobuf与protobufjs在不同场景下的性能对比测试结果。

## 测试环境
- 测试设备: HUAWEI Mate 60 Pro
- 单框架ROM: 6.0.0.110
- Protobuf库的版本：
  - TurboTrans 1.0.0-rc.0
  - @ohos/protobufjs 3.0.0

## 测试代码
- Protobuf性能测试：
  - [数据集1](https://gitcode.com/openharmony-sig/turbo_trans/blob/turbo_trans_protobuf/tests/TurboTransProtobufTest/src/ohosTest/ets/test/performance/AddressBook.test.ets)
  - [数据集2](https://gitcode.com/openharmony-sig/turbo_trans/blob/turbo_trans_protobuf/tests/TurboTransProtobufTest/src/ohosTest/ets/test/performance/AllTypes.test.ets)
  - [内存测试数据集](https://gitcode.com/openharmony-sig/turbo_trans/blob/turbo_trans_protobuf/tests/TurboTransProtobufMemoryTest/src/main/ets/pages/Index.ets)（包含可配置种子参数以复现不同测试数据）

## 核心数据集性能测试

### 数据集1性能测试

#### 数据集1：序列化性能

| 数据集规模 | TurboTrans (ms) | protobufjs (ms) |
|------------|-----------------|----------------|
| 小数据集   | 1.900 <span style="color: blue;">(↓4.21倍)</span> | 8.000          |
| 中数据集   | 178.000 <span style="color: blue;">(↓4.88倍)</span> | 869.000        |
| 大数据集   | 449.000 <span style="color: blue;">(↓4.82倍)</span> | 2163.000       |

#### 数据集1：反序列化性能

| 数据集规模 | TurboTrans (ms) | protobufjs (ms) |
|------------|-----------------|----------------|
| 小数据集   | 2.500 <span style="color: blue;">(↓3.44倍)</span> | 8.600          |
| 中数据集   | 198.000 <span style="color: blue;">(↓1.95倍)</span> | 386.000        |
| 大数据集   | 572.000 <span style="color: blue;">(↓1.65倍)</span> | 941.000        |

### 数据集2性能测试

#### 数据集2：序列化性能

| 数据集规模 | TurboTrans (ms) | protobufjs (ms) |
|------------|-----------------|----------------|
| 小数据集   | 0.400 <span style="color: blue;">(↓3.50倍)</span> | 1.400          |
| 中数据集   | 6.000 <span style="color: blue;">(↓5.28倍)</span> | 31.667         |
| 大数据集   | 16.000 <span style="color: blue;">(↓8.00倍)</span> | 128.000        |

#### 数据集2：反序列化性能

| 数据集规模 | TurboTrans (ms) | protobufjs (ms) |
|------------|-----------------|----------------|
| 小数据集   | 0.600 <span style="color: blue;">(↓1.33倍)</span> | 0.800          |
| 中数据集   | 10.000 <span style="color: blue;">(↓1.77倍)</span> | 17.667         |
| 大数据集   | 39.000 <span style="color: blue;">(↓1.33倍)</span> | 52.000         |

## 其他数据集性能测试

### 小数据集（数量10，种子1，大小0.4M）

| 操作            | 耗时(ms) | 内存占用（峰值） |
|-----------------|----------|------------------|
| turboTransEncode | 8        | 41.7MB           |
| turboTransDecode | 13       | 41.7MB           |
| protobufjsEncode | 48       | 41.4MB           |
| protobufjsDecode | 21       | 41.4MB           |

### 中数据集（数量100，种子1，大小4.693M）

| 操作            | 耗时(ms) | 内存占用（峰值） |
|-----------------|----------|------------------|
| turboTransEncode | 38       | 72.1MB           |
| turboTransDecode | 32       | 72.1MB           |
| protobufjsEncode | 329      | 76.9MB           |
| protobufjsDecode | 102      | 76.9MB           |

### 大数据集（数量1000，种子1，大小45.4M）

| 操作            | 耗时(ms) | 内存占用（峰值） |
|-----------------|----------|------------------|
| turboTransEncode | 264      | 205MB            |
| turboTransDecode | 252      | 205MB            |
| protobufjsEncode | 918      | 263MB            |
| protobufjsDecode | 938      | 263MB            |

### 大数据集（数量2000，种子0，大小90.491M）

| 操作            | 耗时(ms) | 内存占用（峰值） |
|-----------------|----------|------------------|
| turboTransEncode | 475      | 398.2MB          |
| turboTransDecode | 511      | 398.2MB          |
| protobufjsEncode | 无响应     |                  |
| protobufjsDecode | 无响应    | 432.5MB          |

### 超大数据集（数量10000，种子0，大小450.558M）

| 操作            | 耗时(ms) | 内存占用 |
|-----------------|----------|----------|
| turboTransEncode | 2325     | 2.2GB    |
| turboTransDecode | 3035     | 2.2GB    |
| protobufjsEncode | 无响应    |          |
| protobufjsDecode | 无响应    | 1.8GB    |
