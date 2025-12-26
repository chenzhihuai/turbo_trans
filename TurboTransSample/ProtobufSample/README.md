# 模块介绍
## 简介
本示例展示了使用TurboTransProtobuf实现高性能Protobuf序列化操作，覆盖场景包括：

- 基本类型转换
- 复杂类型转换
- sendable
- 跨语言C++
- 跨protobufjs
- 跨语言Java

## 效果图预览
<img src="./screenshots/device/main.png" width="320">

## 工程目录结构

```
TurboTransSample\ProtobufSample\src\main\ets // 代码区
├── constants                                // 常量定义
│   └── Constants.ets                        // 应用常量配置文件
├── features                                 // 功能实现模块
│   ├── MainPage.ets                         // 主页面实现
│   ├── ProtobufBase.ets                     // Protobuf基础功能
│   ├── ProtobufBasicType.ets                // Protobuf基础类型示例
│   ├── ProtobufComplexType.ets              // Protobuf复杂类型示例
│   ├── ProtobufCpp.ets                      // C++平台Protobuf集成
│   ├── ProtobufJava.ets                     // Java平台Protobuf集成
│   ├── ProtobufJs.ets                       // JavaScript平台Protobuf集成
│   └── ProtobufSendable.ets                 // sendable
├── model                                    // 数据模型
│   └── TabStateManager.ets                  // 标签页状态管理
├── pages                                    // 页面组件
│   └── Index.ets                            // 应用入口页面
├── protobuf                                 // Protobuf数据定义
│   ├── map_test_pb3.ets                     // Map类型定义,插件自动生成代码
│   ├── oneof_test_pb3.ets                   // OneOf类型定义,插件自动生成代码
│   ├── OptionInfo.ets                       // 选项信息定义,插件自动生成代码
│   ├── order_data.ets                       // 订单数据定义,插件自动生成代码
│   └── simple_test_pb2.ets                  // 简单测试定义,插件自动生成代码
├── turbotransprotobufability                 // TurboTrans Protobuf的ability
│   └── TurboTransProtobufAbility.ets        // TurboTrans Protobuf的ability
└── utils                                    // 工具类
    └── Util.ets                             // 通用工具函数
```

## 参考资料
[TurboTransProtobuf](https://gitcode.com/openharmony-sig/turbo_trans/wiki/protobuf%2FHome.md)

## 相关权限
不涉及

## 约束与限制
在以下版本验证通过。
- DevEco Studio: 5.0.5.315;SDK: 5.0.1 (API13)。