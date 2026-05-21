# 更新记录
## 1.0.0-rc.3 (2026.05.25)

### Features
- 新增[packageOption插件配置项](https://gitcode.com/openharmony-sig/turbo_trans/wiki/protobuf%2FTurbo-Trans-Protobuf-Plugin.md#3-%E9%85%8D%E7%BD%AE%E9%80%89%E9%A1%B9)，支持为`.proto`文件指定生成`.ets`代码使用的自定义命名空间（namespace)
- 优化代码生成目录结构，输出`.ets`文件时保持与输入`.proto`文件一致的层级目录结构

### Bug Fixes
- 修复消息类型自引用导致的栈溢出及运行时崩溃问题
- 修复`import`引入的枚举类型缺失及序列化失败问题

## 1.0.0-rc.0 (2025.12.25)

### Initial

- 初版发布