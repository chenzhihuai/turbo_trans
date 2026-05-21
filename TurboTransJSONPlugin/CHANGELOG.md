# 更新记录

## 1.0.0-rc.3 (2026.05.25)

### Features
- 新增[ITSendable接口](https://gitcode.com/openharmony-sig/turbo_trans/blob/master/README.md#72-%E6%96%B9%E5%BC%8F2)
- 支持序列化类中跨模块引用类型（如父类类型、属性类型）的解析与处理

### Bug Fixes
- 修复对 `Date`、`Decimal` 类型的属性使用 `@Serializable` 的 `with` 参数配置自定义序列化器无效的问题
- 修复 DevEco Studio 新版本中 `hvigorfile.ts` 文件中配置 `turboTransJsonPlugin` 时，存在编译报错的问题
- 修复`Performance`模式下，自定义类中带默认值的 `string[]` 类型属性未赋值时，反序列化失败的问题
- 修复使用自定义序列化器且包含可选属性时，插件生成的类型定义与赋值逻辑错误的问题

## 1.0.0-rc.2 (2026.01.15)

### Bug Fixes
- 修复类型自引用导致的运行时栈溢出崩溃问题

## 1.0.0-rc.1 (2025.11.21)

### Features

- 支持[类中的私有成员参与序列化](https://gitcode.com/openharmony-sig/turbo_trans/wiki/User-Guide#%E7%A7%81%E6%9C%89%E5%B1%9E%E6%80%A7%E6%94%AF%E6%8C%81)
- 支持解析JSON5格式
- 支持[解析扩展数字](https://gitcode.com/openharmony-sig/turbo_trans/wiki/User-Guide#%E5%9F%BA%E7%A1%80%E7%B1%BB%E5%9E%8B)
- 新增[@PlainValue装饰器](https://gitcode.com/openharmony-sig/turbo_trans/wiki/API-Reference.md#plainvalue%E8%A7%A3%E6%9E%90%E6%97%B6%E7%9C%81%E7%95%A5%E8%BD%AC%E6%8D%A2%E8%A3%85%E9%A5%B0%E5%99%A8)

## 1.0.0-rc.0 (2025.11.14)

### Initial

- 初版发布