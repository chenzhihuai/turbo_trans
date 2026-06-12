# TurboTransProtobuf插件配置指南

## 1. 功能介绍

### 1.1 插件介绍

TurboTransProtobufPlugin是一个基于 Hvigor 构建系统的编译时插件，专门为项目提供自动代码生成能力。在编译期自动生成高性能的序列化和反序列化代码，让开发者无需手写繁琐的对象转换逻辑。

- ### 1.2 核心特性

- 编译时自动生成序列化和反序列化代码
- 自动导入，生成的代码自动集成到项目中


## 2. 配置编译插件

### 2.1 依赖配置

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

### 2.2 Hvigor 集成

修改工程根目录下的 `hvigorfile.ts`，使用序列化编译插件：

```typescript
// 工程根目录/hvigorfile.ts
import { turboTransProtobufPlugin } from "@hadss/turbo-trans-protobuf-plugin"

export default {
  system: appTasks,
  plugins: [
    turboTransProtobufPlugin({
      saveDir: 'src/generated/ArkTS', // 保存路径
      ignoreModuleNames: ['TurboTransCore', 'PerformanceBaseline'], // 忽略模块
      sendable: false, // 是否开启sendable
      debug: false, // 是否debug模式
      scanDir: ['protofile', 'src/main'], //扫描路径
      packageOption: {}, // 指定proto文件的package名称
    }),
  ]
}
```

## 3. 配置选项

### 3.1 基础配置

| 配置项                 | 类型            | 是否必填 | 默认值                   | 说明                                                                                                               |
|---------------------|------------------|------|-----------------------|:-----------------------------------------------------------------------------------------------------------------|
| `saveDir`           | `string`         | 否 | `src/generated/ArkTS` | 生成代码保存模块下的路径                                                                                                     |
| `ignoreModuleNames` | `string[]`       | 否    | `[]`                  | 需要忽略的模块                                                                                                          |
| `namePattern`       | `string`         | 否    | `DefaultPattern`      | 变量的命名模式，可选项有`DefaultPattern CamelCase`，CamelCase表示驼峰命名，DefaultPattern表示默认命名用下线连接                                 |
| `debug`             | `boolean`        | 否    | `false`               | 是否开启debug模式                                                                                                      |
| `sendable`          | `boolean`        | 否    | `true`                | 生成的代码是否开启sendable                                                                                                |
| `enableFunctions`   | `string[]`       | 否    | `['create','encode','decode','getTypeUrl','fromObject','toObject','verify']` | 默认值生成所有的函数，可选值有`create encode decode fromObject toObject verify getTypeUrl` |
| `scanDir`           | `string[]`       | 否    | `['src/main']`        | 扫描每个模块下的路径的proto文件                                                                                               |
| `packageOption`     | `Record<string, string>`   | 否    | `{}`          | 指定proto文件的package名称                                                                                               |
### 3.3 完整选项配置示例

```typescript
turboTransJsonPlugin({
  saveDir: 'src/generated/ArkTS',
  ignoreModuleNames: [],
  namePattern: 'CamelCase',
  sendable: false,
  debug: false,
  enableFunctions:[],
  scanDir: ['src/main'],
  packageOption: {},
})
```
## 4. ets文件生成规则
生成规则请参考[生成规则](./Turbo-Trans-Protobuf-Plugin-Rule.md)