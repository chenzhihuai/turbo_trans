# TurboTransProtobuf

TurboTrans 作为高性能序列化解决方案，为开发者提供了功能完备、性能高效的序列化框架。TurboTransProtobuf为TurboTrans的子模块，为开发者提供高性能、易用性强的Protobuf语法生成库，满足开发者对Protobuf解析的性能、功能、实现简便的诉求

## 特性

- 支持简单类型序列化
- 支持map、oneof、any等类型
- 支持proto2和proto3
- 支持singular、optional、required、repeated等proto关键字
- 支持sendable
- 支持转换命名空间


## 依赖系统版本

SDK: API 20 Release及以上

## TurboTransProtobufPlugin手动编译

`TurboTransProtobufPlugin`插件是基于`protoc`插件封装，基于C++编写的，需要运行项目请参考[手动构建指南](docs/TurboTransProtobufPluginBuild.md)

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
    "@hadss/turbo-trans-protobuf-plugin": "^1.0.0"
    // 使用npm仓版本号
  }
  // ...其余配置
}
```

#### 插件配置

修改工程根目录下的 `hvigorfile.ts`，使用序列化编译插件：

```typescript
// 工程根目录/hvigorfile.ts
import { turboTransProtobufPlugin } from "@hadss/turbo-trans-protobuf-plugin"
export default {
  system: appTasks,
  plugins: [
    turboTransProtobufPlugin({
      saveDir: 'src/generated/ArkTS', // 保存路径
      ignoreModuleNames: ['TurboTransCore' , 'PerformanceBaseline'], // 忽略模块
      sendable: false, // 是否开启sendable
      debug:false, // 是否debug模式
      scanDir: ['protofile', 'src/main'], // 扫描每个模块下的路径的proto文件
      packageOption: {}, // 指定proto文件的package名称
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
import { Ioptional_test_pb3, optional_test_pb3 } from '../../../generated/ArkTS/optional_test_pb3';

const  obj: optional_test_pb3 = optional_test_pb3.create();
const arrayBuffer =optional_test_pb3.encode(obj);
```


### 6. 使用生成代码进行反序列化操作

框架提供静态类实现反序列化功能：

```extendtypescript
import { Ioptional_test_pb3, optional_test_pb3 } from '../../../generated/ArkTS/optional_test_pb3';
let arrayBuffer; // 从外部获取的二进制数据
const obj: Ioptional_test_pb3 = optional_test_pb3.decode(arrayBuffer);
```



## API参考

开发者可以参考使用[API参考](./docs/Turbo-Trans-Protobuf-API-Reference.md)

## 插件使用参考

开发者可以参考使用[插件使用参考](./docs/Turbo-Trans-Protobuf-Plugin.md)

## 代码生成规则参考

开发者可以参考使用[代码生成规则参考](./docs/Turbo-Trans-Protobuf-Plugin-Rule.md)

## Sample参考

开发者可以参考使用[Sample参考](./TurboTransSample/ProtobufSample)

## 测试用例运行说明
运行项目中`Protobuf`相关`XTS`测试用例时，需确保工程产品配置为`default`，同时在项目结构的签名配置中，将包名设置为`com.hadss.hmserialization`，并完成签名文件配置，否则测试用例可能无法正常编译与运行。

## 兼容性矩阵

| turbo_trans_protobuf运行库<br/>[查看日志](TurboTransProtobuf/CHANGELOG.md) | 映射 | turbo_trans_protobuf插件<br/>[查看日志](TurboTransProtobufPlugin/CHANGELOG.md) |
| :----------------------------------------------------------: | :--: | :----------------------------------------------------------: |
|                     1.0.0-rc.3(推荐版本)                     |  →   |                     1.0.0-rc.3(推荐版本)                     |
|                          1.0.0-rc.0                          |  →   |                          1.0.0-rc.0                          |

## 贡献代码

使用过程中发现任何问题都可以提 [Issue]，当然，也非常欢迎发 [PullRequest] 共建。

## 开源协议

本项目基于 [Apache License 2.0] ，请自由地享受和参与开源。
