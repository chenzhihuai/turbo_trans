# TurboTransProtobufPlugin 插件手动构建指南

## 插件简介
`TurboTransProtobufPlugin` 由两部分组成：
- `protoc-gen-ArkTS`：基于 `protoc` 插件机制封装，用于将 `proto` 文件转换为 `ets` 文件，编译需依赖 C++ 环境
- `@hadss/turbo-trans-protobuf-plugin`：基于 `hvigor` 插件机制封装，用于在项目中自动将 `proto` 文件转换为 `ets` 文件，编译需依赖 `node` 环境

## Mac 系统构建指南

### 环境准备
构建 `TurboTransProtobufPlugin` 需要安装以下工具：

- [cmake](https://cmake.org/)
- [git](https://git-scm.com/)
- [node](https://nodejs.org/en/)
- [ninja](https://ninja-build.org/)
- [xcode](https://developer.apple.com/xcode/)

### 安装依赖
在 macOS 终端中执行以下命令安装依赖：

```bash
brew install cmake git node ninja xcode
```

### 获取源码
通过 `git clone` 获取仓库源代码（如果使用发布版 `.tar.gz` 或 `.zip` 包，请跳过此步骤）：

```bash
git clone https://gitcode.com/openharmony-sig/turbo_trans.git -b turbo_trans_protobuf
cd turbo_trans
git submodule update --init
```

### 执行构建
运行以下命令构建插件：

```bash
cd TurboTransProtobufPlugin/PBPlugin
npm run build:build_plugin_mac
```

### 构建结果
构建完成后，会生成 `hadss-turbo-trans-protobuf-plugin-xxx.tgz` 插件包，可直接在项目中使用。

## Windows 系统构建指南

### 环境准备
构建 `TurboTransProtobufPlugin` 需要安装以下工具：

- [cmake](https://cmake.org/)
- [git](https://git-scm.com/)
- [node](https://nodejs.org/en/)
- [ninja](https://ninja-build.org/)
- [mingw](https://www.mingw-w64.org/)

### 获取源码
通过 `git clone` 获取仓库源代码（如果使用发布版 `.tar.gz` 或 `.zip` 包，请跳过此步骤）：

```bash
git clone https://gitcode.com/openharmony-sig/turbo_trans.git -b turbo_trans_protobuf
cd turbo_trans
git submodule update --init
```

### 执行构建
运行以下命令构建插件：

```bash
cd TurboTransProtobufPlugin/PBPlugin
npm runbuild:build_plugin_windows
```

### 构建结果
构建完成后，会生成 `hadss-turbo-trans-protobuf-plugin-xxx.tgz` 插件包，可直接在项目中使用。