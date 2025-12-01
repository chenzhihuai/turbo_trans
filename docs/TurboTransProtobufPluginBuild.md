# TurboTransProtobufPlugin插件手动构建指南

`TurboTransProtobufPlugin`分为`protoc-gen-ArkTS`和`@hadss/turbo-trans-protobuf-plugin`两部分组成，`protoc-gen-ArkTS`基于`protoc`插件机制封装，
提供将`proto`文件生成`ets`文件的核心逻辑。`@hadss/turbo-trans-protobuf-plugin`基于`hvigor`插件机制，调用`protoc-gen-ArkTS`生成的二进制文件，实现项目
自动将`proto`文件转换为`ets`文件。在手动编译插件之前，你需要执行下面的命令去下载依赖的三方库
```shell
git submodule update --init
```
## 1. protoc-gen-ArkTS

### 1.1 功能介绍

基于`protoc`插件机制，通过命令行的方式，将`proto`文件转换为`ets`文件

### 1.2 构建说明

插件使用`cmake`构建，在构建之前，你需要在你的电脑删改你安装[cmake](https://cmake.org/) [mingw](https://www.mingw-w64.org/) [git](https://git-scm.com/)环境
```shell
#切换到TurboTransProtobufPlugin目录
cmake -B build -G "MinGW Makefiles"
mingw32-make-j8
```

或者使用ninja构建
```shell
#切换到TurboTransProtobufPlugin目录
cmake -B build -G "Ninja"
ninja
```

### 1.3 构建说明
如果需要通过命令行生成`ets`文件，可以参考下面的命令

```shell
# -I 指定搜索路径
# --plugin 指定使用TurboTransProtobuf插件
# -ArkTSPlugin_out 指定生成文件路径
# --ArkTSPlugin_opt 指定生成参数
 ./build/bin/protoc -I../third_party/protobuf/src --plugin protoc-gen-ArkTSPlugin=./bin/protoc-gen-ArkTS.exe -ArkTSPlugin_out ../ --ArkTSPlugin_opt=namePattern=CamelCase,sendable=true user.proto
```

## 2. @hadss/turbo-trans-protobuf-plugin

### 2.1 功能介绍

`@hadss/turbo-trans-protobuf-plugin`基于`hvigor`插件机制封装，开发者只需要简单的配置即可实现`proto`文件生成`ets`文件的功能。

### 2.2 构建说明

构建依赖`protoc-gen-ArkTS`环境配置，需要先配置相关环境

### 2.3 构建说明
```shell
#切换到TurboTransProtobufPlugin/PBPlugin目录
#Windows构建
node run  build:build_protoc_windows
#mac构建
node run  build:build_protoc_mac
```

