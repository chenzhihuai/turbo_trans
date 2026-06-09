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

## 使用说明

### 一、运行 ProtobufSample 示例工程
1. 使用`DevEco Studio`打开本项目，在根目录执行`git submodule update --init`初始化并下载项目依赖；
2. 选择产品为`ProtobufSample`，并点击应用；  
   <img src="./screenshots/device/product.png" width="320">
3. 打开项目结构的签名配置部分，将包名改为`com.hadss.protobuf`，再勾选自动生成签名文件，最后点击应用；  
   <img src="./screenshots/device/sign.png" width="320">
4. 启动`ProtobufSample`模块；
5. 进入主页面，会有六个演示场景；
6. 在主页面选择一种演示场景，进入子页面后根据案例描述操作查看效果。

### 二、切换回项目其余模块运行（重要补充）
当前工程切换为`ProtobufSample`产品与签名配置后，无法直接运行项目内其余默认示例模块，如需切回运行其余模块，请执行以下还原步骤：
1. 重新选择产品为`default`，并点击应用；
2. 重新进入项目结构签名配置页面，将包名改回`com.hadss.hmserialization`，勾选自动生成签名文件，点击应用保存配置；
3. 重启对应模块即可正常运行。

## 参考资料
[TurboTransProtobuf](https://gitcode.com/openharmony-sig/turbo_trans/wiki/protobuf%2FHome.md)

## 相关权限
不涉及

## 约束与限制
1. 本示例仅支持标准系统上运行，支持设备：手机、平板、PC/2in1。
2. HarmonyOS系统：HarmonyOS 6.0.0 Release及以上。
3. DevEco Studio版本：DevEco Studio 6.0.0 Release及以上。
4. HarmonyOS SDK版本：HarmonyOS 6.0.0 Release SDK及以上。