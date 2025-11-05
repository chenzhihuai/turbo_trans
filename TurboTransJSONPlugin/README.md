# TurboTransJSON 插件配置指南

## 1. 功能简介

### 1.1 插件介绍

TurboTransJSONPlugin 是一个基于 Hvigor 构建系统的编译时插件，专门为项目提供自动化 JSON 序列化代码生成能力。该插件通过静态分析项目中的 `@Serializable` 装饰器，在编译期自动生成高性能的序列化和反序列化代码，让开发者无需手写繁琐的对象转换逻辑。

### 1.2 核心特性

- 编译时代码生成，自动生成序列化和反序列化代码
- 支持泛型、继承、枚举、联合类型等复杂类型
- 支持注解自定义字段名、必需字段验证、字段排除
- 自动导入重写，生成的代码自动集成到项目中

## 2. 插件安装与配置

### 2.1 依赖配置

在工程的根目录下 `hvigor/hvigor-config.json` 文件中添加序列化插件：

```json5
{
  "modelVersion": "6.0.0",
  "dependencies": {
    "@hadss/turbo-trans-json-plugin": "^1.0.0"
  }
  // ...其余配置
}
```

### 2.2 Hvigor 集成

修改工程根目录下的 `hvigorfile.ts`，使用序列化插件：

```typescript
// 工程根目录/hvigorfile.ts
import { hvigor } from "@ohos/hvigor";
import { appTasks } from '@ohos/hvigor-ohos-plugin';
import { turboTransJsonPlugin } from "@hadss/turbo-trans-json-plugin";

export default {
  system: appTasks,
  plugins: [
    turboTransJsonPlugin(hvigor, {
      ignoreModuleNames: [/** 不需要扫描的模块名，如: 'SomeLibModule' */],
      scanDir: ['src/main/ets'],
      deserializationMode: 'performance', // 反序列化模式，可选值: 'performance' | 'strict'
    }),
  ]
}
```

## 3. 配置选项

### 3.1 基础配置

| 配置项                   | 类型                      | 默认值                | 说明                                  |
|-----------------------|-------------------------|--------------------|:------------------------------------|
| `deserializationMode` | `performance \| strict` | `performance`      | 反序列化模式：performance-性能优先，strict-验证优先 |
| `ignoreModuleNames`   | `string[]`              | `[]`               | 跳过处理的模块名称列表                         |
| `scanDir`             | `string[]`              | `['src/main/ets']` | 扫描源码的目录列表                           |
| `importRewrite`       | `ImportRewriteOptions`  | `空`                | 重写源代码中序列化类的导入路径                     |

### 3.2 ImportRewriteOptions 导入重写配置

| 配置项                       | 类型         | 默认值                | 说明           |
|---------------------------|------------|--------------------|:-------------|
| `scanPaths`               | `string[]` | `['src/main/ets']` | 导入重写的扫描路径    |
| `preserveOriginalImports` | `boolean`  | `false`            | 保留原始导入语句组为注释 |

### 3.3 完整选项配置示例

```typescript
turboTransJsonPlugin(hvigor, {
  // 基础配置
  ignoreModuleNames: [/** 不需要扫描的模块名，如"SomeModule" */],
  scanDir: ['src/main/ets'],
  deserializationMode: 'performance',
  importRewrite: {
    scanPaths: ['src/main/ets'],
    preserveOriginalImports: false
  }
})
```

## 4. 插件命令与使用

序列化插件提供专门的任务命令，使用方式如下：

```shell
hvigorw [taskNames...]
```

### 可用命令

| 任务                      | 说明                               |
|-------------------------|:---------------------------------|
| `generateSerialization` | 生成序列化器                           |
| `cleanSerialization`    | 清空生成的序列化器                        |
| `watchSerialization`    | 监听 @Serializable 注解文件修改，重新生成序列化器 |

### 使用示例

```bash
# 生成序列化器
hvigorw generateSerialization

# 清空序列化器
hvigorw cleanSerialization

# 监听文件变化自动重新生成
hvigorw watchSerialization

# 构建项目（自动生成序列化器）
hvigorw assembleHap
```

## 5. 完整使用示例

### 5.1 项目结构

```
├─/src/main/ets
├── model/
│   ├── User.ets
│   ├── Product.ets
│   └── Order.ets
├── pages/
│   └── MainPages.ets
└── ...
```

### 5.2 模型定义（User.ets）

```typescript
import { Serializable, SerialName, Required, Transient } from '@hadss/turbo-trans-core';

export enum UserRole {
  Admin = 'admin',
  User = 'user',
  Guest = 'guest'
}

@Serializable({ generateSendable: true })
export class User {
  @Required()
  @SerialName({ name: 'user_id' })
  id: string = '';

  @Required()
  name: string = '';

  email: string = '';
  age: number = 0;
  role: UserRole = UserRole.Guest;

  @Transient()
  password: string = '';

  createdAt: Date = new Date();
}
```

### 5.3 hvigorfile.ts 配置

```typescript
import { hapTasks } from '@ohos/hvigor-ohos-plugin';
import { turboTransJsonPlugin } from "@hadss/turbo-trans-json-plugin";

export default {
  system: hapTasks,
  plugins: [
    turboTransJsonPlugin(hvigor, {
      ignoreModuleNames: ['HMSerializationJSON', 'HMSerializationCore'],
      scanDir: ['src/main/ets'],
      deserializationMode: 'performance',
      importRewrite: {
        scanPaths: ['src/main/ets', 'src/ohosTest/ets'],
        preserveOriginalImports: false
      }
    })
  ]
}
```

### 5.4 使用示例（MainPage.ets）

```typescript
import { User, UserRole } from '../model/User';
import { TJSON } from '@hadss/turbo-trans-json';

@Entry
@Component
struct MainPage {
  build() {
    Column() {
      Button('测试序列化')
        .onClick(() => {
          const user = new User();
          user.id = '123';
          user.name = 'John Doe';
          user.email = 'john@example.com';
          user.age = 25;
          user.role = UserRole.User;

          // 序列化为 JSON
          const jsonString = TJSON.toString(user, User);

          // 反序列化为实体类
          const userInstance = TJSON.fromString<User>(jsonString, User);
        })
    }
  }
}
```

### 5.5 构建和验证

```bash
# 构建项目
hvigorw assembleHap

# 检查生成的代码
# 插件会自动处理导入和代码生成
# 确认编译无错误后表示集成成功
```

## 6. 更多资料

- [API 参考](https://gitcode.com/openharmony-sig/turbo_trans/wiki/API-Reference.md)
- [TurboTransJSON 主文档](https://gitcode.com/openharmony-sig/turbo_trans/wiki)
- [TurboTransSample 参考项目](https://gitcode.com/openharmony-sig/turbo_trans/tree/master/TurboTransSample)

## 7. 贡献代码

使用过程中发现任何问题都可以提 [Issue](https://gitcode.com/openharmony-sig/turbo_trans/issues)，当然，也非常欢迎发 [PullRequest](https://gitcode.com/openharmony-sig/turbo_trans/pulls) 共建。

## 8. 开源协议

本项目基于 [Apache License 2.0](https://gitcode.com/openharmony-sig/turbo_trans/blob/master/LICENSE)，请自由地享受和参与开源。
