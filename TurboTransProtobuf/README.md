# TurboTransProtobuf

TurboTransProtobuf为高性能序列化解决方案的Protocol Buffers实现，为开发者提供了功能完备、性能高效的Protocol Buffers序列化框架。

## 特性

- 支持简单类型序列化
- 支持map、oneof、any等类型
- 支持proto2和proto3
- 支持singular、optional、required、repeated等proto关键字
- 支持sendable
- 支持转换命名空间

## 依赖系统版本

SDK: API 20 Release及以上


## 快速开始

### 1. 安装依赖

#### 使用 ohpm 安装

```shell
# 安装序列化框架核心库
ohpm install @hadss/turbo-trans-protobuf
```

### 2. 配置编译插件

#### 依赖配置

修改工程根目录下的 `hvigor/hvigor-config.json` 文件，加入序列化编译插件：

```json5
{
  "modelVersion": "6.0.0",
  "dependencies": {
    "@hadss/turbo-trans-protobuf-plugin": "latest"
    // 使用npm仓版本号
  }
  // ...其余配置
}
```

#### 插件配置

修改工程根目录下的 `hvigorfile.ts`，使用序列化编译插件：

```typescript
import { turboTransProtobufPlugin } from "@hadss/turbo-trans-protobuf-plugin"
export default {
  system: appTasks,
  plugins: [
    turboTransProtobufPlugin({
      saveDir: 'src/main/ets/protobuf'
    }),
  ]
}
```

### 3. 编写proto文件

按照proto规范编写proto文件,参考链接[protobuf官网](https://protobuf.dev/)

```proto
syntax = "proto3";

enum optional_test_pb3_enum {
  OPTIONAL_TEST_PB3_UNKNOWN = 0;
  OPTIONAL_TEST_PB3_ACTIVE = 1;
  OPTIONAL_TEST_PB3_INACTIVE = 2;
}

message optional_test_pb3_message {
    string content = 1;
}

message optional_test_pb3 {
  optional string optional_string = 1;
  optional optional_test_pb3_enum optional_enum = 2;
  optional optional_test_pb3_message optional_message = 3;
}

```

### 4. 生成代码

步骤2的插件会自动的在编译期生成代码，生成代码位置在`saveDir`参数中


### 5. 使用生成代码进行序列化操作

框架提供静态类实现序列化功能：

```extendtypescript
import { Ioptional_test_pb3, optional_test_pb3 } from '../protobuf/optional_test_pb3';

const  obj: optional_test_pb3 = optional_test_pb3.create();
const arrayBuffer =optional_test_pb3.encode(obj);
```


### 6. 使用生成代码进行反序列化操作

框架提供静态类实现反序列化功能：

```extendtypescript
import { Ioptional_test_pb3, optional_test_pb3 } from '../protobuf/optional_test_pb3';
let arrayBuffer:; // 二进制数据
const obj: Ioptional_test_pb3 = optional_test_pb3.decode(arrayBuffer);
```



## API参考

开发者可以参考使用[API参考](https://gitcode.com/openharmony-sig/turbo_trans/wiki/protobuf%2FTurbo-Trans-Protobuf-API-Reference.md)

## 插件使用参考

开发者可以参考使用[插件使用参考](https://gitcode.com/openharmony-sig/turbo_trans/wiki/protobuf%2FTurbo-Trans-Protobuf-Plugin.md)

## 代码生成规则参考

开发者可以参考使用[代码生成规则参考](https://gitcode.com/openharmony-sig/turbo_trans/wiki/protobuf%2FTurbo-Trans-Protobuf-Plugin-Rule.md)

## Sample参考

开发者可以参考使用[Sample参考](https://gitcode.com/openharmony-sig/turbo_trans/tree/turbo_trans_protobuf/TurboTransSample/ProtobufSample)

## FAQ
开发者可以参考使用[FAQ](https://gitcode.com/openharmony-sig/turbo_trans/wiki/protobuf%2FFAQ%2FArraybuffer%E5%92%8Ccollections.Arraybuffer%E5%A6%82%E4%BD%95%E7%9B%B8%E4%BA%92%E8%BD%AC%E6%8D%A2.md)


## Sample参考

开发者可以参考使用 [TurboTransSample](https://gitcode.com/openharmony-sig/turbo_trans/tree/turbo_trans_protobuf/TurboTransSample/ProtobufSample) 的代码

## 贡献代码

使用过程中发现任何问题都可以提 [Issue](https://gitcode.com/openharmony-sig/turbo_trans/issues)，当然，也非常欢迎发 [PullRequest](https://gitcode.com/openharmony-sig/turbo_trans/pulls) 共建。

## 开源协议

本项目基于 [Apache License 2.0](https://gitcode.com/openharmony-sig/turbo_trans/blob/master/LICENSE)，请自由地享受和参与开源。